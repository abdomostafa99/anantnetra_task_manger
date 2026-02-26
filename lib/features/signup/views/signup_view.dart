import 'package:anantnetra_task/features/signup/views/widgets/signup_viewbody.dart';
import 'package:flutter/material.dart';

class SignUpView extends StatelessWidget {
  const SignUpView({super.key});

  static const String routeName = 'signup';

  @override
  Widget build(BuildContext context) {
    return const SignUpViewBody(isLoading: false);
  }
}
