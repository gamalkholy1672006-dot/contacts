import 'dart:io';

import 'package:contact/core/image_picker_core.dart';
import 'package:contact/models/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../core/app_styles.dart';
import '../core/validation.dart';
import 'custom_textForm_field.dart';

class AddContactBottomSheet extends StatefulWidget {
  final List<ContactModel> contacts;
  final VoidCallback onContactAdded;

  const AddContactBottomSheet({
    super.key,
    required this.contacts,
    required this.onContactAdded,
  });

  @override
  State<AddContactBottomSheet> createState() => _AddContactBottomSheetState();
}

class _AddContactBottomSheetState extends State<AddContactBottomSheet> {
  late final TextEditingController userNameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneNumberController;
  final GlobalKey<FormState> _formkey = GlobalKey<FormState>();
  File? pickedImage;

  @override
  void initState() {
    super.initState();
    userNameController = TextEditingController();
    emailController = TextEditingController();
    phoneNumberController = TextEditingController();
  }

  @override
  void dispose() {
    userNameController.dispose();
    emailController.dispose();
    phoneNumberController.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    File? tempImage = await ImagePickerCore.galleryPicker();
    if (tempImage != null) {
      setState(() {
        pickedImage = tempImage;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.of(context).size;
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.primaryColor,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(28),
          topLeft: Radius.circular(28),
        ),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                flex: 4,
                child: GestureDetector(
                  onTap: _pickImage,
                  child: Container(
                    height: size.height * 0.16,
                    width: size.width * 0.4,
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColors.white),
                      borderRadius: BorderRadius.circular(28),
                    ),
                    child: pickedImage == null
                        ? Center(child: Lottie.asset(AppAnimations.imagePicker))
                        : ClipRRect(
                            borderRadius: BorderRadius.circular(28),
                            child: Image.file(pickedImage!, fit: BoxFit.cover),
                          ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                flex: 6,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ValueListenableBuilder(
                      valueListenable: userNameController,
                      builder: (context, value, child) => Text(
                        value.text.isEmpty ? 'User Name' : value.text,
                        style: AppStyles.font16WhiteMedium,
                      ),
                    ),
                    const Divider(color: AppColors.white),
                    ValueListenableBuilder(
                      valueListenable: emailController,
                      builder: (context, value, child) => Text(
                        value.text.isEmpty ? 'example@email.com' : value.text,
                        style: AppStyles.font16WhiteMedium,
                      ),
                    ),
                    const Divider(color: AppColors.white),
                    ValueListenableBuilder(
                      valueListenable: phoneNumberController,
                      builder: (context, value, child) => Text(
                        value.text.isEmpty ? '+200000000000' : value.text,
                        style: AppStyles.font16WhiteMedium,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Form(
            key: _formkey,
            child: Column(
              children: [
                CustomTextFormField(
                  controller: userNameController,
                  hintText: "Enter User Name ",
                  validator: (value) {
                    return Validation.notEmptyfieldValidator(
                      value,
                      "Please Enter a user name",
                    );
                  },
                ),
                const SizedBox(height: 8),
                CustomTextFormField(
                  controller: emailController,
                  hintText: 'Enter User Email ',
                  validator: (value) {
                    return Validation.emailValidator(value);
                  },
                ),
                const SizedBox(height: 8),
                CustomTextFormField(
                  controller: phoneNumberController,
                  hintText: 'Enter User Phone',
                  validator: (value) {
                    return Validation.notEmptyfieldValidator(
                      value,
                      "Please enter your phone number",
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.white,
              fixedSize: Size(size.width, size.height * 0.07),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            onPressed: addContact,
            child: Text("Enter User", style: AppStyles.elevatedButtonTextStyle),
          ),
        ],
      ),
    );
  }

  void addContact() {
    if (_formkey.currentState!.validate()) {
      widget.contacts.add(
        ContactModel(
          userName: userNameController.text,
          email: emailController.text,
          phone: phoneNumberController.text,
          imageFile: pickedImage,
        ),
      );
      widget.onContactAdded();
      setState(() {
        pickedImage = null;
      });

      Navigator.pop(context);
    }
  }
}
