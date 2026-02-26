import 'package:anantnetra_task/core/utils/widgets/app_text_styles.dart';
import 'package:anantnetra_task/core/utils/widgets/custom_text_elevated_button.dart';
import 'package:anantnetra_task/core/utils/widgets/custom_text_form_field.dart';
import 'package:anantnetra_task/core/utils/widgets/terms_and_conditions_widget.dart';
import 'package:flutter/material.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key, required this.isLoading});

  final bool isLoading;

  @override
  State<SignUpViewBody> createState() => _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  late String email, password, userName;
  bool isTermsAccepted = false;

  void _onSubmit() {
    if (formKey.currentState!.validate()) {
      formKey.currentState!.save();
      if (isTermsAccepted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Account created successfully (UI Only)"),
          ),
        );
      } else {
        // رسالة تنبيه للموافقة على الشروط
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("You must accept the terms and conditions"),
          ),
        );
      }
    } else {
      setState(() {
        autovalidateMode = AutovalidateMode.always;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        title: const Text(
          "Create New Account",
          style: AppTextStyles.bold18,
        ),
        backgroundColor: const Color.fromARGB(255, 222, 227, 243),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color.fromARGB(255, 222, 227, 243), Colors.white],
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Form(
              key: formKey,
              autovalidateMode: autovalidateMode,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTextFormField(
                    prifixIcon: const Icon(Icons.person, size: 26),
                    onSaved: (value) => userName = value!,
                    textInputType: TextInputType.name,
                    hintText: "Full Name", // شيلنا .tr()
                  ),
                  const SizedBox(height: 14),
                  CustomTextFormField(
                    prifixIcon: const Icon(Icons.email, size: 20),
                    onSaved: (value) => email = value!,
                    textInputType: TextInputType.emailAddress,
                    hintText: "Email",
                  ),
                  const SizedBox(height: 14),
                  CustomTextFormField(
                    prifixIcon: const Icon(Icons.lock, size: 20),
                    suffixIcon: const Icon(Icons.remove_red_eye),
                    onSaved: (value) => password = value!,
                    textInputType: TextInputType.visiblePassword,
                    hintText: "Password",
                  ),
                  const SizedBox(height: 30),
                  TermsAndConditionsWidget(
                    onChanged: (value) => isTermsAccepted = value,
                  ),
                  const SizedBox(height: 30),
                  CustomTextElevatedButton(
                    ontap: _onSubmit,
                    textOrWidget: const Text(
                      "Create New Account",
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
