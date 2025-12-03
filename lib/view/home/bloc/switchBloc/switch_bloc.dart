import 'package:bloc/bloc.dart';

import 'switch_event.dart';
import 'switch_state.dart';

class SwitchBloc extends Bloc<SwitchEvent,SwitchState>{
  SwitchBloc():super(SwitchState()){
    on<EnableDisableSwitch>(_enableDisableSwitch);
    on<SliderEvent>(_updateSlider);
  }

 void _enableDisableSwitch(EnableDisableSwitch event,Emitter<SwitchState> emit){
      emit(state.copyWith(isSwitch: !(state.isSwitch)));
  }

  void _updateSlider(SliderEvent event,Emitter<SwitchState> emit){
      emit(state.copyWith(slider: event.slider));
  }


}