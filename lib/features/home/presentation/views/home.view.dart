import 'package:anantnetra_task/core/helper_functions/build_appbar_with_logo.dart';
import 'package:anantnetra_task/features/home/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:anantnetra_task/features/home/presentation/cubits/task_cubit/task_state.dart';
import 'package:anantnetra_task/features/home/presentation/views/widgets/empty_state.dart';
import 'package:anantnetra_task/features/home/presentation/views/widgets/error_state.dart';
import 'package:anantnetra_task/features/home/presentation/views/widgets/filter_chip_widget.dart';
import 'package:anantnetra_task/features/home/presentation/views/widgets/stats_bar.dart';
import 'package:anantnetra_task/features/home/presentation/views/widgets/task_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});
  static const String routeName = 'homeView';

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    context.read<TaskCubit>().loadTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: buildAppbarWithLogo(context),
      body: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF6C63FF)),
            );
          }

          if (state is TaskError) {
            return ErrorState(
              message: state.message,
              onRetry: () => context.read<TaskCubit>().loadTasks(),
            );
          }

          if (state is TaskLoaded) {
            return Column(
              children: [
                const StatsBar(),
                const FilterChipWidget(),
                Expanded(child: _buildTaskList(state)),
              ],
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildTaskList(TaskLoaded state) {
    if (state.filteredTasks.isEmpty) return const EmptyState();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 12),
      itemCount: state.filteredTasks.length,
      itemBuilder: (context, index) =>
          TaskCard(task: state.filteredTasks[index]),
    );
  }
}
