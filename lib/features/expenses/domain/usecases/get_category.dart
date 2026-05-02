import '../../../../core/usecase/usecase.dart';
import '../entities/category_entity.dart';
import '../repositories/category_repository.dart';

class GetCategory implements UseCase<List<CategoryEntity>, NoParams> {
  final CategoryRepository repository;

  GetCategory({required this.repository});

  @override
  Future<List<CategoryEntity>> call(NoParams params) {
    return repository.getCategory();
  }
}
