import 'package:auth_with_bloc/auth/bloc/models/login_res_model.dart';
import 'package:equatable/equatable.dart';

class LoginInitialState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginState extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginLoadingState extends LoginState {}

class LoginLoadedState extends LoginState {
  final LoginResModel loginResModel;
  LoginLoadedState({required this.loginResModel});

  @override
  // TODO: implement props
  List<Object?> get props => [loginResModel];
}

class LoginErrorState extends LoginState {
  final String errorMessage;
  LoginErrorState({required this.errorMessage});

  @override
  // TODO: implement props
  List<Object?> get props => [errorMessage];
}
