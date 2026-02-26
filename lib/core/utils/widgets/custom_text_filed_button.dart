import 'package:anantnetra_task/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextElevatedButton extends StatelessWidget {
  const CustomTextElevatedButton({
    super.key,
    this.ontap,
    required this.textOrWidget,
  });

  final Widget textOrWidget;
  final void Function()? ontap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 45,
      width: double.infinity,
      child: ElevatedButton(
        style: ButtonStyle(
          backgroundColor: const WidgetStatePropertyAll(AppColors.primary),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
          elevation: const WidgetStatePropertyAll(2),
        ),
        onPressed: ontap,
        child: textOrWidget,
      ),
    );
  }
}
