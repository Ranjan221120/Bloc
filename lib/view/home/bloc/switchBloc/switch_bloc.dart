import 'package:bloc/bloc.dart';

import 'switch_event.dart';
import 'switch_state.dart';

class SwitchBloc extends Bloc<SwitchEvent,SwitchState>{
  SwitchBloc():super(SwitchState()){
    on<EnableDisableSwitch>(_enableDisableSwitch);
  }

 void _enableDisableSwitch(EnableDisableSwitch event,Emitter<SwitchState> emit){
      emit(state.copyWith(isSwitch: !(state.isSwitch??false)));
  }


}