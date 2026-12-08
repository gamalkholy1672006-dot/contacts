import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

import '../core/app_assets.dart';
import '../core/app_styles.dart';

class EmptyUsers extends StatelessWidget {
  const EmptyUsers({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Lottie.asset(AppAnimations.emptyList),
              Text(
                "There is no Contacts Added here",
                style: AppStyles.medium20White,
              ),
            ],
          ),
        ),],
      ),
    );
  }
}
