# Expenses — Domain Layer Spec

## Overview

Establish the domain layer for the Expenses feature using Clean Architecture + TDD. This phase covers entities, abstract repository contracts, and use cases for three sub-areas: **Expense**, **Person**, and **Type**. Tests-first: every use case is verified against a mocked repository before the use case implementation exists.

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

- [ ] `pubspec.yaml` includes `equatable` and dev deps `mockito`, `build_runner`.
- [ ] `lib/core/usecase/usecase.dart` defines `abstract class UseCase<T, Params>` with `Future<T> call(Params params)` and `class NoParams extends Equatable`.
- [ ] `lib/features/expenses/domain/entities/expense_entity.dart` defines `ExpenseEntity` with `id?`, `person: PersonEntity`, `type: TypeEntity`, `description: String`, `dateTime: DateTime`, `amount: double`, extending `Equatable`.
- [ ] `lib/features/expenses/domain/entities/expense_detail_entity.dart` defines `ExpenseDetailEntity` with the same fields as `ExpenseEntity` (id, person, type, description, dateTime, amount), extending `Equatable`. Identical shape in v1; separated to allow divergence later.
- [ ] `lib/features/expenses/domain/repositories/expense_repository.dart` defines abstract `ExpenseRepository` with: `Future<void> createExpense(ExpenseEntity expense)`, `Future<List<ExpenseEntity>> getExpense()`, `Future<void> deleteExpense(String id)`, `Future<ExpenseDetailEntity> getExpenseDetail(String id)`.
- [ ] Use case files exist under `lib/features/expenses/domain/usecases/`: `create_expense.dart`, `get_expense.dart`, `delete_expense.dart`, `get_expense_detail.dart`. Each implements `UseCase<T, Params>` and takes the repository via constructor injection.
- [ ] Param classes (`Equatable`-based): `CreateExpenseParams { ExpenseEntity expense }`, `DeleteExpenseParams { String id }`, `GetExpenseDetailParams { String id }`. `GetExpense` uses `NoParams`.
- [ ] `test/features/expenses/domain/expense_domain_test.dart` mocks `ExpenseRepository` via `@GenerateMocks([ExpenseRepository])` and asserts:
  - [ ] `CreateExpense` calls `repository.createExpense(expense)` exactly once with the same entity; `verifyNoMoreInteractions`.
  - [ ] `GetExpense` returns the list produced by `repository.getExpense()`.
  - [ ] `DeleteExpense` calls `repository.deleteExpense(id)` exactly once with the right id; `verifyNoMoreInteractions`.
  - [ ] `GetExpenseDetail` returns the entity produced by `repository.getExpenseDetail(id)` for the supplied id.
- [ ] `dart run build_runner build` succeeds.
- [ ] `flutter test test/features/expenses/domain/expense_domain_test.dart` passes.

### Slice 2 — Person domain (entities, repository contract, use cases, tests)

Acceptance Criteria:

- [ ] `lib/features/expenses/domain/entities/person_entity.dart` defines `PersonEntity { String? id, String name }` extending `Equatable`.
- [ ] `lib/features/expenses/domain/repositories/person_repository.dart` defines abstract `PersonRepository` with: `Future<void> createPerson(PersonEntity person)`, `Future<List<PersonEntity>> getPerson()`, `Future<void> deletePerson(String id)`.
- [ ] Use case files exist under `lib/features/expenses/domain/usecases/`: `create_person.dart`, `get_person.dart`, `delete_person.dart`. Each implements `UseCase<T, Params>`.
- [ ] Param classes: `CreatePersonParams { PersonEntity person }`, `DeletePersonParams { String id }`. `GetPerson` uses `NoParams`.
- [ ] `test/features/expenses/domain/person_domain_test.dart` mocks `PersonRepository` and asserts:
  - [ ] `CreatePerson` calls `repository.createPerson(person)` exactly once; `verifyNoMoreInteractions`.
  - [ ] `GetPerson` returns the list produced by `repository.getPerson()`.
  - [ ] `DeletePerson` calls `repository.deletePerson(id)` exactly once; `verifyNoMoreInteractions`.
- [ ] `dart run build_runner build` succeeds.
- [ ] `flutter test test/features/expenses/domain/person_domain_test.dart` passes.

### Slice 3 — Type domain (entities, repository contract, use cases, tests)

Acceptance Criteria:

- [ ] `lib/features/expenses/domain/entities/type_entity.dart` defines `TypeEntity { String? id, String name }` extending `Equatable`.
- [ ] `lib/features/expenses/domain/repositories/type_repository.dart` defines abstract `TypeRepository` with: `Future<void> createType(TypeEntity type)`, `Future<List<TypeEntity>> getType()`, `Future<void> deleteType(String id)`.
- [ ] Use case files exist under `lib/features/expenses/domain/usecases/`: `create_type.dart`, `get_type.dart`, `delete_type.dart`. Each implements `UseCase<T, Params>`.
- [ ] Param classes: `CreateTypeParams { TypeEntity type }`, `DeleteTypeParams { String id }`. `GetType` uses `NoParams`.
- [ ] `test/features/expenses/domain/type_domain_test.dart` mocks `TypeRepository` and asserts:
  - [ ] `CreateType` calls `repository.createType(type)` exactly once; `verifyNoMoreInteractions`.
  - [ ] `GetType` returns the list produced by `repository.getType()`.
  - [ ] `DeleteType` calls `repository.deleteType(id)` exactly once; `verifyNoMoreInteractions`.
- [ ] `dart run build_runner build` succeeds.
- [ ] `flutter test test/features/expenses/domain/type_domain_test.dart` passes.

## Out of Scope (later phases)

- Data layer: Firebase models, datasource, repository impls, per-user collection scoping by Firebase Auth `user_id`.
- Authentication (Sign-in with Google).
- Presentation layer: BLoC, events, states, screens, widgets.
- App-level wiring in `main.dart`.

## Notes

- Existing default `lib/main.dart` and `test/widget_test.dart` are NOT touched in this phase. They will be replaced when the presentation layer arrives.
- Equality on entities uses `Equatable` `props` covering all fields including `id`.
