import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../services_controller/sign_up_controller.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final SignUpController signUpController;

  SignUpBloc(this.signUpController) : super(const SignUpState()) {
    on<RegistrationSubmitted>(_onRegistrationSubmitted);
    on<EmailOtpVerifySubmitted>(_onOtpVerifySubmitted);
  }

  Future<void> _onRegistrationSubmitted(
      RegistrationSubmitted event, Emitter<SignUpState> emit) async {
    emit(state.copyWith(
      isSubmitting: true,
      errorMessage: null,
    ));

    try {
      final response = await signUpController.signUp(
        event.name,
        event.username,
        event.email,
        event.password,
        state.role.toString(),
      );

      if (response['status'] == 200 && response['success'] == 1) {
        emit(state.copyWith(
          isSubmitting: false,
          isSuccess: true,
          successMessage: response['message'],
          email: event.email,
        ));
      } else {
        String errorMessage = "Registration Failed";

        if (response['errors'] != null && response['errors'] is List) {
          final errors = response['errors'] as List;
          if (errors.isNotEmpty && errors.first is Map && errors.first.containsKey('email')) {
            errorMessage = errors.first['email'];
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
        errorMessage: "An error occurred during registration",
      ));
    }
  }

  Future<void> _onOtpVerifySubmitted(
      EmailOtpVerifySubmitted event, Emitter<SignUpState> emit) async {
    emit(state.copyWith(isSubmitting: true, otpErrorMessage: null));

    try {
      final response = await signUpController.verifyEmail(
        state.email,
        event.otp,
      );

      if (response["status"] == true || response["success"] == true) {
        emit(state.copyWith(isSubmitting: false, isOtpVerified: true));
      } else {
        emit(state.copyWith(
          isSubmitting: false,
          otpErrorMessage: response["message"] ?? "OTP verification failed",
        ));
      }
    } catch (e) {
      emit(state.copyWith(
        isSubmitting: false,
        otpErrorMessage: e.toString(),
      ));
    }
  }



}
