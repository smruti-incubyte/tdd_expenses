import 'package:equatable/equatable.dart';

import '../../../../core/usecase/usecase.dart';
import '../entities/expense_detail_entity.dart';
import '../repositories/expense_repository.dart';

class GetExpenseDetail
    implements UseCase<ExpenseDetailEntity, GetExpenseDetailParams> {
  final ExpenseRepository repository;

  GetExpenseDetail({required this.repository});

  @override
  Future<ExpenseDetailEntity> call(GetExpenseDetailParams params) {
    return repository.getExpenseDetail(params.id);
  }
}

class GetExpenseDetailParams extends Equatable {
  final String id;

  const GetExpenseDetailParams({required this.id});

  @override
  List<Object?> get props => [id];
}
