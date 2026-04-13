import 'package:country_picker/country_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news/core/data/local_data/preferences_manager.dart';
import 'package:news/core/mixin/safenotifay.dart';

class ProfileController extends ChangeNotifier with Safenotifay {
  XFile? selectImage;
  String? username;
  String? countryName;
  String? countryCode;
  Future<void> imagePicker({required ImageSource source}) async {
    selectImage = await ImagePicker().pickImage(source: source);
    notify();
  }

  ProfileController() {
    loadDataUser();
  }
  loadDataUser() {
    username = PreferencesManager().getString('user_name') ?? '';
    countryName = PreferencesManager().getString('country_name') ?? '';
    countryCode = PreferencesManager().getString('country_code') ?? '';
    notify();
  }

  saveCountry(Country selectedCountry) {
    PreferencesManager().setString('country_name', selectedCountry.name) ?? '';
    PreferencesManager().setString(
          'country_code',
          selectedCountry.countryCode,
        ) ??
        '';

    countryName = selectedCountry.name;
    countryCode = selectedCountry.countryCode;

    notify();
  }
}
