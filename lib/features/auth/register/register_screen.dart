import 'package:flutter/material.dart';
import 'package:news/core/components/custom_an_account.dart';
import 'package:news/core/components/custom_elevated_button.dart';
import 'package:news/core/components/custom_image_header.dart';
import 'package:news/core/components/custom_lebal_text_field.dart';
import 'package:news/core/components/custom_text_form_field.dart';
import 'package:news/core/components/custom_text_title.dart';
import 'package:news/core/data/local_data/preferences_manager.dart';
import 'package:news/features/auth/login/login_screen.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final TextEditingController emailEditingController = TextEditingController();
  final TextEditingController userEditingController = TextEditingController();
  final TextEditingController passwordEditingController =
      TextEditingController();
  final TextEditingController confirmPasswordEditingController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? errorMessage;
  bool isLoading = false;

  Future<void> registered() async {
    setState(() {
      errorMessage = null;
      isLoading = true;
    });

    final savedEmail = PreferencesManager().getString('user_email');
    final username = userEditingController.text.trim();
    final enteredEmail = emailEditingController.text.trim();
    final enteredPassword = passwordEditingController.text.trim();
    final confirmPassword = confirmPasswordEditingController.text.trim();

    if (savedEmail != null && savedEmail == enteredEmail) {
      setState(() {
        errorMessage = 'User already registered';
        isLoading = false;
      });
      return;
    }

    if (enteredPassword != confirmPassword) {
      setState(() {
        errorMessage = 'Passwords do not match';
        isLoading = false;
      });
      return;
    }

    await PreferencesManager().setString('user_email', enteredEmail);
    await PreferencesManager().setString('user_name', username);
    await PreferencesManager().setString('user_password', enteredPassword);
    await PreferencesManager().setBool('is_logged_in', false);

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  @override
  void dispose() {
    emailEditingController.dispose();
    passwordEditingController.dispose();
    confirmPasswordEditingController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('asset/images/background.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CustomImageHeader(),
                    const SizedBox(height: 16),
                    const CustomTextTitle(),
                    const SizedBox(height: 16),
                    const CustomLebalTextField(title: 'username'),
                    const SizedBox(height: 8),
                    CustomTextFormField(
                      controller: userEditingController,
                      hintText: 'Please enter your username',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your username';
                        }

                        return null;
                      },
                    ),
                    const SizedBox(height: 8),
                    const CustomLebalTextField(title: 'Email'),
                    const SizedBox(height: 16),
                    CustomTextFormField(
                      controller: emailEditingController,
                      hintText: 'Please enter your email',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your email';
                        }
                        final emailRegExp = RegExp(
                          r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
                        );
                        if (!emailRegExp.hasMatch(value.trim())) {
                          return 'Please enter a valid email';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    const CustomLebalTextField(title: 'Password'),
                    const SizedBox(height: 8),
                    CustomTextFormField(
                      controller: passwordEditingController,
                      obscureText: true,
                      hintText: 'Please enter your password',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your password';
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 16),
                    const CustomLebalTextField(title: 'Confirm Password'),
                    const SizedBox(height: 8),
                    CustomTextFormField(
                      controller: confirmPasswordEditingController,
                      obscureText: true,
                      hintText: 'Please confirm your password',
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please confirm your password';
                        }
                        if (value.length < 8) {
                          return 'Password must be at least 8 characters';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 12),
                    if (errorMessage != null)
                      Text(
                        errorMessage!,
                        style: const TextStyle(color: Colors.red),
                      ),
                    const SizedBox(height: 20),
                    isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : CustomElevatedButton(
                            child: 'Sign Up',
                            onPressed: () async {
                              if (_formKey.currentState?.validate() ?? false) {
                                await registered();
                              }
                            },
                          ),
                    const SizedBox(height: 24),
                    CustomAnAccount(
                      title: 'Have an account ?',
                      subTitle: 'Sign In',
                      onTap: () {
                        Navigator.pop(context);
                      },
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
