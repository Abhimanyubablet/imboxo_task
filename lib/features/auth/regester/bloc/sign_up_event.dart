part of 'sign_up_bloc.dart';

@immutable
abstract class SignUpEvent {}

class RegistrationSubmitted extends SignUpEvent {
  final String name;
  final String username;
  final String email;
  final String password;

  RegistrationSubmitted({
    required this.name,
    required this.username,
    required this.email,
    required this.password,
  });
}


class EmailOtpVerifySubmitted extends SignUpEvent {
  final int otp;

  EmailOtpVerifySubmitted({required this.otp});
}