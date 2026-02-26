import 'package:anantnetra_task/features/login/presentation/views/widgets/signin_viewbody.dart';
import 'package:flutter/material.dart';

class SignInView extends StatelessWidget {
  const SignInView({super.key});
  static const String routeName = 'login';
  @override
  Widget build(BuildContext context) {
    return const SignInViewBody(isLoading: false);
  }
}
