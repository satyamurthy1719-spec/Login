import 'package:flutter/material.dart';
import 'package:login/pages/login_pages/sign_up_page.dart';
import 'package:login/pages/login_pages/forgot_password_page.dart';
import 'package:login/pages/app_pages/home_page.dart';
import 'package:login/services/auth_services.dart';
import 'package:login/widgets/app_bar_widget.dart';
import 'package:login/widgets/buttons.dart';
import 'package:login/widgets/email_password_widget.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> signIn() async {
    await Auth().signInWithEmailAndPassword(
      emailController.text.trim(),
      passwordController.text.trim(),
    );
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const HomePage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(title: 'Login'),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EmailWidget(emailController: emailController),
              const SizedBox(height: 16),
              PasswordWidget(
                passwordController: passwordController,
                label: 'Password',
                hint: 'Enter Password',
              ),
              const SizedBox(height: 16),
              ElevatedButtonWidget(inputText: 'Login', func: signIn),
              TextButtonWidget(
                inputText: 'Forgot Password',
                func: () async => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const ForgotPassword())),
              ),
              TextButtonWidget(
                inputText: 'Create Account',
                func: () async => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SignUp())),
              ),
            ],
          ),
        ),
      ),
    );
  }
}