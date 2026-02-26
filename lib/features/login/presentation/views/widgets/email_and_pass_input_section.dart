import 'package:anantnetra_task/core/utils/widgets/custom_text_elevated_button.dart';
import 'package:anantnetra_task/core/utils/widgets/custom_text_form_field.dart';
import 'package:anantnetra_task/features/home/presentation/views/home.view.dart';
import 'package:anantnetra_task/features/login/presentation/views/widgets/reset_password_view.dart';
import 'package:flutter/material.dart';

class EmailAndPassInputSection extends StatefulWidget {
  const EmailAndPassInputSection({super.key, required this.isLoading});

  final bool isLoading;
  @override
  State<EmailAndPassInputSection> createState() =>
      _EmailAndPassInputSectionState();
}

class _EmailAndPassInputSectionState extends State<EmailAndPassInputSection> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  String? email, password;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      autovalidateMode: autovalidateMode,
      child: Column(
        children: [
          CustomTextFormField(
            prifixIcon: const Icon(Icons.email, size: 20),
            textInputType: TextInputType.emailAddress,
            hintText: "Email",
            onSaved: (value) => email = value,
          ),
          const SizedBox(height: 14),
          CustomTextFormField(
            prifixIcon: const Icon(Icons.lock, size: 20),
            suffixIcon: const Icon(Icons.remove_red_eye),
            textInputType: TextInputType.visiblePassword,
            hintText: "Password",
            onSaved: (value) => password = value,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, ResetPasswordView.routeName);
                },
                child: const Text(
                  "Forgot Password?",
                  style: TextStyle(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          CustomTextElevatedButton(
            textOrWidget: widget.isLoading
                ? const SizedBox(
                    height: 20,
                    width: 20,
                    child: CircularProgressIndicator(
                        color: Colors.white, strokeWidth: 2),
                  )
                : const Text(
                    "Login",
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.bold),
                  ),
            ontap: () {
              Navigator.pushNamed(context, HomeView.routeName);
            },
          ),
        ],
      ),
    );
  }
}
