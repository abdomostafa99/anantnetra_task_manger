import 'package:anantnetra_task/core/helper_functions/on_generate_routes.dart';
import 'package:anantnetra_task/core/network/dio_client.dart';
import 'package:anantnetra_task/core/service/task_service.dart';
import 'package:anantnetra_task/features/home/data/repos/task_repository_impl.dart';
import 'package:anantnetra_task/features/home/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:anantnetra_task/features/login/presentation/views/signin_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runApp(const AnantnetraTaskMangerApp());
}

class AnantnetraTaskMangerApp extends StatelessWidget {
  const AnantnetraTaskMangerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TaskCubit(
        repository: TaskRepositoryImpl(
          service: TaskService(
            dio: DioClient().dio,
          ),
        ),
      ),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Anant Task Manager',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        initialRoute: SignInView.routeName,
        onGenerateRoute: onGenerateRoute,
      ),
    );
  }
}
