part of 'splash_bloc.dart';

abstract class SplashEvent {}

class StartSplashTimer extends SplashEvent {}

class CheckLoginStatus extends SplashEvent {}
