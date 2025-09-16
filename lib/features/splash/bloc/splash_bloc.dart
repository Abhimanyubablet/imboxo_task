import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'splash_event.dart';
part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashInitial()) {
    on<StartSplashTimer>(_onStartSplashTimer);
    on<CheckLoginStatus>(_onCheckLoginStatus);
  }

  Future<void> _onStartSplashTimer(
      StartSplashTimer event,
      Emitter<SplashState> emit,
      ) async {
    await Future.delayed(const Duration(seconds: 4));
    add(CheckLoginStatus());
  }

  Future<void> _onCheckLoginStatus(
      CheckLoginStatus event,
      Emitter<SplashState> emit,
      ) async {
    final prefs = await SharedPreferences.getInstance();
    final isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

    emit(SplashCompleted(isLoggedIn: isLoggedIn));
  }
}
