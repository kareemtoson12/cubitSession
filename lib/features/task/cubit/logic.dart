import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p1/features/task/cubit/states.dart';

class NameCubit extends Cubit<NameStates> {
  NameCubit() : super(NameIntialState());
  String name = '';
  void changeName(String newName) {
    name = newName;
    emit(NameChangedState(name));
  }
}
