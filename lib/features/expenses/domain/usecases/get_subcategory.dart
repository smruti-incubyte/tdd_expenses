import '../../../../core/usecase/usecase.dart';
import '../entities/subcategory_entity.dart';
import '../repositories/subcategory_repository.dart';

class GetSubcategory implements UseCase<List<SubcategoryEntity>, NoParams> {
  final SubcategoryRepository repository;

  GetSubcategory({required this.repository});

  @override
  Future<List<SubcategoryEntity>> call(NoParams params) {
    return repository.getSubcategory();
  }
}
