// part of 'splash_bloc.dart';

class SplashState{
  final bool isClicked;
  SplashState({this.isClicked=false});
  SplashState copyWith({bool? isClicked}){
    return SplashState(isClicked: isClicked ?? this.isClicked);
  }
}