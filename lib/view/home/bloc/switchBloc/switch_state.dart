class SwitchState{
  bool? isSwitch;
  SwitchState({this.isSwitch=false});

  SwitchState copyWith({bool? isSwitch}){
    return SwitchState(isSwitch: isSwitch??this.isSwitch);
  }
}