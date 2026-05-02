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

- [x] `lib/features/expenses/domain/entities/category_entity.dart` defines `CategoryEntity { String? id, String name }` extending `Equatable`.
- [x] `lib/features/expenses/domain/repositories/category_repository.dart` defines abstract `CategoryRepository` with: `Future<void> createCategory(CategoryEntity category)`, `Future<List<CategoryEntity>> getCategory()`, `Future<void> deleteCategory(String id)`.
- [x] Use case files exist under `lib/features/expenses/domain/usecases/`: `create_category.dart`, `get_category.dart`, `delete_category.dart`. Each implements `UseCase<T, Params>`.
- [x] Param classes: `CreateCategoryParams { CategoryEntity category }`, `DeleteCategoryParams { String id }`. `GetCategory` uses `NoParams`.
- [x] `test/features/expenses/domain/category_domain_test.dart` mocks `CategoryRepository` and asserts:
  - [x] `CreateCategory` calls `repository.createCategory(category)` exactly once; `verifyNoMoreInteractions`.
  - [x] `GetCategory` returns the list produced by `repository.getCategory()`.
  - [x] `DeleteCategory` calls `repository.deleteCategory(id)` exactly once; `verifyNoMoreInteractions`.
- [x] `dart run build_runner build` succeeds.
- [x] `flutter test test/features/expenses/domain/category_domain_test.dart` passes (3 tests).

### Slice 3 — Subcategory domain (entities, repository contract, use cases, tests)

Acceptance Criteria:

- [x] `lib/features/expenses/domain/entities/subcategory_entity.dart` defines `SubcategoryEntity { String? id, String name }` extending `Equatable`.
- [x] `lib/features/expenses/domain/repositories/subcategory_repository.dart` defines abstract `SubcategoryRepository` with: `Future<void> createSubcategory(SubcategoryEntity subcategory)`, `Future<List<SubcategoryEntity>> getSubcategory()`, `Future<void> deleteSubcategory(String id)`.
- [x] Use case files exist under `lib/features/expenses/domain/usecases/`: `create_subcategory.dart`, `get_subcategory.dart`, `delete_subcategory.dart`. Each implements `UseCase<T, Params>`.
- [x] Param classes: `CreateSubcategoryParams { SubcategoryEntity subcategory }`, `DeleteSubcategoryParams { String id }`. `GetSubcategory` uses `NoParams`.
- [x] `test/features/expenses/domain/subcategory_domain_test.dart` mocks `SubcategoryRepository` and asserts:
  - [x] `CreateSubcategory` calls `repository.createSubcategory(subcategory)` exactly once; `verifyNoMoreInteractions`.
  - [x] `GetSubcategory` returns the list produced by `repository.getSubcategory()`.
  - [x] `DeleteSubcategory` calls `repository.deleteSubcategory(id)` exactly once; `verifyNoMoreInteractions`.
- [x] `dart run build_runner build` succeeds.
- [x] `flutter test test/features/expenses/domain/subcategory_domain_test.dart` passes (3 tests).

## Out of Scope (later phases)

- Presentation layer: BLoC, events, states, screens, widgets.
- App-level wiring in `main.dart` beyond emulator wiring.

## Notes

- Existing default `lib/main.dart` and `test/widget_test.dart` are NOT touched in this phase. They will be replaced when the presentation layer arrives.
- Equality on entities uses `Equatable` `props` covering all fields including `id`.

---

# Phase 2 — Data Layer (Firebase Data Connect)

## Overview

Wire the domain repositories to a Postgres-backed Firebase Data Connect (FDC) backend. Per-user data isolation is enforced server-side: every row carries `userId: String! @default(expr: "auth.uid")` and every operation uses `@auth(level: USER)`, so the data layer never has to thread the user id manually.

In dev, the app talks to the FDC emulator at `127.0.0.1:9399` (already running). The emulator hookup lives in `main.dart` guarded by `kDebugMode`, never in the data layer itself, so tests stay hermetic.

TDD shape per slice (mirrors `flutter-clean-tdd`):

- **Model tests** — `fromJson` / `toJson` / `fromEntity` / `toEntity` round-trips, against a mocked FDC data shape.
- **Repository-impl tests** — mock the **datasource** (a thin wrapper around the generated `ExpensesConnector`); verify entity↔model conversion, that the right connector method is called with the right args, and that errors propagate.
- **No tests hit the emulator** in this phase. Emulator usage is verified by hand / smoke-test from the app once presentation lands.

## Architecture

- FDC schema + connector live under `dataconnect/`. The existing movies/reviews demo is removed.
- Generated Dart code lives in `lib/dataconnect_generated/` (regenerated; old movies/reviews files removed).
- Per feature, data-layer files live under `lib/features/expenses/data/`:
  - `data/models/` — extend the entity, add `fromJson` / `toJson` / `fromEntity` / `toEntity`.
  - `data/datasources/remote/` — one class per area that wraps the generated `ExpensesConnector` and exposes Future-returning methods that take/return **models**.
  - `data/repositories/` — concrete repo impls that implement the domain contract; convert entity↔model at the boundary.
- `lib/core/services/data_connect_service.dart` — small helper that returns the configured `ExpensesConnector`. In `kDebugMode`, points its `FirebaseDataConnect` instance at the local emulator (`127.0.0.1:9399`). Production path stays unconnected for now (no prod project).

## Slices

### Slice 4 — Category data layer (FDC plumbing prelude + Category)

This slice owns the one-time FDC setup because Category is the smallest entity and exercises the full vertical (schema → connector → model → datasource → repo impl).

#### Prelude — replace the FDC demo and scaffold the expenses connector

- [ ] Delete the movies/reviews demo: remove `dataconnect/schema/schema.gql` content and `dataconnect/example/` connector dir; delete the old `lib/dataconnect_generated/*.dart` files (movies/reviews/users) so only our new generated code remains.
- [ ] Write a new `dataconnect/schema/schema.gql` with three tables: `Category`, `Subcategory`, `Expense`. Each table has `id: UUID! @default(expr: "uuidV4()")`, `userId: String! @default(expr: "auth.uid")`, plus its own fields. `Expense` has `category: Category!` and `subcategory: Subcategory!` FKs, `description: String!`, `dateTime: Timestamp!`, `amount: Float!`. `Category` and `Subcategory` each have `name: String!`. No FK from `Subcategory` to `Category` (subcategories stay flat per developer decision).
- [ ] Add a new connector dir `dataconnect/expenses/` with `connector.yaml` (connectorId: `expenses`, generates Dart into `../../lib/dataconnect_generated`, package `dataconnect_generated/generated.dart`).
- [ ] Update `dataconnect/dataconnect.yaml` `connectorDirs` to point at `./expenses` instead of `./example`.
- [ ] Write `dataconnect/expenses/queries.gql` with: `ListCategories`, `ListSubcategories`, `ListExpenses($categoryId: UUID, $subcategoryId: UUID, $from: Timestamp, $to: Timestamp)` (single query, all-optional filters via `_and` + `where`), and `GetExpenseById($id: UUID!)`. All operations `@auth(level: USER)` and scoped by `userId: { eq_expr: "auth.uid" }`.
- [ ] Write `dataconnect/expenses/mutations.gql` with: `CreateCategory`, `DeleteCategory`, `CreateSubcategory`, `DeleteSubcategory`, `CreateExpense`, `DeleteExpense`. All `@auth(level: USER)`; `userId_expr: "auth.uid"` set server-side on inserts; deletes filter by `id` AND `userId_expr: "auth.uid"`.
- [ ] Add `lib/core/services/data_connect_service.dart` exposing `ExpensesConnector get connector` and configuring the emulator (`useDataConnectEmulator('127.0.0.1', 9399)`) iff `kDebugMode`.
- [ ] Run `dart run build_runner build` (or `firebase dataconnect:sdk:generate` per the connector config) so `lib/dataconnect_generated/` is regenerated against the new schema/connector.

#### Category data layer

- [ ] `lib/features/expenses/data/models/category_model.dart` defines `CategoryModel extends CategoryEntity` with `fromJson` / `toJson` / `fromEntity` / `toEntity`.
- [ ] `lib/features/expenses/data/datasources/remote/category_data_connect_service.dart` exposes `Future<void> createCategory(CategoryModel)`, `Future<List<CategoryModel>> getCategory()`, `Future<void> deleteCategory(String id)`. Internally calls `ExpensesConnector.instance.createCategory(name: ...).execute()` etc. Methods accept/return **models**, never entities.
- [ ] `lib/features/expenses/data/repositories/category_repository_impl.dart` implements `CategoryRepository`. Converts entity↔model at the boundary.
- [ ] `test/features/expenses/data/category_model_test.dart` verifies `fromJson` and `toJson` round-trips with a representative payload and an `fromEntity → toEntity` round-trip.
- [ ] `test/features/expenses/data/category_repository_impl_test.dart` mocks `CategoryDataConnectService` via `@GenerateMocks` and asserts:
  - `createCategory` converts entity → model and forwards to the service exactly once; propagates errors.
  - `getCategory` returns the entity list converted from the service's models.
  - `deleteCategory` forwards the id to the service exactly once; propagates errors.
- [ ] `dart run build_runner build` succeeds; `flutter test test/features/expenses/data/` (Category-only files) passes.

### Slice 5 — Subcategory data layer

Acceptance Criteria:

- [ ] `lib/features/expenses/data/models/subcategory_model.dart` defines `SubcategoryModel extends SubcategoryEntity` with `fromJson` / `toJson` / `fromEntity` / `toEntity`.
- [ ] `lib/features/expenses/data/datasources/remote/subcategory_data_connect_service.dart` exposes `Future<void> createSubcategory(SubcategoryModel)`, `Future<List<SubcategoryModel>> getSubcategory()`, `Future<void> deleteSubcategory(String id)`, all delegating to `ExpensesConnector`.
- [ ] `lib/features/expenses/data/repositories/subcategory_repository_impl.dart` implements `SubcategoryRepository`. Converts entity↔model at the boundary.
- [ ] `test/features/expenses/data/subcategory_model_test.dart` verifies `fromJson`/`toJson` round-trip and `fromEntity`/`toEntity` round-trip.
- [ ] `test/features/expenses/data/subcategory_repository_impl_test.dart` mocks `SubcategoryDataConnectService` and asserts each method forwards correctly and propagates errors.
- [ ] `dart run build_runner build` succeeds; `flutter test test/features/expenses/data/` (subcategory files) passes.

### Slice 6 — Expense data layer

Acceptance Criteria:

- [ ] `lib/features/expenses/data/models/expense_model.dart` defines `ExpenseModel extends ExpenseEntity` with `fromJson` / `toJson` / `fromEntity` / `toEntity`. The model serialises `category` as `categoryId`, `subcategory` as `subcategoryId`, and `dateTime` as ISO-8601 string.
- [ ] `lib/features/expenses/data/models/expense_detail_model.dart` defines `ExpenseDetailModel extends ExpenseDetailEntity` with the same conversion helpers.
- [ ] `lib/features/expenses/data/datasources/remote/expense_data_connect_service.dart` exposes:
  - `Future<void> createExpense(ExpenseModel)`
  - `Future<List<ExpenseModel>> getExpense({String? categoryId, String? subcategoryId, DateTime? from, DateTime? to})` — translates the four optional params into the FDC `ListExpenses` variables.
  - `Future<void> deleteExpense(String id)`
  - `Future<ExpenseDetailModel> getExpenseDetail(String id)`
- [ ] `lib/features/expenses/data/repositories/expense_repository_impl.dart` implements `ExpenseRepository`:
  - `getExpense(GetExpenseFilters filters)` translates `filters.category?.id`, `filters.subcategory?.id`, `filters.from`, `filters.to` into the datasource call.
  - All other methods convert entity↔model at the boundary.
- [ ] `test/features/expenses/data/expense_model_test.dart` covers `fromJson`/`toJson` round-trip (with optional `id`), `fromEntity`/`toEntity` round-trip, and the same for `ExpenseDetailModel`.
- [ ] `test/features/expenses/data/expense_repository_impl_test.dart` mocks `ExpenseDataConnectService` and asserts:
  - `createExpense` converts entity → model and forwards exactly once.
  - `getExpense` with each filter combination from the domain spec (empty / category / subcategory / date-range / combined) forwards the correct arg shape (`categoryId`, `subcategoryId`, `from`, `to`) to the datasource and returns entities.
  - `deleteExpense` forwards the id; propagates errors.
  - `getExpenseDetail` returns the detail entity for the given id.
- [ ] `dart run build_runner build` succeeds; `flutter test test/features/expenses/data/` (expense files) passes; full `flutter test` is green.

## Notes (Phase 2)

- **Auth dependency:** `@auth(level: USER)` requires the user to be signed in. The auth wiring already added under `lib/core/services/auth_service.dart` and `lib/features/auth/login_screen.dart` is what gates the data layer at runtime; tests stay hermetic by mocking the datasource.
- **No emulator in tests.** `data_connect_service.dart` is configured at composition root only; tests construct repository impls directly with mocked datasources.
- **Generated code is committed** to keep CI lean; regenerate when schema/operations change.
