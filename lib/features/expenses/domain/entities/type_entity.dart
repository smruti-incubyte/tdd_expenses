import 'package:equatable/equatable.dart';

class TypeEntity extends Equatable {
  final String? id;
  final String name;

  const TypeEntity({this.id, required this.name});

  @override
  List<Object?> get props => [id, name];
}
