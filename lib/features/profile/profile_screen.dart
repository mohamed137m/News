import 'dart:io';

import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:news/core/components/custom_svg_picture.dart';
import 'package:news/features/auth/login/login_screen.dart';
import 'package:news/features/profile/profile_controller.dart';
import 'package:news/features/profile/widget/showModalBottomSheetProfile.dart';
import 'package:provider/provider.dart';

import '../../core/data/local_data/preferences_manager.dart';
import '../../core/theme/ligth_color.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (BuildContext context) => ProfileController(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'My Profile',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Center(
              child: Consumer<ProfileController>(
                builder:
                    (
                      BuildContext context,
                      ProfileController controller,
                      Widget? child,
                    ) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Center(
                            child: Stack(
                              alignment: Alignment.bottomRight,
                              children: [
                                CircleAvatar(
                                  radius: 55,
                                  backgroundColor: Colors.transparent,
                                  backgroundImage:
                                      controller.selectImage == null
                                      ? AssetImage(
                                          'asset/images/backgraoundHeader.png',
                                        )
                                      : FileImage(
                                          File(controller.selectImage!.path),
                                        ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    showImageSourceDialog(context: context);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(100),
                                      color: Theme.of(
                                        context,
                                      ).colorScheme.primaryContainer,
                                    ),
                                    width: 40,
                                    height: 40,
                                    child: Icon(Icons.camera_alt),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(height: 8),
                          Center(
                            child: Text(
                              textAlign: TextAlign.center,
                              _userName(),
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                          ),
                          SizedBox(height: 50),
                          _buildProfileItem(
                            urlImage: 'Personal Info',
                            title: 'asset/images/profile.svg',
                            onTap: () {
                              showModalBottomSheet(
                                backgroundColor: Colors.transparent,
                                isScrollControlled: true,
                                context: context,
                                builder: (BuildContext context) {
                                  return FractionallySizedBox(
                                    heightFactor: .65,
                                    child: Showmodalbottomsheetprofile(),
                                  );
                                },
                              ).then((value) {
                                controller.loadDataUser();
                              });
                            },
                          ),
                          _buildProfileItem(
                            urlImage: 'Language',
                            title: 'asset/images/language.svg',
                            onTap: () {},
                          ),
                          _buildProfileItem(
                            urlImage: controller.countryName ?? ' Country',
                            title: 'asset/images/country.svg',
                            onTap: () {
                              showCountryPicker(
                                context: context,
                                showPhoneCode:
                                    true, // optional. Shows phone code before the country name.
                                onSelect: (Country country) {
                                  controller.saveCountry(country);
                                },
                              );
                            },
                          ),
                          _buildProfileItem(
                            urlImage: 'Terms & Conditions',
                            title: 'asset/images/terms_conditions.svg',
                            onTap: () {},
                          ),
                          _buildProfileItem(
                            urlImage: 'Logout',
                            title: 'asset/images/logout.svg',
                            onTap: () async {
                              await PreferencesManager().clear();
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (BuildContext context) {
                                    return LoginScreen();
                                  },
                                ),
                              );
                            },
                            color: LightColor.primaryColor,
                            isDivider: false,
                          ),
                        ],
                      );
                    },
              ),
            ),
          ),
        ),
      ),
    );
  }

  void showImageSourceDialog({required BuildContext context}) {
    final controller = context.read<ProfileController>();
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return SimpleDialog(
          title: Text(
            'Choose Image Source',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          children: [
            SimpleDialogOption(
              padding: EdgeInsets.all(8),
              onPressed: () async {
                Navigator.pop(context);
                controller.imagePicker(source: ImageSource.camera);
              },
              child: Row(
                children: [
                  Icon(Icons.camera_alt),
                  SizedBox(width: 8),
                  Text(
                    'Camera',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
            SimpleDialogOption(
              padding: EdgeInsets.all(16),
              onPressed: () async {
                Navigator.pop(context);
                controller.imagePicker(source: ImageSource.gallery);
              },
              child: Row(
                children: [
                  Icon(Icons.photo_camera_back_rounded),
                  SizedBox(width: 8),
                  Text(
                    'Gallery',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildProfileItem({
    required String urlImage,
    required String title,
    required Function onTap,
    Color color = Colors.black,
    bool isDivider = true,
  }) {
    return Column(
      children: [
        ListTile(
          onTap: () => onTap(),
          leading: CustomSvgPicture(urlImage: title),
          title: Text(
            urlImage,
            style: TextStyle(
              color: color,
              fontSize: 16,
              fontWeight: FontWeight.w400,
            ),
          ),
          trailing: SvgPicture.asset(
            'asset/images/arrow.svg',
            colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
          ),
        ),
        if (isDivider) Divider(color: Colors.grey),
      ],
    );
  }

  String _userName() {
    final userName = PreferencesManager().getString('user_name') ?? "Geste";
    return userName;
  }
}


  // String _userEmail() {
  //   final userEmail = PreferencesManager().getString('user_email') ?? "Geste";
  //   if (userEmail.isNotEmpty) {
  //     return userEmail.split('@')[0];
  //   }
  //   return "Geste";
  // }