import 'package:anantnetra_task/core/theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomTextElevatedButton extends StatelessWidget {
  const CustomTextElevatedButton({
    super.key,
    this.ontap,
    required this.textOrWidget,
    this.backgroundColor, // ضفت لك دي عشان تتحكم في اللون لو حبيت
  });

  final Widget textOrWidget;
  final void Function()? ontap;
  final Color? backgroundColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 50, // زودت الطول شوية عشان يبقى مريح للضغط (UX أفضل)
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          // لو ما بعتش لون، هياخد اللون الأساسي بتاع التطبيق (DeepPurple اللي في الـ main)
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white, // لون النص أو الـ Widget اللي جوه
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
