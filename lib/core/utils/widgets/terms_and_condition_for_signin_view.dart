import 'package:anantnetra_task/core/theme/app_colors.dart';
import 'package:anantnetra_task/core/utils/widgets/app_text_styles.dart';
import 'package:anantnetra_task/core/utils/widgets/terms__and_privacy_view.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class TermsAndConditionsForSignInView extends StatelessWidget {
  const TermsAndConditionsForSignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.sizeOf(context).width - 60,
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(
              text: "By logging in with social account, you agree to our ",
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
                  Navigator.pushNamed(context, TermsAndPrivacyView.routeName);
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
                  Navigator.pushNamed(context, TermsAndPrivacyView.routeName);
                },
            ),
          ],
        ),
      ),
    );
  }
}
