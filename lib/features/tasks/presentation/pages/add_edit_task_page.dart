import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/features/tasks/data/models/priority.dart';
import 'package:task_manager/features/tasks/data/models/status.dart';
import 'package:task_manager/features/tasks/presentation/cubits/task_cubit.dart';
import 'package:task_manager/features/tasks/presentation/cubits/task_state.dart';
import 'package:task_manager/features/tasks/presentation/widgets/priority_picker.dart';
import 'package:task_manager/features/tasks/presentation/widgets/segment_picker.dart';
import 'package:task_manager/widgets/custom_elevated_button.dart';
import 'package:task_manager/widgets/custom_snack_bar.dart';

class AddTaskScreen extends StatefulWidget {
  const AddTaskScreen({super.key, required this.projectId});

  final int projectId;

  @override
  State<AddTaskScreen> createState() => _AddTaskScreenState();
}

class _AddTaskScreenState extends State<AddTaskScreen> {
  final _titleController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  Status _status = Status.pending;
  Priority _priority = Priority.medium;

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await context.read<TaskCubit>().addTask(
      widget.projectId,
      _titleController.text.trim(),
      _status,
      _priority,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final scheme = theme.colorScheme;

    return BlocListener<TaskCubit, TaskState>(
      listener: (context, state) {
        if (state is TaskActionSuccess) Navigator.pop(context);
        if (state is TaskError) {
          CustomSnackBar.show(state.message);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: scheme.surface,
          elevation: 0,
          scrolledUnderElevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
            onPressed: () => context.pop(),
          ),
          title: Text('Add task', style: textTheme.headlineMedium),
        ),
        body: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const _FieldLabel('Task title'),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _titleController,
                  autofocus: true,
                  maxLines: 4,
                  validator: (v) => Validators.requiredField(v, fieldName: "Title"),
                  style: textTheme.labelLarge!.copyWith(
                      fontWeight: FontWeight.w500
                    ),
                  decoration: InputDecoration(
                    hintText: 'e.g. Write unit tests',
                    hintStyle: textTheme.labelLarge!.copyWith(
                      color: scheme.onSurfaceVariant,
                      fontWeight: FontWeight.w500
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                const _FieldLabel('Status'),
                const SizedBox(height: 8),
                SegmentedPicker<Status>(
                  values: Status.values,
                  selected: _status,
                  label: (s) => switch (s) {
                    Status.pending => 'Pending',
                    Status.inProgress => 'In progress',
                    Status.done => 'Done',
                  },
                  onChanged: (s) => setState(() => _status = s),
                ),
                const SizedBox(height: 24),
                const _FieldLabel('Priority'),
                const SizedBox(height: 8),
                PriorityPicker(
                  selected: _priority,
                  onChanged: (p) => setState(() => _priority = p),
                ),
                const SizedBox(height: 36),
                CustomElevatedButton(text: 'Add task', onPressed: _submit),
                const SizedBox(height: 16),
                BlocSelector<TaskCubit, TaskState, bool>(
                  selector: (state) => state is TaskActionLoading,
                  builder: (context, loading) {
                    if (!loading) return const SizedBox.shrink();
                    return Center(
                      child:  CircularProgressIndicator(
                          color: scheme.primary,
                        ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Text(
      text,
      style: Theme.of(context).textTheme.labelMedium?.copyWith(
        color: scheme.onSurfaceVariant,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}
