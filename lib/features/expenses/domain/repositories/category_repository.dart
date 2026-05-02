import '../entities/category_entity.dart';

abstract class CategoryRepository {
  Future<void> createCategory(CategoryEntity category);
  Future<List<CategoryEntity>> getCategory();
  Future<void> deleteCategory(String id);
}
