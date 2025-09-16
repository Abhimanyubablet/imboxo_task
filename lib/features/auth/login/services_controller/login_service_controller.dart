import '../repos/login_repo.dart';

class LoginController {
  LoginRepos loginRepos = LoginRepos();

  Future<Map<String, dynamic>> login(
      String email,
      String password,
      ) async {
    final requestBody = {
      "email": email,
      "password": password,
    };

    print("Body Parameter : $requestBody");

    var responseJson = await loginRepos.loginApi(requestBody);
    print(responseJson);

    return responseJson;
  }

}