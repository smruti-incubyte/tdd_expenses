import '../../../../core/usecase/usecase.dart';
import '../entities/expense_entity.dart';
import '../repositories/expense_repository.dart';

export '../repositories/expense_repository.dart' show GetExpenseFilters;

class GetExpense implements UseCase<List<ExpenseEntity>, GetExpenseFilters> {
  final ExpenseRepository repository;

  GetExpense({required this.repository});

  @override
  Future<List<ExpenseEntity>> call(GetExpenseFilters params) {
    return repository.getExpense(params);
  }
}
