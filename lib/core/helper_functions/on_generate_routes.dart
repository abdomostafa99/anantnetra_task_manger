import 'package:anantnetra_task/core/utils/widgets/terms__and_privacy_view.dart';
import 'package:anantnetra_task/features/home/presentation/views/home.view.dart';
import 'package:anantnetra_task/features/login/presentation/views/signin_view.dart';
import 'package:anantnetra_task/features/login/presentation/views/widgets/reset_password_view.dart';
import 'package:anantnetra_task/features/signup/views/signup_view.dart';
import 'package:flutter/material.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SignInView.routeName:
      return MaterialPageRoute(builder: (context) => const SignInView());

    case SignUpView.routeName:
      return MaterialPageRoute(builder: (context) => const SignUpView());

    case ResetPasswordView.routeName:
      return MaterialPageRoute(builder: (context) => ResetPasswordView());

    case TermsAndPrivacyView.routeName:
      return MaterialPageRoute(builder: (_) => const TermsAndPrivacyView());

    case HomeView.routeName:
      return MaterialPageRoute(builder: (_) => const HomeView());

    default:
      return MaterialPageRoute(builder: (context) => const Scaffold());
  }
}
