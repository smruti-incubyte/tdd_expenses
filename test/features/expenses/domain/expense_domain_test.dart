import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:tdd_expenses/core/usecase/usecase.dart';
import 'package:tdd_expenses/features/expenses/domain/entities/category_entity.dart';
import 'package:tdd_expenses/features/expenses/domain/entities/expense_detail_entity.dart';
import 'package:tdd_expenses/features/expenses/domain/entities/expense_entity.dart';
import 'package:tdd_expenses/features/expenses/domain/entities/subcategory_entity.dart';
import 'package:tdd_expenses/features/expenses/domain/repositories/expense_repository.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/create_expense.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/delete_expense.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/get_expense.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/get_expense_detail.dart';

import 'expense_domain_test.mocks.dart';

@GenerateMocks([ExpenseRepository])
void main() {
  late MockExpenseRepository mockRepo;

  const tCategory = CategoryEntity(id: 'c1', name: 'Food');
  const tSubcategory = SubcategoryEntity(id: 's1', name: 'Lunch');
  final tExpense = ExpenseEntity(
    id: 'e1',
    category: tCategory,
    subcategory: tSubcategory,
    description: 'Lunch',
    dateTime: DateTime(2026, 4, 29, 13, 0),
    amount: 250.0,
  );
  final tExpenseDetail = ExpenseDetailEntity(
    id: 'e1',
    category: tCategory,
    subcategory: tSubcategory,
    description: 'Lunch',
    dateTime: DateTime(2026, 4, 29, 13, 0),
    amount: 250.0,
  );

  setUp(() {
    mockRepo = MockExpenseRepository();
  });

  group('CreateExpense', () {
    test('delegates to repository.createExpense with the same entity',
        () async {
      when(mockRepo.createExpense(tExpense)).thenAnswer((_) async => {});

      final useCase = CreateExpense(repository: mockRepo);
      await useCase(CreateExpenseParams(expense: tExpense));

      verify(mockRepo.createExpense(tExpense)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });

  group('GetExpense forwards filters to repository.getExpense', () {
    test('forwards an empty filter', () async {
      const filters = GetExpenseFilters();
      when(mockRepo.getExpense(filters))
          .thenAnswer((_) async => [tExpense]);

      final useCase = GetExpense(repository: mockRepo);
      final result = await useCase(filters);

      expect(result, equals([tExpense]));
      verify(mockRepo.getExpense(filters)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });

    test('forwards a category-only filter', () async {
      const filters = GetExpenseFilters(category: tCategory);
      when(mockRepo.getExpense(filters))
          .thenAnswer((_) async => [tExpense]);

      final useCase = GetExpense(repository: mockRepo);
      final result = await useCase(filters);

      expect(result, equals([tExpense]));
      verify(mockRepo.getExpense(filters)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });

    test('forwards a subcategory-only filter', () async {
      const filters = GetExpenseFilters(subcategory: tSubcategory);
      when(mockRepo.getExpense(filters))
          .thenAnswer((_) async => [tExpense]);

      final useCase = GetExpense(repository: mockRepo);
      final result = await useCase(filters);

      expect(result, equals([tExpense]));
      verify(mockRepo.getExpense(filters)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });

    test('forwards a date-range filter', () async {
      final filters = GetExpenseFilters(
        from: DateTime(2026, 4, 1),
        to: DateTime(2026, 4, 30),
      );
      when(mockRepo.getExpense(filters))
          .thenAnswer((_) async => [tExpense]);

      final useCase = GetExpense(repository: mockRepo);
      final result = await useCase(filters);

      expect(result, equals([tExpense]));
      verify(mockRepo.getExpense(filters)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });

    test('forwards a combined category + subcategory + date-range filter',
        () async {
      final filters = GetExpenseFilters(
        category: tCategory,
        subcategory: tSubcategory,
        from: DateTime(2026, 4, 1),
        to: DateTime(2026, 4, 30),
      );
      when(mockRepo.getExpense(filters))
          .thenAnswer((_) async => [tExpense]);

      final useCase = GetExpense(repository: mockRepo);
      final result = await useCase(filters);

      expect(result, equals([tExpense]));
      verify(mockRepo.getExpense(filters)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });

  group('DeleteExpense', () {
    test('delegates to repository.deleteExpense with the supplied id',
        () async {
      when(mockRepo.deleteExpense('e1')).thenAnswer((_) async => {});

      final useCase = DeleteExpense(repository: mockRepo);
      await useCase(const DeleteExpenseParams(id: 'e1'));

      verify(mockRepo.deleteExpense('e1')).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });

  group('GetExpenseDetail', () {
    test('returns the detail entity from the repository for the given id',
        () async {
      when(mockRepo.getExpenseDetail('e1'))
          .thenAnswer((_) async => tExpenseDetail);

      final useCase = GetExpenseDetail(repository: mockRepo);
      final result =
          await useCase(const GetExpenseDetailParams(id: 'e1'));

      expect(result, equals(tExpenseDetail));
      verify(mockRepo.getExpenseDetail('e1')).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });

  test('UseCase base class and NoParams are accessible', () {
    expect(NoParams(), equals(NoParams()));
  });
}
