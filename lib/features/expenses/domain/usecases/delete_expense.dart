import 'package:equatable/equatable.dart';

import '../../../../core/usecase/usecase.dart';
import '../repositories/expense_repository.dart';

class DeleteExpense implements UseCase<void, DeleteExpenseParams> {
  final ExpenseRepository repository;

  DeleteExpense({required this.repository});

  @override
  Future<void> call(DeleteExpenseParams params) {
    return repository.deleteExpense(params.id);
  }
}

class DeleteExpenseParams extends Equatable {
  final String id;

  const DeleteExpenseParams({required this.id});

  @override
  List<Object?> get props => [id];
}
