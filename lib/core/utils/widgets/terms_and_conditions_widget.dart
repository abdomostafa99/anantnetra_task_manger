import 'package:anantnetra_task/core/theme/app_colors.dart';
import 'package:anantnetra_task/core/utils/widgets/app_text_styles.dart';
import 'package:anantnetra_task/core/utils/widgets/terms__and_privacy_view.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class TermsAndConditionsWidget extends StatefulWidget {
  const TermsAndConditionsWidget({super.key, required this.onChanged});

  final ValueChanged<bool> onChanged;

  @override
  State<TermsAndConditionsWidget> createState() =>
      _TermsAndConditionsWidgetState();
}

class _TermsAndConditionsWidgetState extends State<TermsAndConditionsWidget> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Checkbox(
          activeColor: AppColors.primary,
          value: isChecked,
          checkColor: Colors.white,
          onChanged: (value) {
            setState(() => isChecked = value ?? false);
            widget.onChanged(isChecked);
          },
        ),
        SizedBox(
          width: MediaQuery.sizeOf(context).width - 32 - 48,
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(
                  text: "By creating an account, you agree to our ",
                  style: AppTextStyles.regular12.copyWith(color: Colors.black),
                ),
                TextSpan(
                  text: "Terms",
                  style: AppTextStyles.regular12.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.pushNamed(
                        context,
                        TermsAndPrivacyView.routeName,
                      );
                    },
                ),
                TextSpan(
                  text: " and have read and acknowledge the ",
                  style: AppTextStyles.regular12.copyWith(color: Colors.black),
                ),
                TextSpan(
                  text: "Privacy Policy.",
                  style: AppTextStyles.regular12.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w600,
                  ),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      Navigator.pushNamed(
                        context,
                        TermsAndPrivacyView.routeName,
                      );
                    },
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
