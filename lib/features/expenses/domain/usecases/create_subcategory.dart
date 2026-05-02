import 'package:equatable/equatable.dart';

import '../../../../core/usecase/usecase.dart';
import '../entities/subcategory_entity.dart';
import '../repositories/subcategory_repository.dart';

class CreateSubcategory implements UseCase<void, CreateSubcategoryParams> {
  final SubcategoryRepository repository;

  CreateSubcategory({required this.repository});

  @override
  Future<void> call(CreateSubcategoryParams params) {
    return repository.createSubcategory(params.subcategory);
  }
}

class CreateSubcategoryParams extends Equatable {
  final SubcategoryEntity subcategory;

  const CreateSubcategoryParams({required this.subcategory});

  @override
  List<Object?> get props => [subcategory];
}
