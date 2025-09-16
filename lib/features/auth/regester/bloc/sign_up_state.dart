part of 'sign_up_bloc.dart';

@immutable
class SignUpState {
  final String name;
  final String username;
  final String email;
  final String password;
  final int role;

  final bool isSubmitting;
  final bool isSuccess;
  final String? errorMessage;
  final String? successMessage;

  final bool isOtpVerified;
  final String? otpErrorMessage;

  const SignUpState({
    this.name = '',
    this.username = '',
    this.email = '',
    this.password = '',
    this.role = 0,
    this.isSubmitting = false,
    this.isSuccess = false,
    this.errorMessage,
    this.successMessage,

    this.isOtpVerified = false,
    this.otpErrorMessage,
  });

  SignUpState copyWith({
    String? name,
    String? username,
    String? email,
    String? password,
    int? role,
    bool? isSubmitting,
    bool? isSuccess,
    String? errorMessage,
    String? successMessage,

    bool? isOtpVerified,
    String? otpErrorMessage,
  }) {
    return SignUpState(
      name: name ?? this.name,
      username: username ?? this.username,
      email: email ?? this.email,
      password: password ?? this.password,
      role: role ?? this.role,
      isSubmitting: isSubmitting ?? this.isSubmitting,
      isSuccess: isSuccess ?? this.isSuccess,
      errorMessage: errorMessage ?? this.errorMessage,
      successMessage: successMessage ?? this.successMessage,

      isOtpVerified: isOtpVerified ?? this.isOtpVerified,
      otpErrorMessage: otpErrorMessage ?? this.otpErrorMessage,
    );
  }
}
