import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/utils/validators.dart';
import '../../viewmodels/auth_view_model.dart';
import '../../data/repositories/transit_repository.dart';
import '../widgets/app_text_field.dart';
import 'home_screen.dart';

class LoginScreen extends StatefulWidget {
  static const routeName = '/login';

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController(text: 'student@test.com');
  final _passwordController = TextEditingController(text: '123456');
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    final authVm = context.watch<AuthViewModel>();
    final repository = context.read<TransitRepository>();

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              const Icon(Icons.directions_bus_rounded, size: 88),
              const SizedBox(height: 24),
              const Text(
                'Smart Transit',
                style: TextStyle(
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Login to continue planning your trip',
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 30),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    AppTextField(
                      controller: _emailController,
                      hint: 'Email',
                      prefixIcon: Icons.email_outlined,
                      validator: Validators.validateEmail,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _passwordController,
                      hint: 'Password',
                      prefixIcon: Icons.lock_outline,
                      validator: Validators.validatePassword,
                      obscureText: _obscure,
                      suffixIcon:
                          _obscure ? Icons.visibility : Icons.visibility_off,
                      onSuffixTap: () {
                        setState(() => _obscure = !_obscure);
                      },
                    ),
                    const SizedBox(height: 12),
                    if (authVm.errorMessage != null)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        margin: const EdgeInsets.only(bottom: 14),
                        decoration: BoxDecoration(
                          color: Colors.red.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          authVm.errorMessage!,
                          style: TextStyle(color: Colors.red.shade700),
                        ),
                      ),
                    authVm.isLoading
                        ? const Padding(
                            padding: EdgeInsets.all(14.0),
                            child: CircularProgressIndicator(),
                          )
                        : ElevatedButton(
                            onPressed: () async {
                              if (_formKey.currentState!.validate()) {
                                final success = await authVm.signIn(
                                  loginAction: () => repository.login(
                                    email: _emailController.text,
                                    password: _passwordController.text,
                                  ),
                                );

                                if (!mounted) return;

                                if (success) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Login successful'),
                                    ),
                                  );
                                  Navigator.pushReplacementNamed(
                                    context,
                                    HomeScreen.routeName,
                                  );
                                }
                              }
                            },
                            child: const Text('Login'),
                          ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Demo login:\nstudent@test.com / 123456',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}