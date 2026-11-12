import 'package:flutter/material.dart';

import '../widgets/auth_page.dart';
import '../widgets/validators.dart';
import 'sign_in_screen.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  static const route = '/reset';

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      showMessage(context, 'Password reset link has been sent');
    }
  }

  void _goBack() {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      Navigator.pushReplacementNamed(context, SignInScreen.route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthPage(
      title: 'Reset password',
      subtitle: 'Enter your login or email and we will send a reset link',
      children: [
        Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextFormField(
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                validator: validateEmail,
                decoration: const InputDecoration(
                  labelText: 'Login or email',
                  hintText: 'Enter your email',
                  prefixIcon: Icon(Icons.alternate_email),
                ),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submit,
                child: const Text('Reset password'),
              ),
              const SizedBox(height: 12),
              OutlinedButton(onPressed: _goBack, child: const Text('Back')),
            ],
          ),
        ),
      ],
    );
  }
}
