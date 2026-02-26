import 'package:anantnetra_task/core/utils/widgets/app_text_styles.dart';
import 'package:anantnetra_task/core/utils/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';

class ResetPasswordView extends StatelessWidget {
  static const String routeName = 'resetPasswordPage';
  final TextEditingController emailController = TextEditingController();

  ResetPasswordView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text(
          "Reset Password",
          style: AppTextStyles.bold18,
        ),
        backgroundColor: const Color.fromARGB(255, 222, 227, 243),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [const Color.fromARGB(255, 222, 227, 243), Colors.white],
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Enter your email and we will send you a link to reset your password",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 20),
                CustomTextFormField(
                  controller: emailController,
                  textInputType: TextInputType.emailAddress,
                  hintText: "Email",
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ButtonStyle(
                      backgroundColor: WidgetStatePropertyAll(Colors.white)),
                  onPressed: () {
                    if (emailController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Please Enter Email"),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    Navigator.pop(context);
                  },
                  child: Text(
                    "Send",
                    style: AppTextStyles.bold13.copyWith(color: Colors.black),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
