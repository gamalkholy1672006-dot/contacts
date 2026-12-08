import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class CustomFloatingActionButton extends StatelessWidget {
  final bool isAddButtonVisible;
  final bool isDeleteButtonVisible;
  final VoidCallback showAddContact;
  final VoidCallback deleteContact;

  const CustomFloatingActionButton({
    super.key,
    required this.deleteContact,
    required this.isAddButtonVisible,
    required this.isDeleteButtonVisible,
    required this.showAddContact,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Visibility(
          visible: isDeleteButtonVisible,
          child: FloatingActionButton(
            backgroundColor: AppColors.red,
            tooltip: "Delete",
            onPressed: deleteContact,
            child: Icon(Icons.delete, color: AppColors.white, size: 28),
          ),
        ),
        SizedBox(height: 8),
        Visibility(
          visible: isAddButtonVisible,
          child: FloatingActionButton(
            backgroundColor: AppColors.white,
            tooltip: "Add Contact",
            onPressed: showAddContact,
            child: Icon(Icons.add, color: AppColors.primaryColor, size: 28),
          ),
        ),
      ],
    );
  }
}