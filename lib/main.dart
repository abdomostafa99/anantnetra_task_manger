import 'package:anantnetra_task/core/helper_functions/on_generate_routes.dart';
import 'package:anantnetra_task/features/login/presentation/views/signin_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Anant Task Manager',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),

      // 👇 مهم جداً
      initialRoute: SignInView.routeName,
      onGenerateRoute: onGenerateRoute,
    );
  }
}
