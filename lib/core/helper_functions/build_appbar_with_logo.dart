import 'package:anantnetra_task/core/theme/app_colors.dart';
import 'package:anantnetra_task/core/utils/app_images.dart';
import 'package:flutter/material.dart';

AppBar buildAppbarWithLogo(BuildContext context) {
  return AppBar(
    leading: const SizedBox(),
    backgroundColor: AppColors.primary,
    centerTitle: true,
    title: SizedBox(
      height: 40,
      child: Image(image: AssetImage(Assets.imagesTasks)),
    ),
  );
}
