abstract class NameStates {}

class NameIntialState extends NameStates {}

class NameChangedState extends NameStates {
  final String name;

  NameChangedState(this.name);
}
