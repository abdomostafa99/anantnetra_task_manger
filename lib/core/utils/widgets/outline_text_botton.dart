import 'package:anantnetra_task/core/utils/widgets/app_text_styles.dart';
import 'package:flutter/material.dart';

class OutLineTextButton extends StatelessWidget {
  const OutLineTextButton({
    super.key,
    required this.ontap,
    required this.title,
  });

  final void Function() ontap;
  final String title;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ), // ✅ padding واسع لسهولة الضغط
        child: Center(
          child: Text(
            title,
            style: AppTextStyles.bold16.copyWith(color: Colors.black),
          ),
        ),
      ),
    );
  }
}
