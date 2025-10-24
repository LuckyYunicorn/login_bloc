import 'package:flutter/material.dart';

import '../../components/text_field_custom.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            spacing: 20,
            children: [
              SizedBox(height: 40,),
              Icon(Icons.lock_outline, size: 50),
              TextFieldCustom(controller: _nameController, labelText: "Email"),

              TextFieldCustom(controller: _emailController, labelText: "Email"),
              TextFieldCustom(
                controller: _passwordController,
                labelText: "Password",
              ),
              ElevatedButton(onPressed: () {}, child: Text("Signup")),
            ],
          ),
        ),
      ),
    );
  }
}
