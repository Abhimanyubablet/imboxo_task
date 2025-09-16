import '../repos/sign_up_repo.dart';

class SignUpController {
  SignUpRepos signUpRepos = SignUpRepos();

  Future<Map<String, dynamic>> signUp(
      String name,
      String username,
      String email,
      String password,
      String role,
      ) async {
    final requestBody = {
      "name": name,
      "username": username,
      "email": email,
      "password": password,
      "role": role,
    };

    print("Body Parameter : $requestBody");

    var responseJson = await signUpRepos.signUpApi(requestBody);
    print(responseJson);

    return responseJson;
  }

  Future<Map<String, dynamic>> verifyEmail(
      String email,
      int otp,
      ) async {
    final requestBody = {
      "email": email,
      "otp": otp.toString(),
    };

    print("Body Parameter : $requestBody");

    var responseJson = await signUpRepos.verifyOtp(requestBody);
    print(responseJson);

    return responseJson;
  }

}
