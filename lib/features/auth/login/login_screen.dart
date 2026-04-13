import 'package:flutter/material.dart';
import 'package:news/core/components/custom_an_account.dart';
import 'package:news/core/components/custom_elevated_button.dart';
import 'package:news/core/components/custom_image_header.dart';
import 'package:news/core/components/custom_lebal_text_field.dart';
import 'package:news/core/components/custom_text_form_field.dart';
import 'package:news/core/components/custom_text_title.dart';
import 'package:news/core/data/local_data/preferences_manager.dart';
import 'package:news/features/auth/register/register_screen.dart';
import 'package:news/features/main/main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController emailEditingController = TextEditingController();
  final TextEditingController passwordEditingController =
      TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  String? errorMessage;
  bool isLoading = false;

  Future<void> loggedIn() async {
    setState(() {
      errorMessage = null;
      isLoading = true;
    });

    final savedEmail = PreferencesManager().getString('user_email');
    final savedPassword = PreferencesManager().getString('user_password');

    final enteredEmail = emailEditingController.text.trim();
    final enteredPassword = passwordEditingController.text.trim();

    if (savedEmail != null &&
        savedPassword != null &&
        savedEmail == enteredEmail &&
        savedPassword == enteredPassword) {
      await PreferencesManager().setBool('is_logged_in', true);

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => MainScreen()),
      );
    } else {
      setState(() {
        errorMessage = 'Email or password is incorrect';
        isLoading = false;
      });
    }
  }

  @override
  void dispose() {
    emailEditingController.dispose();
    passwordEditingController.dispose();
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
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CustomImageHeader(),
                const SizedBox(height: 24),
                const CustomTextTitle(),
                const SizedBox(height: 16),
                const CustomLebalTextField(title: 'Email'),
                const SizedBox(height: 8),
                CustomTextFormField(
                  controller: emailEditingController,
                  hintText: 'mohamed@gmail.com',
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
                const SizedBox(height: 12),
                const CustomLebalTextField(title: 'Password'),
                const SizedBox(height: 8),
                CustomTextFormField(
                  controller: passwordEditingController,
                  obscureText: true,
                  hintText: '********',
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
                const SizedBox(height: 10),
                if (errorMessage != null)
                  Text(
                    errorMessage!,
                    style: const TextStyle(color: Colors.red),
                  ),
                const SizedBox(height: 20),
                CustomElevatedButton(
                  child: isLoading ? 'Loading...' : 'Sign in',
                  onPressed: isLoading
                      ? null
                      : () async {
                          if (_formKey.currentState?.validate() ?? false) {
                            await loggedIn();
                          }
                        },
                ),
                const SizedBox(height: 24),
                CustomAnAccount(
                  title: 'Don’t have an account ?',
                  subTitle: 'Sign Up',
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const RegisterScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
