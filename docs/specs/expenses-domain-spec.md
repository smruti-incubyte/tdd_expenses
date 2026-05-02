# Expenses — Domain Layer Spec

## Overview

Establish the domain layer for the Expenses feature using Clean Architecture + TDD. This phase covers entities, abstract repository contracts, and use cases for three sub-areas: **Expense**, **Category**, and **Subcategory**. Tests-first: every use case is verified against a mocked repository before the use case implementation exists.

Auth is intentionally out of this phase. Per-user collection scoping is a data-layer concern that arrives in the next phase.

## Architecture

- Clean Architecture, feature folder: `lib/features/expenses/`
- Domain sub-layers: `domain/entities/`, `domain/repositories/`, `domain/usecases/`
- Shared base: `lib/core/usecase/usecase.dart` (`UseCase<T, Params>` + `NoParams`)
- Test mirror: `test/features/expenses/domain/` and `test/core/usecase/`
- Mocking: `mockito` + `build_runner`, mocks generated via `@GenerateMocks` colocated with each test file.

## Dependencies (added once at the start of Slice 1)

`pubspec.yaml`:

- `dependencies`: `equatable`
- `dev_dependencies`: `mockito`, `build_runner`

## Slices

### Slice 1 — Expense domain (entities, repository contract, use cases, tests)

Acceptance Criteria:

- [x] `pubspec.yaml` includes `equatable` and dev deps `mockito`, `build_runner`.
- [x] `lib/core/usecase/usecase.dart` defines `abstract class UseCase<T, Params>` with `Future<T> call(Params params)` and `class NoParams extends Equatable`.
- [x] `lib/features/expenses/domain/entities/expense_entity.dart` defines `ExpenseEntity` with `id?`, `category: CategoryEntity`, `subcategory: SubcategoryEntity`, `description: String`, `dateTime: DateTime`, `amount: double`, extending `Equatable`.
- [x] `lib/features/expenses/domain/entities/expense_detail_entity.dart` defines `ExpenseDetailEntity` with the same fields as `ExpenseEntity` (id, category, subcategory, description, dateTime, amount), extending `Equatable`. Identical shape in v1; separated to allow divergence later.
- [x] `GetExpenseFilters` (Equatable) value object with optional `CategoryEntity? category`, `SubcategoryEntity? subcategory`, `DateTime? from`, `DateTime? to`. Lives in `lib/features/expenses/domain/repositories/expense_repository.dart` (alongside the contract that consumes it).
- [x] `lib/features/expenses/domain/repositories/expense_repository.dart` defines abstract `ExpenseRepository` with: `Future<void> createExpense(ExpenseEntity expense)`, `Future<List<ExpenseEntity>> getExpense(GetExpenseFilters filters)`, `Future<void> deleteExpense(String id)`, `Future<ExpenseDetailEntity> getExpenseDetail(String id)`.
- [x] Use case files exist under `lib/features/expenses/domain/usecases/`: `create_expense.dart`, `get_expense.dart`, `delete_expense.dart`, `get_expense_detail.dart`. Each implements `UseCase<T, Params>` and takes the repository via constructor injection.
- [x] Param classes (`Equatable`-based): `CreateExpenseParams { ExpenseEntity expense }`, `DeleteExpenseParams { String id }`, `GetExpenseDetailParams { String id }`. `GetExpense` takes `GetExpenseFilters` as its `Params` type.
- [x] `test/features/expenses/domain/expense_domain_test.dart` mocks `ExpenseRepository` via `@GenerateMocks([ExpenseRepository])` and asserts:
  - [x] `CreateExpense` calls `repository.createExpense(expense)` exactly once with the same entity; `verifyNoMoreInteractions`.
  - [x] `GetExpense forwards filters to repository.getExpense` group covers: empty filter, category-only filter, subcategory-only filter, date-range filter, and combined category + subcategory + date-range filter. Each test asserts the filter object is forwarded unchanged and the repository's list is returned.
  - [x] `DeleteExpense` calls `repository.deleteExpense(id)` exactly once with the right id; `verifyNoMoreInteractions`.
  - [x] `GetExpenseDetail` returns the entity produced by `repository.getExpenseDetail(id)` for the supplied id.
- [x] `dart run build_runner build` succeeds.
- [x] `flutter test test/features/expenses/domain/expense_domain_test.dart` passes (8 tests).

### Slice 2 — Category domain (entities, repository contract, use cases, tests)

Acceptance Criteria:

- [ ] `lib/features/expenses/domain/entities/category_entity.dart` defines `CategoryEntity { String? id, String name }` extending `Equatable`.
- [ ] `lib/features/expenses/domain/repositories/category_repository.dart` defines abstract `CategoryRepository` with: `Future<void> createCategory(CategoryEntity category)`, `Future<List<CategoryEntity>> getCategory()`, `Future<void> deleteCategory(String id)`.
- [ ] Use case files exist under `lib/features/expenses/domain/usecases/`: `create_category.dart`, `get_category.dart`, `delete_category.dart`. Each implements `UseCase<T, Params>`.
- [ ] Param classes: `CreateCategoryParams { CategoryEntity category }`, `DeleteCategoryParams { String id }`. `GetCategory` uses `NoParams`.
- [ ] `test/features/expenses/domain/category_domain_test.dart` mocks `CategoryRepository` and asserts:
  - [ ] `CreateCategory` calls `repository.createCategory(category)` exactly once; `verifyNoMoreInteractions`.
  - [ ] `GetCategory` returns the list produced by `repository.getCategory()`.
  - [ ] `DeleteCategory` calls `repository.deleteCategory(id)` exactly once; `verifyNoMoreInteractions`.
- [ ] `dart run build_runner build` succeeds.
- [ ] `flutter test test/features/expenses/domain/category_domain_test.dart` passes.

### Slice 3 — Subcategory domain (entities, repository contract, use cases, tests)

Acceptance Criteria:

- [x] `lib/features/expenses/domain/entities/subcategory_entity.dart` defines `SubcategoryEntity { String? id, String name }` extending `Equatable`.
- [ ] `lib/features/expenses/domain/repositories/subcategory_repository.dart` defines abstract `SubcategoryRepository` with: `Future<void> createSubcategory(SubcategoryEntity subcategory)`, `Future<List<SubcategoryEntity>> getSubcategory()`, `Future<void> deleteSubcategory(String id)`.
- [ ] Use case files exist under `lib/features/expenses/domain/usecases/`: `create_subcategory.dart`, `get_subcategory.dart`, `delete_subcategory.dart`. Each implements `UseCase<T, Params>`.
- [ ] Param classes: `CreateSubcategoryParams { SubcategoryEntity subcategory }`, `DeleteSubcategoryParams { String id }`. `GetSubcategory` uses `NoParams`.
- [ ] `test/features/expenses/domain/subcategory_domain_test.dart` mocks `SubcategoryRepository` and asserts:
  - [ ] `CreateSubcategory` calls `repository.createSubcategory(subcategory)` exactly once; `verifyNoMoreInteractions`.
  - [ ] `GetSubcategory` returns the list produced by `repository.getSubcategory()`.
  - [ ] `DeleteSubcategory` calls `repository.deleteSubcategory(id)` exactly once; `verifyNoMoreInteractions`.
- [ ] `dart run build_runner build` succeeds.
- [ ] `flutter test test/features/expenses/domain/subcategory_domain_test.dart` passes.

## Out of Scope (later phases)

- Data layer: Firebase models, datasource, repository impls, per-user collection scoping by Firebase Auth `user_id`.
- Authentication (Sign-in with Google).
- Presentation layer: BLoC, events, states, screens, widgets.
- App-level wiring in `main.dart`.

## Notes

- Existing default `lib/main.dart` and `test/widget_test.dart` are NOT touched in this phase. They will be replaced when the presentation layer arrives.
- Equality on entities uses `Equatable` `props` covering all fields including `id`.
