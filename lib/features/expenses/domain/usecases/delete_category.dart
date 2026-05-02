import 'package:equatable/equatable.dart';

import '../../../../core/usecase/usecase.dart';
import '../repositories/category_repository.dart';

class DeleteCategory implements UseCase<void, DeleteCategoryParams> {
  final CategoryRepository repository;

  DeleteCategory({required this.repository});

  @override
  Future<void> call(DeleteCategoryParams params) {
    return repository.deleteCategory(params.id);
  }
}

class DeleteCategoryParams extends Equatable {
  final String id;

  const DeleteCategoryParams({required this.id});

  @override
  List<Object?> get props => [id];
}
