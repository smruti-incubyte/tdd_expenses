import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:tdd_expenses/core/usecase/usecase.dart';
import 'package:tdd_expenses/features/expenses/domain/entities/category_entity.dart';
import 'package:tdd_expenses/features/expenses/domain/repositories/category_repository.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/create_category.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/delete_category.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/get_category.dart';

import 'category_domain_test.mocks.dart';

@GenerateMocks([CategoryRepository])
void main() {
  late MockCategoryRepository mockRepo;

  const tCategory = CategoryEntity(id: 'c1', name: 'Food');

  setUp(() {
    mockRepo = MockCategoryRepository();
  });

  group('CreateCategory forwards to repository.createCategory', () {
    test('forwards the category entity', () async {
      when(mockRepo.createCategory(tCategory)).thenAnswer((_) async => {});

      final useCase = CreateCategory(repository: mockRepo);
      await useCase(const CreateCategoryParams(category: tCategory));

      verify(mockRepo.createCategory(tCategory)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });

  group('GetCategory forwards to repository.getCategory', () {
    test('returns the list from the repository', () async {
      when(mockRepo.getCategory()).thenAnswer((_) async => [tCategory]);

      final useCase = GetCategory(repository: mockRepo);
      final result = await useCase(const NoParams());

      expect(result, equals([tCategory]));
      verify(mockRepo.getCategory()).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });

  group('DeleteCategory forwards to repository.deleteCategory', () {
    test('forwards the id', () async {
      when(mockRepo.deleteCategory('c1')).thenAnswer((_) async => {});

      final useCase = DeleteCategory(repository: mockRepo);
      await useCase(const DeleteCategoryParams(id: 'c1'));

      verify(mockRepo.deleteCategory('c1')).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });
}
