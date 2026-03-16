import 'package:machine_test/app/modules/home/data/models/field_model.dart';

sealed class HomeEvent {}

class OnSetFieldList extends HomeEvent {
  final List<Fields>? fieldsList;

  OnSetFieldList({required this.fieldsList});
}

class OnUpdateField extends HomeEvent {
  final Fields? field;
  final int index;

  OnUpdateField({required this.field, required this.index});
}
