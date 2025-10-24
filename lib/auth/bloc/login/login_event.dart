import 'package:auth_with_bloc/auth/bloc/models/login_req_model.dart';
import 'package:equatable/equatable.dart';

sealed class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginReqEvent extends LoginEvent {
  final LoginReqModel? loginReqModel;
  LoginReqEvent({required this.loginReqModel});

  @override
  List<Object?> get props => [loginReqModel];
}
