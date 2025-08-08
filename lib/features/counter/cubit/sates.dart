abstract class CounterState {}

class CounterInitial extends CounterState {}

class CounterIncreament extends CounterState {
  final int count;

  CounterIncreament({required this.count});
}
