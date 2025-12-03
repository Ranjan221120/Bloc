
abstract class SwitchEvent{
  SwitchEvent();
}


class EnableDisableSwitch extends SwitchEvent{}

class SliderEvent extends SwitchEvent{
  double? slider;
  SliderEvent({required this.slider});
}