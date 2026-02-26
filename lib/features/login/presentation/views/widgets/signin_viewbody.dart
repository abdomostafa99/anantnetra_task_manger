import 'package:anantnetra_task/core/helper_functions/build_appbar_with_logo.dart';
import 'package:anantnetra_task/core/utils/widgets/outline_text_botton.dart';
import 'package:anantnetra_task/core/utils/widgets/terms_and_condition_for_signin_view.dart';
import 'package:anantnetra_task/features/login/presentation/views/widgets/divider_section_row.dart';
import 'package:anantnetra_task/features/login/presentation/views/widgets/email_and_pass_input_section.dart';
import 'package:anantnetra_task/features/login/presentation/views/widgets/social_icons_section.dart';
import 'package:anantnetra_task/features/signup/views/signup_view.dart';
import 'package:flutter/material.dart';

class SignInViewBody extends StatelessWidget {
  const SignInViewBody({super.key, required this.isLoading});
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: buildAppbarWithLogo(context),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromARGB(255, 222, 227, 243), Colors.white],
          ),
        ),
        child: SafeArea(
          child: AbsorbPointer(
            absorbing: isLoading,
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                bottom: bottomInset + 20,
              ),
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height -
                      kToolbarHeight -
                      MediaQuery.of(context).padding.top,
                ),
                child: IntrinsicHeight(
                  child: Column(
                    children: [
                      const Spacer(),
                      EmailAndPassInputSection(isLoading: isLoading),
                      const SizedBox(height: 10),
                      OutLineTextButton(
                        title: "Create New Account",
                        ontap: () {
                          Navigator.pushNamed(context, SignUpView.routeName);
                        },
                      ),
                      const Spacer(),
                      DividerSectionRow(text: "or"),
                      const Spacer(),
                      const SocialIconsSection(),
                      const Spacer(flex: 2),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 20),
                        child: TermsAndConditionsForSignInView(),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
