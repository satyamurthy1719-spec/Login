import 'package:flutter/material.dart';
import 'package:login/services/auth_services.dart';
import 'package:login/widgets/app_bar_widget.dart';
import 'package:login/widgets/buttons.dart';
import 'package:login/widgets/email_password_widget.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final emailController = TextEditingController();

  Future<void> reset() async {
    await Auth().sendPasswordResetEmail(emailController.text.trim());
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Reset Email Sent')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const AppBarWidget(title: 'Forgot Password'),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              EmailWidget(emailController: emailController),
              const SizedBox(height: 16),
              ElevatedButtonWidget(inputText: 'Submit', func: reset),
            ],
          ),
        ),
      ),
    );
  }
}