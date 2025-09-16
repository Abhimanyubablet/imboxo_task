import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../services_controller/login_service_controller.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginController loginController;
  LoginBloc(this.loginController) : super(LoginState()) {
    on<LoginSubmitted>(loginSubmitted);
  }

  Future<void> loginSubmitted(
      LoginSubmitted event, Emitter<LoginState> emit) async {
    emit(state.copyWith(
      isSubmitting: true,
      errorMessage: null,
    ));

    try {
      final response = await loginController.login(
        event.email,
        event.password
      );

      if (response['status'] == 200 && response['success'] == 1) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        emit(state.copyWith(
          isSubmitting: false,
          isSuccess: true,
          successMessage: response['message'],
          email: event.email,
        ));
      } else {
        String errorMessage = "Login Failed";

        if (response['errors'] != null && response['errors'] is List) {
          final errors = response['errors'] as List;
          if (errors.isNotEmpty && errors.first is Map && errors.first.containsKey('password')) {
            errorMessage = errors.first['password'];
          }
        } else if (response['message'] != null) {
          errorMessage = response['message'];
        }

        emit(state.copyWith(
          isSubmitting: false,
          errorMessage: errorMessage,
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        isSubmitting: false,
        errorMessage: "An error occurred during login",
      ));
    }
  }

}
