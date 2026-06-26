import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:task_manager/core/core.dart';
import 'package:task_manager/features/tasks/presentation/cubits/project_cubit.dart';
import 'package:task_manager/features/tasks/presentation/cubits/project_state.dart';
import 'package:task_manager/features/tasks/presentation/widgets/sheet_field.dart';
import 'package:task_manager/widgets/custom_elevated_button.dart';
import 'package:task_manager/widgets/custom_snack_bar.dart';

class CreateProjectPage extends StatefulWidget {
  const CreateProjectPage({super.key});

  @override
  State<CreateProjectPage> createState() => _CreateProjectPageState();
}

class _CreateProjectPageState extends State<CreateProjectPage> {
  final _titleController = TextEditingController();
  final _descController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    await context.read<ProjectCubit>().createProject(
      _titleController.text.trim(),
      _descController.text.trim(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: BlocListener<ProjectCubit, ProjectState>(
        listener: (context, state) {
          if (state is ProjectError) {
            CustomSnackBar.show(state.message);
          }
          if (state is ProjectActionSuccess) {
            CustomSnackBar.show("Project created sucessfully");
            context.pop();
          }
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 64),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    IconButton(
                      onPressed: () => context.pop(),
                      icon: Icon(Icons.arrow_back_ios_new),
                    ),
                    SizedBox(width: 5),
                    Text('New project', style: textTheme.bodyMedium),
                  ],
                ),
                const SizedBox(height: 30),
                SheetField(
                  controller: _titleController,
                  label: 'Title',
                  hint: 'e.g. Website redesign',
                  validator: (v) =>
                      Validators.requiredField(v, fieldName: "Title"),
                ),
                const SizedBox(height: 20),
                SheetField(
                  controller: _descController,
                  label: 'Description',
                  hint: 'What is this project about?',
                  maxLines: 5,
                ),
                const SizedBox(height: 30),
                CustomElevatedButton(
                  onPressed: _submit,
                  text: "Create project",
                ),
                const SizedBox(height: 24),
                BlocSelector<ProjectCubit, ProjectState, bool>(
                  selector: (state) => state is ProjectActionLoading,
                  builder: (context, isLoading) {
                    if (isLoading) {
                      return Center(child: const CircularProgressIndicator());
                    }
                    return const SizedBox.shrink();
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
