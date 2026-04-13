import 'package:flutter/material.dart';

class RegisterController extends ChangeNotifier {
  final TextEditingController emailRegisterController = TextEditingController();
  final TextEditingController passwordRegisterController =
      TextEditingController();
  final TextEditingController passwordConfirmRegisterController =
      TextEditingController();
  bool isHiddenPasswordConfirm = true;
  bool isHiddenPassword = true;

  void isHidden() {
    isHiddenPassword = !isHiddenPassword;
    notifyListeners();
  }

  final GlobalKey<FormState> formKey = GlobalKey();
  void isHiddenConfirm() {
    isHiddenPasswordConfirm = !isHiddenPasswordConfirm;
    notifyListeners();
  }
}
