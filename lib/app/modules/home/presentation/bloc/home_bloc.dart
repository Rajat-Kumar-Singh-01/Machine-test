import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:machine_test/app/modules/home/data/models/field_model.dart';
import 'package:machine_test/app/modules/home/presentation/bloc/home_event.dart';
import 'package:machine_test/app/modules/home/presentation/bloc/home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeState()) {
    on<OnUpdateField>(_onUpdateField);
    on<OnSetFieldList>(_onSetFieldList);
  }

  void _onUpdateField(OnUpdateField event, Emitter<HomeState> emit) async {
    List<Fields?> fieldsList = state.fieldsList ?? [];
    fieldsList[event.index] = event.field;
    emit(state.copyWith(fieldsList: fieldsList));
  }

  void _onSetFieldList(OnSetFieldList event, Emitter<HomeState> emit) {
    emit(state.copyWith(fieldsList: event.fieldsList));
  }
}
