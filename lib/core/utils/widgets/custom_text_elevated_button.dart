import 'package:anantnetra_task/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextElevatedButton extends StatelessWidget {
  const CustomTextElevatedButton({
    super.key,
    this.ontap,
    required this.textOrWidget,
    this.backgroundColor,
  });

  final Widget textOrWidget;
  final void Function()? ontap;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          elevation: 2,
        ),
        onPressed: ontap,
        child: textOrWidget,
      ),
    );
  }
}
