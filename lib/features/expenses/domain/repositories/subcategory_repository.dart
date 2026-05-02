import '../entities/subcategory_entity.dart';

abstract class SubcategoryRepository {
  Future<void> createSubcategory(SubcategoryEntity subcategory);
  Future<List<SubcategoryEntity>> getSubcategory();
  Future<void> deleteSubcategory(String id);
}
