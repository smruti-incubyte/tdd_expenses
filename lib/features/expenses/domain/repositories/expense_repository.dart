import 'package:equatable/equatable.dart';

import '../entities/category_entity.dart';
import '../entities/expense_detail_entity.dart';
import '../entities/expense_entity.dart';
import '../entities/subcategory_entity.dart';

class GetExpenseFilters extends Equatable {
  final CategoryEntity? category;
  final SubcategoryEntity? subcategory;
  final DateTime? from;
  final DateTime? to;

  const GetExpenseFilters({
    this.category,
    this.subcategory,
    this.from,
    this.to,
  });

  @override
  List<Object?> get props => [category, subcategory, from, to];
}

abstract class ExpenseRepository {
  Future<void> createExpense(ExpenseEntity expense);
  Future<List<ExpenseEntity>> getExpense(GetExpenseFilters filters);
  Future<void> deleteExpense(String id);
  Future<ExpenseDetailEntity> getExpenseDetail(String id);
}
