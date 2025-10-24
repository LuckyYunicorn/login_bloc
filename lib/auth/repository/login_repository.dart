import 'dart:convert';
import 'package:auth_with_bloc/auth/bloc/models/login_req_model.dart';
import 'package:auth_with_bloc/auth/bloc/models/login_res_model.dart';
import 'package:http/http.dart' as http;

class LoginRepository {
  Future<http.Response> login({
    required String username,
    required String password,
  }) async {
    try {
      var url = "https://dummyjson.com/auth/login";
      LoginReqModel body = LoginReqModel(
        username: username,
        password: password,
      );
      http.Response response = await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode(body.toJson()),
      );

      return response;
    } catch (e) {
      throw Exception(e);
    }
  }
}
