import 'package:anantnetra_task/core/utils/widgets/app_text_styles.dart';
import 'package:flutter/material.dart';

class DividerSectionRow extends StatelessWidget {
  const DividerSectionRow({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(child: Divider(thickness: 0.9)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            text,
            style: AppTextStyles.bold12.copyWith(color: Colors.black),
          ),
        ),
        const Expanded(child: Divider(thickness: 0.9)),
      ],
    );
  }
}
