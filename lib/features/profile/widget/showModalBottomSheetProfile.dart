import 'package:flutter/material.dart';
import 'package:news/core/components/custom_lebal_text_field.dart';
import 'package:news/core/components/custom_text_form_field.dart';
import 'package:news/core/data/local_data/preferences_manager.dart';

class Showmodalbottomsheetprofile extends StatefulWidget {
  const Showmodalbottomsheetprofile({super.key});

  @override
  State<Showmodalbottomsheetprofile> createState() =>
      _ShowmodalbottomsheetprofileState();
}

class _ShowmodalbottomsheetprofileState
    extends State<Showmodalbottomsheetprofile> {
  @override
  void initState() {
    super.initState();
    _loadDataUser();
  }

  final TextEditingController emailEditingController = TextEditingController();
  final TextEditingController userEditingController = TextEditingController();
  final GlobalKey<FormState> _key = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 75,
      width: double.infinity,
      decoration: BoxDecoration(
        color: Color(0xffF5F5F5),
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(16),
          topLeft: Radius.circular(16),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Form(
            key: _key,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(100),
                      color: Color(0xff363636),
                    ),
                    width: 32,
                    height: 4,
                  ),
                ),
                SizedBox(height: 16),
                Text('Profile Info'),
                SizedBox(height: 16),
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
                SizedBox(height: 42),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    fixedSize: Size(MediaQuery.of(context).size.width, 48),
                  ),
                  onPressed: () {
                    _validatorData();
                    Navigator.pop(context);
                  },
                  child: Text('Save'),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _loadDataUser() {
    userEditingController.text =
        PreferencesManager().getString('user_name') ?? '';
    emailEditingController.text =
        PreferencesManager().getString('user_email') ?? '';
  }

  _validatorData() {
    if (_key.currentState?.validate() ?? false) {
      PreferencesManager().setString('user_name', userEditingController.text);
      PreferencesManager().setString('user_email', emailEditingController.text);
    }
  }


  
}
