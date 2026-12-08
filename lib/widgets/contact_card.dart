import 'package:contact/models/contact_model.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../core/app_assets.dart';
import '../core/app_colors.dart';
import '../core/app_styles.dart';

class ContactCard extends StatelessWidget {
  ContactModel contact;

  ContactCard({
    super.key,
    required this.contact,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Stack(
            alignment: Alignment.bottomLeft,
            children: [
              Expanded(
                flex: 5,
                child: contact.imageFile == null
                    ? Lottie.asset(AppAnimations.imagePicker)
                    : ClipRRect(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(16),
                          topRight: Radius.circular(16),
                        ),
                        child: Image.file(
                          contact.imageFile!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
              ),
              Container(
                margin: EdgeInsets.all(8),
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  contact.userName,
                  style: AppStyles.cardUserNameTextStyle,
                ),
              ),
            ],
          ),
          Expanded(
            flex: 6,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Row(
                    children: [
                      Image.asset(AppIcons.emailIcon, height: 16, width: 20),
                      SizedBox(width: 8),
                      Text(
                        contact.email,
                        style: AppStyles.cardContentTextStyle,
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
                  Row(
                    children: [
                      Image.asset(AppIcons.phoneIcon, height: 16, width: 20),
                      SizedBox(width: 8),
                      Text(
                        contact.phone,
                        style: AppStyles.cardContentTextStyle,
                      ),
                    ],
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.red,
                    ),
                    onPressed: () {
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.delete, color: AppColors.white, size: 18),
                        Text(
                          "Delete",
                          style: AppStyles.cardContentTextStyle.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
