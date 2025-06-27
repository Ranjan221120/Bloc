import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

import 'splash_event.dart';
import 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent,SplashState>{
  SplashBloc():super(SplashState()){
   on<SplashButtonClick>(_buttonChange);
  }

  void _buttonChange(SplashButtonClick event , Emitter<SplashState> emit){
    emit(state.copyWith(isClicked: !state.isClicked));
  }

}