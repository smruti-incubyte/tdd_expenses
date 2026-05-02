import 'package:equatable/equatable.dart';

import 'category_entity.dart';
import 'type_entity.dart';

class ExpenseDetailEntity extends Equatable {
  final String? id;
  final CategoryEntity category;
  final TypeEntity type;
  final String description;
  final DateTime dateTime;
  final double amount;

  const ExpenseDetailEntity({
    this.id,
    required this.category,
    required this.type,
    required this.description,
    required this.dateTime,
    required this.amount,
  });

  @override
  List<Object?> get props => [id, category, type, description, dateTime, amount];
}
