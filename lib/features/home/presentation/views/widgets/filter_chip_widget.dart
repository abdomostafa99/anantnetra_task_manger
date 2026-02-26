import 'package:anantnetra_task/features/home/presentation/cubits/task_cubit/task_cubit.dart';
import 'package:anantnetra_task/features/home/presentation/cubits/task_cubit/task_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FilterChipWidget extends StatelessWidget {
  const FilterChipWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TaskCubit, TaskState>(
      builder: (context, state) {
        return Container(
          color: Colors.white,
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          child: Row(
            children: TaskFilter.values.map((filter) {
              final label =
                  filter.name[0].toUpperCase() + filter.name.substring(1);
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: _Chip(
                  label: label,
                  isSelected: state.currentFilter == filter,
                  onTap: () => context.read<TaskCubit>().filterTasks(filter),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}

class _Chip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _Chip(
      {required this.label, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF6C63FF) : const Color(0xFFF0F1F5),
          borderRadius: BorderRadius.circular(30),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: isSelected ? Colors.white : const Color(0xFF8A94A6),
          ),
        ),
      ),
    );
  }
}
