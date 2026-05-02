import 'package:equatable/equatable.dart';

import '../entities/category_entity.dart';
import '../entities/expense_detail_entity.dart';
import '../entities/expense_entity.dart';
import '../entities/type_entity.dart';

class GetExpenseFilters extends Equatable {
  final CategoryEntity? category;
  final TypeEntity? type;
  final DateTime? from;
  final DateTime? to;

  const GetExpenseFilters({this.category, this.type, this.from, this.to});

  @override
  List<Object?> get props => [category, type, from, to];
}

abstract class ExpenseRepository {
  Future<void> createExpense(ExpenseEntity expense);
  Future<List<ExpenseEntity>> getExpense(GetExpenseFilters filters);
  Future<void> deleteExpense(String id);
  Future<ExpenseDetailEntity> getExpenseDetail(String id);
}
