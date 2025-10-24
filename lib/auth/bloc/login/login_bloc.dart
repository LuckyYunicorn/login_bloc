import 'dart:convert';

import 'package:auth_with_bloc/auth/bloc/login/login_event.dart';
import 'package:auth_with_bloc/auth/bloc/login/login_state.dart';
import 'package:auth_with_bloc/auth/bloc/models/login_req_model.dart';
import 'package:auth_with_bloc/auth/bloc/models/login_res_model.dart';
import 'package:auth_with_bloc/auth/repository/login_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginState()) {
    on<LoginReqEvent>((event, emit) async {
      emit(LoginLoadingState());
      try {
        LoginRepository loginRepository = LoginRepository();
        http.Response response = await loginRepository.login(
          username: event.loginReqModel?.username ?? "",
          password: event.loginReqModel?.password ?? "",
        );
        var res = jsonDecode(response.body);
        if (response.statusCode == 200) {
          LoginResModel loginResModel;

          loginResModel = LoginResModel.fromJson(res);

          emit(LoginLoadedState(loginResModel: loginResModel));
        } else {
          emit(LoginErrorState(errorMessage: res['message']));
        }
      } catch (e) {
        emit(LoginErrorState(errorMessage: e.toString()));
      }
    });
  }
}
