import 'package:auth_with_bloc/auth/bloc/login/login_event.dart';
import 'package:auth_with_bloc/auth/bloc/models/login_req_model.dart';
import 'package:auth_with_bloc/auth/screens/signup_screen.dart';
import 'package:auth_with_bloc/components/text_field_custom.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/login/login_bloc.dart';
import '../bloc/login/login_state.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<LoginBloc, LoginState>(
        builder: (context, state) {
          if (state is LoginLoadingState) {
            return Center(child: CircularProgressIndicator.adaptive());
          } else if (state is LoginLoadedState) {
            return Center(child: Text("Done ${state.loginResModel.username}"));
          } else if (state is LoginErrorState) {
            return Center(child: Text(state.errorMessage));
          } else {
            return SafeArea(
              child: SingleChildScrollView(
                child: Column(
                  spacing: 20,
                  children: [
                    SizedBox(height: 40),
                    Icon(Icons.lock_outline, size: 50),
                    TextFieldCustom(
                      controller: _emailController,
                      labelText: "Email",
                    ),
                    TextFieldCustom(
                      controller: _passwordController,
                      labelText: "Password",
                    ),

                    ElevatedButton(
                      onPressed: () {
                        BlocProvider.of<LoginBloc>(context).add(
                          LoginReqEvent(
                            loginReqModel: LoginReqModel(
                              username: _emailController.text,
                              password: _passwordController.text,
                            ),
                          ),
                        );
                      },
                      child: Text("Login"),
                    ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text("Don't have an account "),
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignupScreen(),
                              ),
                            );
                          },
                          child: Text(
                            "Signup",
                            style: TextStyle(
                              color: Colors.blue,
                              fontSize: 18,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
