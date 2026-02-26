import 'package:anantnetra_task/core/utils/widgets/app_text_styles.dart';
import 'package:flutter/material.dart';

class TermsAndPrivacyView extends StatelessWidget {
  static const routeName = '/termsPrivacy';

  const TermsAndPrivacyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Terms & Privacy", style: AppTextStyles.bold16),
        centerTitle: true,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// ------------------- TERMS -------------------
            Text(
              "Terms of Use",
              style: AppTextStyles.bold15.copyWith(
                color: const Color.fromARGB(255, 177, 3, 3),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              """
By using our application, you agree to comply with these Terms of Use.

You agree to use the service responsibly and not engage in any unlawful or harmful activities. Any misuse of the application may result in suspension or termination of your access.

We reserve the right to update or modify these terms at any time. Continued use of the application after changes are made constitutes acceptance of the revised terms.
              """,
              style: AppTextStyles.regular14.copyWith(height: 1.6),
            ),

            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),

            /// ------------------- PRIVACY -------------------
            Text(
              "Privacy Policy",
              style: AppTextStyles.bold15.copyWith(
                color: const Color.fromARGB(255, 177, 3, 3),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              """
We value your privacy and are committed to protecting your personal information.

Personal data such as your name, email address, or phone number is stored securely and used solely to enhance your experience within the app.

Location data is accessed only when you choose to use the “Get Current Location” feature to set or update your address.

We also collect a device notification token (Push Token) to send you updates about your tasks, account activity, or important announcements.

We do not sell, trade, or share your personal information with third parties without your explicit consent, unless required by law.
              """,
              style: AppTextStyles.regular14.copyWith(height: 1.6),
            ),

            const SizedBox(height: 12),
            const Divider(),
            const SizedBox(height: 12),

            /// ------------------- CONTACT -------------------
            Text(
              "Contact Us",
              style: AppTextStyles.bold15.copyWith(
                color: const Color.fromARGB(255, 177, 3, 3),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              """
If you have any questions regarding these Terms of Use or our Privacy Policy, please contact us at:

ِAppSupport@gmail.com
              """,
              style: AppTextStyles.regular14.copyWith(height: 1.6),
            ),
          ],
        ),
      ),
    );
  }
}
