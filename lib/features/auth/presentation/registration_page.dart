import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:internshipproject/core/utils/auth_notifiers.dart';
import 'package:internshipproject/features/auth/presentation/widgets/custom_textfield.dart';
import 'package:beamer/beamer.dart';

class RegistrationPage extends ConsumerStatefulWidget {
  const RegistrationPage({super.key});

  @override
  ConsumerState<RegistrationPage> createState() => _RegistrationPageState();
}

class _RegistrationPageState extends ConsumerState<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final auth = ref.read(authNotifierProvider.notifier);

    return Scaffold(
      body: Center(
        child: SingleChildScrollView(
          child: Card(
            margin: const EdgeInsets.all(24),
            elevation: 8,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: _formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'Create Account',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      controller: nameController,
                      label: 'Name',
                      icon: Icons.person,
                    ),

                    const SizedBox(height: 12),

                    CustomTextFormField(
                      controller: emailController,
                      label: 'Email',
                      icon: Icons.email,
                      keyboardType: TextInputType.emailAddress,
                      validator: (val) =>
                          val == null || val.isEmpty ? 'Enter email' : null,
                    ),

                    const SizedBox(height: 12),

                    CustomTextFormField(
                      controller: passwordController,
                      label: 'Password',
                      icon: Icons.lock,
                      isPassword: true, // 👁️ enabled
                      validator: (val) =>
                          val == null || val.isEmpty ? 'Enter password' : null,
                    ),

                    const SizedBox(height: 12),

                    CustomTextFormField(
                      controller: confirmController,
                      label: 'Confirm Password',
                      icon: Icons.lock,
                      isPassword: true, // 👁️ enabled
                      validator: (_) => auth.validatePassword(
                        passwordController.text,
                        confirmController.text,
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: () async {
                        // make async
                        if (_formKey.currentState!.validate()) {
                          final success = await auth.register(
                            nameController.text,
                            emailController.text,
                            passwordController.text,
                          );

                          if (success) {
                            Beamer.of(context).beamToNamed('/login');
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Email already exists'),
                              ),
                            );
                          }
                        }
                      },
                      child: const Text('Register'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
