
import 'dart:convert';

import '../../../../core/network/network_api_services.dart';

class SignUpRepos {
  final _apiService = NetworkApiServices();

  Future<dynamic> signUpApi(var data) async {
    String endpoint = 'signup';

    Map<String, String> headers = {
      'accept': 'application/json',
      'Content-Type': 'multipart/form-data',
    };
    dynamic response = await _apiService.post(endpoint, headers: headers, body: data,);
    return response;
  }

  Future<dynamic> verifyOtp(var data) async {
    String endpoint = 'email-verify';

    Map<String, String> headers = {
      'accept': 'application/json',
      'Content-Type': 'multipart/form-data',
    };

    dynamic response = await _apiService.post(
      endpoint,
      headers: headers,
      body: data,
    );
    return response;
  }

}