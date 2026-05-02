import 'package:equatable/equatable.dart';

import '../../../../core/usecase/usecase.dart';
import '../entities/category_entity.dart';
import '../repositories/category_repository.dart';

class CreateCategory implements UseCase<void, CreateCategoryParams> {
  final CategoryRepository repository;

  CreateCategory({required this.repository});

  @override
  Future<void> call(CreateCategoryParams params) {
    return repository.createCategory(params.category);
  }
}

class CreateCategoryParams extends Equatable {
  final CategoryEntity category;

  const CreateCategoryParams({required this.category});

  @override
  List<Object?> get props => [category];
}
