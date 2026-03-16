import 'package:machine_test/app/modules/home/data/models/field_model.dart';

class HomeState {
  final List<Fields?>? fieldsList;

  const HomeState({this.fieldsList});

  HomeState copyWith({List<Fields?>? fieldsList}) {
    return HomeState(fieldsList: fieldsList ?? this.fieldsList);
  }
}
