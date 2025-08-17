import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:realm_form/realm_form.dart';

import 'providers/register_provider.dart';

class RegisterForm extends ConsumerStatefulWidget {
  const RegisterForm({super.key});

  @override
  ConsumerState<RegisterForm> createState() => _RegisterFormState();
}

class _RegisterFormState extends ConsumerState<RegisterForm> {
  late final TextEditingController emailController;
  late final TextEditingController passwordController;
  late final TextEditingController confirmPasswordController;
  final formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
    confirmPasswordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final errors = ref.watch(registerErrorsProvider);
    final submitting = ref.watch(registerFormProvider).isLoading;
    final inputState = ref.watch(registerFormProvider.notifier);
    final inputNotifier = ref.read(registerFormProvider.notifier);

    final scaffoldMessenger = ScaffoldMessenger.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('Register')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formKey,
          child: Column(
            children: [
              AppField(
                controller: emailController,
                label: 'Email',
                error: errors['email'],
                onChanged: (value) => inputNotifier.updateField('email', value),
              ),
              const SizedBox(height: 12),
              AppField(
                controller: passwordController,
                label: 'Password',
                isPassword: false,
                error: errors['password'],
                onChanged: (value) =>
                    inputNotifier.updateField('password', value),
              ),
              const SizedBox(height: 12),
              AppField(
                controller: confirmPasswordController,
                label: 'Confirm Password',
                isPassword: false,
                error: errors['confirm_password'],
                onChanged: (value) =>
                    inputNotifier.updateField('confirm_password', value),
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: submitting
                    ? null
                    : () => inputState.submit((data) async {
                        await Future.delayed(
                          const Duration(seconds: 2),
                        ); // Simulate API call
                        scaffoldMessenger.showSnackBar(
                          const SnackBar(
                            content: Text('Registration Successful'),
                          ),
                        );
                      }),
                child: submitting
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Register'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
