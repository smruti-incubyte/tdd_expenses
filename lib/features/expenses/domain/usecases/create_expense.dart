import 'package:equatable/equatable.dart';

import '../../../../core/usecase/usecase.dart';
import '../entities/expense_entity.dart';
import '../repositories/expense_repository.dart';

class CreateExpense implements UseCase<void, CreateExpenseParams> {
  final ExpenseRepository repository;

  CreateExpense({required this.repository});

  @override
  Future<void> call(CreateExpenseParams params) {
    return repository.createExpense(params.expense);
  }
}

class CreateExpenseParams extends Equatable {
  final ExpenseEntity expense;

  const CreateExpenseParams({required this.expense});

  @override
  List<Object?> get props => [expense];
}
