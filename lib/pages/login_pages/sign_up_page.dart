import 'package:flutter/material.dart';

import 'package:login/pages/login_pages/login_page.dart';

import 'package:login/services/auth_services.dart';

import 'package:login/widgets/app_bar_widget.dart';
import 'package:login/widgets/buttons.dart';
import 'package:login/widgets/email_password_widget.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final emailController = TextEditingController();
  final pass1 = TextEditingController();
  final pass2 = TextEditingController();

  Future<void> register() async {
    if (pass1.text.trim() != pass2.text.trim()) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Passwords Must Match')),
      );
      return;
    }

    await Auth().signUpWithEmailAndPassword(
      emailController.text.trim(),
      pass1.text.trim(),
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registered Successfully')),
    );

    await Future.delayed(const Duration(seconds: 2));

    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(title: 'Sign Up'),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              EmailWidget(emailController: emailController),
              const SizedBox(height: 16),
              PasswordWidget(passwordController: pass1, label: 'Password', hint: 'Enter Password'),
              const SizedBox(height: 16),
              PasswordWidget(passwordController: pass2, label: 'Confirm Password', hint: 'Re-enter Password'),
              const SizedBox(height: 16),
              ElevatedButtonWidget(inputText: 'Register', func: register),
            ],
          ),
        ),
      ),
    );
  }
}