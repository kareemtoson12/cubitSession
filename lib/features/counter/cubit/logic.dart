import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:p1/features/counter/cubit/sates.dart';

class CounterLogic extends Cubit<CounterState> {
  CounterLogic() : super(CounterInitial());

  int counter = 0;

  void countetIncreament() {
    counter++;

    emit(CounterIncreament(count: counter));
  }
}
