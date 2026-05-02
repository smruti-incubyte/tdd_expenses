import 'package:equatable/equatable.dart';

import '../../../../core/usecase/usecase.dart';
import '../repositories/subcategory_repository.dart';

class DeleteSubcategory implements UseCase<void, DeleteSubcategoryParams> {
  final SubcategoryRepository repository;

  DeleteSubcategory({required this.repository});

  @override
  Future<void> call(DeleteSubcategoryParams params) {
    return repository.deleteSubcategory(params.id);
  }
}

class DeleteSubcategoryParams extends Equatable {
  final String id;

  const DeleteSubcategoryParams({required this.id});

  @override
  List<Object?> get props => [id];
}
