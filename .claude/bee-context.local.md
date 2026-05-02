# Bee Context — Expenses

## Project Snapshot

- Greenfield Flutter app (`tdd_expenses`), SDK `^3.11.4`.
- Only `lib/main.dart` (default counter app) and `test/widget_test.dart` exist.
- No prior architecture, no DI framework, no firebase deps yet.
- Architecture target: **Clean Architecture + TDD** per the `flutter-clean-tdd` skill.

## Triage

- **Feature:** Expenses
- **Size:** FEATURE
- **Risk:** MODERATE
- **Greenfield:** yes (architecture being established by this feature)

## Domain Decisions (developer-confirmed)

- **Entities:** `Expense`, `ExpenseDetail`, `Category`, `Subcategory`.
- **Expense fields:** `category`, `subcategory`, `description`, `dateTime`, `amount` (+ optional `id`).
- **ExpenseDetail fields:** same as `Expense` (category, subcategory, description, dateTime, amount) — represents a single expense fetched by id. v1 keeps the shape identical to `Expense`; can diverge later if it grows resolved metadata.
- **Category fields:** `id` + `name` only.
- **Subcategory fields:** `id` + `name` only.
- **Reads (v1):** collection-only — `getCategory`, `getSubcategory` return lists. `getExpense(filters)` returns a list and accepts optional `category` + `subcategory` + `dateTime` (from/to) filters so the Firestore impl can translate them into queries. `getExpenseDetail(id)` is the by-id read.
- **Auth/ownership:** keep the **domain layer auth-agnostic**. Per-user isolation is a data-layer concern — Firestore collections are scoped by Firebase Auth `user_id` (collection name = the user id). Domain entities and use cases do NOT carry `userId`.

## Use Cases (domain)

- `CreateExpense(ExpenseEntity)` → `void`
- `GetExpense(GetExpenseFilters)` → `List<ExpenseEntity>` — filters: `category?`, `subcategory?`, `from?`, `to?` (all optional)
- `DeleteExpense(id)` → `void`
- `GetExpenseDetail(id)` → `ExpenseDetailEntity`
- `CreateCategory(CategoryEntity)` → `void`
- `GetCategory(NoParams)` → `List<CategoryEntity>`
- `DeleteCategory(id)` → `void`
- `CreateSubcategory(SubcategoryEntity)` → `void`
- `GetSubcategory(NoParams)` → `List<SubcategoryEntity>`
- `DeleteSubcategory(id)` → `void`

## Repository Contracts (domain)

- `ExpenseRepository`: `createExpense`, `getExpense`, `deleteExpense`, `getExpenseDetail`
- `CategoryRepository`: `createCategory`, `getCategory`, `deleteCategory`
- `SubcategoryRepository`: `createSubcategory`, `getSubcategory`, `deleteSubcategory`

## Data Layer (Phase 2 — Firebase Data Connect)

- **Backend:** Firebase Data Connect (Postgres). FDC emulator runs locally on `127.0.0.1:9399` and is used in dev (`kDebugMode`); never in tests.
- **Per-user isolation:** server-side via `userId: String! @default(expr: "auth.uid")` on every table + `@auth(level: USER)` on every operation. Domain entities and use cases stay auth-agnostic.
- **Schema:** three tables — `Category`, `Subcategory`, `Expense`. `Expense` has FKs to `Category` and `Subcategory`. `Subcategory` is flat (no FK to `Category`) per developer decision.
- **Connector:** new `dataconnect/expenses/` connector replaces the bundled movies/reviews demo; generated Dart in `lib/dataconnect_generated/`. Connector class: `ExpensesConnector`.
- **List filtering:** single `ListExpenses($categoryId, $subcategoryId, $from, $to)` with all-optional `_and`-composed `where`. Domain `GetExpenseFilters` is translated by the repository impl into these four nullable args.
- **Models:** extend entities, add `fromJson` / `toJson` / `fromEntity` / `toEntity`. Models serialise FK entities as ids (e.g. `categoryId`).
- **Datasources:** `*_data_connect_service.dart` per area; thin wrapper around `ExpensesConnector`. Methods accept/return models. Mocked in repository-impl tests.
- **Repository impls:** convert entity↔model at the boundary; one impl per domain repository contract.

## Slice Order (Phase 2)

- Slice 4 — Category data layer (also owns the FDC plumbing prelude: cleanup demo, write schema, write expenses connector, regenerate, add `data_connect_service.dart`).
- Slice 5 — Subcategory data layer.
- Slice 6 — Expense data layer.

## Out of Scope (this run)

- Presentation layer (BLoC + screens) — comes after data layer is in place.
- Reporting, sorting, search beyond the existing filter shape.
- Production project wiring (no prod project yet; emulator only).

## Testing Strategy (TDD)

- **Domain tests first.** Each use case is tested against `MockRepository` (mockito).
- One `*_domain_test.dart` per repository area: expense, category, subcategory.
- `@GenerateMocks` co-located in the test file. Mocks regenerated via `dart run build_runner build`.
- Verify: use case delegates to the right repository method with the right args; passes through return values; `verifyNoMoreInteractions` for write paths.
- Data-layer and presentation-layer tests come in later phases.

## UI-involved

- No (this run is domain-only).
