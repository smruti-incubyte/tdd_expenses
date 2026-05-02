import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'package:tdd_expenses/core/usecase/usecase.dart';
import 'package:tdd_expenses/features/expenses/domain/entities/subcategory_entity.dart';
import 'package:tdd_expenses/features/expenses/domain/repositories/subcategory_repository.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/create_subcategory.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/delete_subcategory.dart';
import 'package:tdd_expenses/features/expenses/domain/usecases/get_subcategory.dart';

import 'subcategory_domain_test.mocks.dart';

@GenerateMocks([SubcategoryRepository])
void main() {
  late MockSubcategoryRepository mockRepo;

  const tSubcategory = SubcategoryEntity(id: 's1', name: 'Lunch');

  setUp(() {
    mockRepo = MockSubcategoryRepository();
  });

  group('CreateSubcategory forwards to repository.createSubcategory', () {
    test('forwards the subcategory entity', () async {
      when(mockRepo.createSubcategory(tSubcategory))
          .thenAnswer((_) async => {});

      final useCase = CreateSubcategory(repository: mockRepo);
      await useCase(const CreateSubcategoryParams(subcategory: tSubcategory));

      verify(mockRepo.createSubcategory(tSubcategory)).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });

  group('GetSubcategory forwards to repository.getSubcategory', () {
    test('returns the list from the repository', () async {
      when(mockRepo.getSubcategory()).thenAnswer((_) async => [tSubcategory]);

      final useCase = GetSubcategory(repository: mockRepo);
      final result = await useCase(const NoParams());

      expect(result, equals([tSubcategory]));
      verify(mockRepo.getSubcategory()).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });

  group('DeleteSubcategory forwards to repository.deleteSubcategory', () {
    test('forwards the id', () async {
      when(mockRepo.deleteSubcategory('s1')).thenAnswer((_) async => {});

      final useCase = DeleteSubcategory(repository: mockRepo);
      await useCase(const DeleteSubcategoryParams(id: 's1'));

      verify(mockRepo.deleteSubcategory('s1')).called(1);
      verifyNoMoreInteractions(mockRepo);
    });
  });
}
