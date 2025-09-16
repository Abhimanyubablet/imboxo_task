
import '../../../../core/network/network_api_services.dart';

class LoginRepos {
  final _apiService = NetworkApiServices();

  Future<dynamic> loginApi(var data) async {
    String endpoint = 'login';

    Map<String, String> headers = {
      'accept': 'application/json',
      'Content-Type': 'multipart/form-data',
    };
    dynamic response = await _apiService.post(
      endpoint, headers: headers, body: data,);
    return response;
  }

}