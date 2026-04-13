import 'package:flutter/material.dart';

class LoginController extends ChangeNotifier {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey();
  bool isHiddenPassword = true;
  void isHidden() {
    isHiddenPassword = !isHiddenPassword;
    notifyListeners();
  }
}
