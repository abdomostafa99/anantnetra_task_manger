import 'package:anantnetra_task/core/utils/app_images.dart';
import 'package:anantnetra_task/features/login/presentation/views/widgets/social_icon_button.dart';
import 'package:flutter/material.dart';

class SocialIconsSection extends StatelessWidget {
  const SocialIconsSection({super.key});

  void _showDisabledSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("التسجيل غير مفعل حالياً"),
        duration: Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SocialIconButton(
          title: "Continue with Google",
          color: Colors.white,
          textColor: Colors.black,
          image: Assets.imagesGoogleIcon,
          onTap: () => _showDisabledSnackBar(context),
        ),
        const SizedBox(height: 12),
        SocialIconButton(
          title: "Sign in with Apple",
          color: Colors.black,
          textColor: Colors.white,
          iconColor: Colors.white,
          image: Assets.imagesAppleIcon,
          onTap: () => _showDisabledSnackBar(context),
        ),
        const SizedBox(height: 30),
        TextButton(
          onPressed: () {
            _showDisabledSnackBar(context);
          },
          child: const Text(
            "Continue as Guest",
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
