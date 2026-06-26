# Quick Reference: File Purposes & Contents

## 📌 Core Layer Files

### `lib/main.dart`
**Purpose**: Application entry point
**Contains**: 
- `void main()` function
- `runApp(MyApp())`
- MaterialApp setup with theme, routes, and home

**Example Imports**:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'core/theme/app_theme.dart';
import 'core/routes/app_routes.dart';
import 'core/di/service_locator.dart';
```

---

### `lib/core/constants/app_constants.dart`
**Purpose**: Application-wide constants and magic numbers
**Contains**: 
- Timeout values
- API endpoints (if any)
- Animation durations
- Max/min values

**Example**:
```dart
class AppConstants {
  static const int connectionTimeout = 30;
  static const int receiveTimeout = 30;
  static const String hiveBoxName = 'tasks_box';
}
```

---

### `lib/core/constants/string_constants.dart`
**Purpose**: All hardcoded UI strings in one place
**Contains**: 
- Dialog messages
- Button labels
- Error messages
- Validation messages

**Example**:
```dart
class StringConstants {
  static const String addTask = 'Add Task';
  static const String editTask = 'Edit Task';
  static const String deleteTask = 'Delete Task';
  static const String emptyTasks = 'No tasks yet. Create one!';
}
```

---

### `lib/core/theme/app_theme.dart`
**Purpose**: Theme configuration
**Contains**: 
- `lightTheme()` - Light mode ThemeData
- `darkTheme()` - Dark mode ThemeData
- Text theme definitions

**Example**:
```dart
class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      primaryColor: AppColors.primary,
      // ... more configuration
    );
  }
}
```

---

### `lib/core/theme/app_colors.dart`
**Purpose**: Centralized color palette
**Contains**: 
- Primary colors
- Accent colors
- Neutral/Gray colors
- Semantic colors (success, error, warning)

**Example**:
```dart
class AppColors {
  static const Color primary = Color(0xFF6366F1);
  static const Color secondary = Color(0xFF8B5CF6);
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
}
```

---

### `lib/core/routes/app_routes.dart`
**Purpose**: Route names and navigation setup
**Contains**: 
- Route name constants
- Named routes definition
- Navigation helper methods (optional)

**Example**:
```dart
class AppRoutes {
  static const String home = '/';
  static const String addTask = '/add-task';
  static const String editTask = '/edit-task/:id';
  
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const TasksPage());
      // ... other routes
    }
  }
}
```

---

### `lib/core/extensions/date_time_extension.dart`
**Purpose**: Helper methods for DateTime
**Contains**: 
- Methods to format dates
- Methods to compare dates
- Methods to calculate durations

**Example**:
```dart
extension DateTimeExtension on DateTime {
  String toFormattedString() => 'MMM dd, yyyy';
  
  bool isToday() => 
    year == DateTime.now().year &&
    month == DateTime.now().month &&
    day == DateTime.now().day;
  
  bool isOverdue() => isBefore(DateTime.now());
}
```

---

### `lib/core/extensions/string_extension.dart`
**Purpose**: Helper methods for String
**Contains**: 
- Case conversion methods
- Validation methods
- Truncation methods

**Example**:
```dart
extension StringExtension on String {
  bool isValidLength(int min, int max) => length >= min && length <= max;
  
  String capitalize() => 
    isEmpty ? '' : '${this[0].toUpperCase()}${substring(1)}';
  
  String truncate(int length) => 
    this.length > length ? '${substring(0, length)}...' : this;
}
```

---

### `lib/core/utils/storage_service.dart`
**Purpose**: Abstract interface for local storage
**Contains**: 
- Abstract methods for CRUD operations
- Generic methods for flexibility

**Example**:
```dart
abstract class StorageService {
  Future<void> save<T>(String key, T value);
  Future<T?> get<T>(String key);
  Future<void> delete(String key);
  Future<void> clear();
}
```

---

### `lib/core/widgets/custom_snack_bar.dart`
**Purpose**: Reusable SnackBar component
**Contains**: 
- Custom SnackBar styles
- Success/Error/Info variants
- Helper method to show snackbars

**Example**:
```dart
class CustomSnackBar {
  static void show(
    BuildContext context, {
    required String message,
    SnackBarType type = SnackBarType.info,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: type.color,
      ),
    );
  }
}

enum SnackBarType { success, error, info }
```

---

### `lib/core/widgets/empty_state_widget.dart`
**Purpose**: Reusable empty state UI
**Contains**: 
- Icon/image display
- Message text
- Optional action button

**Example**:
```dart
class EmptyStateWidget extends StatelessWidget {
  final String message;
  final IconData icon;
  final VoidCallback? onActionPressed;
  final String? actionLabel;

  const EmptyStateWidget({
    required this.message,
    this.icon = Icons.inbox,
    this.onActionPressed,
    this.actionLabel,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: Colors.grey),
          SizedBox(height: 16),
          Text(message),
          // ... action button
        ],
      ),
    );
  }
}
```

---

### `lib/core/di/service_locator.dart`
**Purpose**: Dependency Injection setup
**Contains**: 
- GetIt instance initialization
- All dependency registrations
- Singleton/factory definitions

**Example**:
```dart
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

void setupServiceLocator() {
  // Data sources
  getIt.registerSingleton<LocalTaskDataSource>(
    LocalTaskDataSourceImpl(storage: getIt()),
  );
  
  // Repositories
  getIt.registerSingleton<TaskRepository>(
    TaskRepositoryImpl(localDataSource: getIt()),
  );
  
  // Use cases
  getIt.registerSingleton<GetAllTasksUseCase>(
    GetAllTasksUseCase(repository: getIt()),
  );
  
  // Cubits
  getIt.registerSingleton<TaskCubit>(
    TaskCubit(
      getAllTasksUseCase: getIt(),
      addTaskUseCase: getIt(),
      updateTaskUseCase: getIt(),
      deleteTaskUseCase: getIt(),
    ),
  );
}
```

---

## 📦 Data Layer Files

### `lib/features/tasks/data/datasources/local_task_datasource.dart`
**Purpose**: Abstract interface for local data operations
**Contains**: 
- Abstract methods for CRUD operations
- Type hints and documentation

**Example**:
```dart
abstract class LocalTaskDataSource {
  Future<List<TaskModel>> getAllTasks();
  Future<TaskModel> addTask(TaskModel task);
  Future<void> updateTask(TaskModel task);
  Future<void> deleteTask(String taskId);
  Future<TaskModel?> getTaskById(String taskId);
}
```

---

### `lib/features/tasks/data/datasources/local_task_datasource_impl.dart`
**Purpose**: Implementation using Hive or SharedPreferences
**Contains**: 
- Actual CRUD logic
- Hive/SharedPreferences API calls
- Error handling

**Example** (Hive):
```dart
class LocalTaskDataSourceImpl implements LocalTaskDataSource {
  final HiveInterface hive;
  
  LocalTaskDataSourceImpl({required this.hive});
  
  late Box<TaskModel> taskBox;
  
  Future<void> init() async {
    Hive.registerAdapter(TaskModelAdapter());
    taskBox = await Hive.openBox<TaskModel>('tasks');
  }
  
  @override
  Future<List<TaskModel>> getAllTasks() async {
    return taskBox.values.toList();
  }
  
  @override
  Future<void> addTask(TaskModel task) async {
    await taskBox.put(task.id, task);
  }
  
  // ... other methods
}
```

---

### `lib/features/tasks/data/models/task_model.dart`
**Purpose**: Serializable task model (extends TaskEntity)
**Contains**: 
- Properties matching TaskEntity
- `fromJson()` constructor
- `toJson()` method
- `copyWith()` method

**Example**:
```dart
class TaskModel extends TaskEntity {
  TaskModel({
    required String id,
    required String title,
    required String description,
    required String priority,
    required DateTime dueDate,
    required bool isCompleted,
  }) : super(
    id: id,
    title: title,
    description: description,
    priority: priority,
    dueDate: dueDate,
    isCompleted: isCompleted,
  );
  
  factory TaskModel.fromJson(Map<String, dynamic> json) {
    return TaskModel(
      id: json['id'] as String,
      title: json['title'] as String,
      // ... other fields
    );
  }
  
  Map<String, dynamic> toJson() => {
    'id': id,
    'title': title,
    // ... other fields
  };
  
  TaskModel copyWith({
    String? id,
    String? title,
    // ... other parameters
  }) {
    return TaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      // ...
    );
  }
}
```

---

### `lib/features/tasks/data/repositories/task_repository_impl.dart`
**Purpose**: Repository implementation (bridges data and domain)
**Contains**: 
- Concrete implementation of abstract TaskRepository
- Calls to data sources
- Error handling and transformation

**Example**:
```dart
class TaskRepositoryImpl implements TaskRepository {
  final LocalTaskDataSource localDataSource;
  
  TaskRepositoryImpl({required this.localDataSource});
  
  @override
  Future<List<TaskEntity>> getAllTasks() async {
    try {
      return await localDataSource.getAllTasks();
    } catch (e) {
      throw Exception('Failed to fetch tasks: $e');
    }
  }
  
  @override
  Future<void> addTask(TaskEntity task) async {
    try {
      final taskModel = TaskModel(...task properties...);
      await localDataSource.addTask(taskModel);
    } catch (e) {
      throw Exception('Failed to add task: $e');
    }
  }
  
  // ... other methods
}
```

---

## 🎯 Domain Layer Files

### `lib/features/tasks/domain/entities/task_entity.dart`
**Purpose**: Core business object
**Contains**: 
- Properties defining a task
- Equality operators
- Immutability (const constructor)

**Example**:
```dart
class TaskEntity {
  final String id;
  final String title;
  final String description;
  final String priority; // 'Low', 'Medium', 'High', 'Urgent'
  final DateTime dueDate;
  final bool isCompleted;
  final DateTime createdAt;
  final DateTime updatedAt;
  
  const TaskEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.priority,
    required this.dueDate,
    required this.isCompleted,
    required this.createdAt,
    required this.updatedAt,
  });
  
  @override
  bool operator ==(Object other) =>
    identical(this, other) ||
    other is TaskEntity &&
    runtimeType == other.runtimeType &&
    id == other.id;
  
  @override
  int get hashCode => id.hashCode;
}
```

---

### `lib/features/tasks/domain/repositories/task_repository.dart`
**Purpose**: Abstract repository interface
**Contains**: 
- Method signatures only
- Documentation of contracts

**Example**:
```dart
abstract class TaskRepository {
  /// Fetch all tasks from storage
  Future<List<TaskEntity>> getAllTasks();
  
  /// Add a new task
  Future<void> addTask(TaskEntity task);
  
  /// Update existing task
  Future<void> updateTask(TaskEntity task);
  
  /// Delete task by ID
  Future<void> deleteTask(String taskId);
  
  /// Get task by ID
  Future<TaskEntity?> getTaskById(String taskId);
}
```

---

### `lib/features/tasks/domain/usecases/add_task_usecase.dart`
**Purpose**: Business logic for adding a task
**Contains**: 
- Call method with parameters
- Business rule validations
- Repository invocation

**Example**:
```dart
class AddTaskUseCase {
  final TaskRepository repository;
  
  AddTaskUseCase({required this.repository});
  
  Future<void> call(TaskEntity task) async {
    // Business logic/validation
    if (task.title.isEmpty) {
      throw ArgumentError('Task title cannot be empty');
    }
    
    if (task.dueDate.isBefore(DateTime.now())) {
      throw ArgumentError('Due date cannot be in the past');
    }
    
    // Call repository
    await repository.addTask(task);
  }
}
```

---

### `lib/features/tasks/domain/usecases/get_all_tasks_usecase.dart`
**Purpose**: Business logic for fetching tasks
**Contains**: 
- Fetching logic
- Optional filtering/sorting

**Example**:
```dart
class GetAllTasksUseCase {
  final TaskRepository repository;
  
  GetAllTasksUseCase({required this.repository});
  
  Future<List<TaskEntity>> call() async {
    final tasks = await repository.getAllTasks();
    
    // Optional: Sort by due date
    tasks.sort((a, b) => a.dueDate.compareTo(b.dueDate));
    
    return tasks;
  }
}
```

---

### `lib/features/tasks/domain/usecases/update_task_usecase.dart`
**Purpose**: Business logic for updating a task
**Contains**: 
- Update validation
- Repository invocation

---

### `lib/features/tasks/domain/usecases/delete_task_usecase.dart`
**Purpose**: Business logic for deleting a task
**Contains**: 
- Deletion validation (optional confirmation)
- Repository invocation

---

## 🎨 Presentation Layer Files

### `lib/features/tasks/presentation/cubits/task_state.dart`
**Purpose**: State classes for Cubit
**Contains**: 
- Abstract TaskState class
- Concrete state classes

**Example**:
```dart
abstract class TaskState {
  const TaskState();
}

class TaskInitial extends TaskState {
  const TaskInitial();
}

class TaskLoading extends TaskState {
  const TaskLoading();
}

class TaskLoaded extends TaskState {
  final List<TaskEntity> tasks;
  const TaskLoaded({required this.tasks});
}

class TaskError extends TaskState {
  final String message;
  const TaskError({required this.message});
}

class TaskAdded extends TaskState {
  const TaskAdded();
}

class TaskDeleted extends TaskState {
  const TaskDeleted();
}
```

---

### `lib/features/tasks/presentation/cubits/task_cubit.dart`
**Purpose**: State management logic
**Contains**: 
- State manipulation methods
- Use case invocations
- Error handling

**Example**:
```dart
class TaskCubit extends Cubit<TaskState> {
  final GetAllTasksUseCase getAllTasksUseCase;
  final AddTaskUseCase addTaskUseCase;
  final UpdateTaskUseCase updateTaskUseCase;
  final DeleteTaskUseCase deleteTaskUseCase;
  
  TaskCubit({
    required this.getAllTasksUseCase,
    required this.addTaskUseCase,
    required this.updateTaskUseCase,
    required this.deleteTaskUseCase,
  }) : super(const TaskInitial());
  
  Future<void> getAllTasks() async {
    try {
      emit(const TaskLoading());
      final tasks = await getAllTasksUseCase();
      emit(TaskLoaded(tasks: tasks));
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }
  
  Future<void> addTask(TaskEntity task) async {
    try {
      await addTaskUseCase(task);
      emit(const TaskAdded());
      await getAllTasks(); // Refresh list
    } catch (e) {
      emit(TaskError(message: e.toString()));
    }
  }
  
  // ... other methods
}
```

---

### `lib/features/tasks/presentation/pages/tasks_page.dart`
**Purpose**: Main tasks list screen
**Contains**: 
- AppBar with title
- BlocBuilder for state management
- List of tasks
- FAB for adding new task

**Example Structure**:
```dart
class TasksPage extends StatelessWidget {
  const TasksPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Tasks')),
      body: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          if (state is TaskLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (state is TaskError) {
            return Center(child: Text('Error: ${state.message}'));
          }
          
          if (state is TaskLoaded) {
            if (state.tasks.isEmpty) {
              return const EmptyStateWidget(message: 'No tasks');
            }
            return ListView.builder(
              itemCount: state.tasks.length,
              itemBuilder: (context, index) => TaskCardWidget(
                task: state.tasks[index],
              ),
            );
          }
          
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, AppRoutes.addTask),
        child: const Icon(Icons.add),
      ),
    );
  }
}
```

---

### `lib/features/tasks/presentation/pages/add_edit_task_page.dart`
**Purpose**: Form for creating/editing tasks
**Contains**: 
- Form fields (title, description, priority, due date)
- Input validation
- Save/Cancel buttons

---

### `lib/features/tasks/presentation/widgets/task_card_widget.dart`
**Purpose**: Individual task display
**Contains**: 
- Task information display
- Completion checkbox
- Edit/Delete buttons
- Priority indicator

---

### `lib/features/tasks/presentation/widgets/priority_selector_widget.dart`
**Purpose**: Priority dropdown selector
**Contains**: 
- Dropdown menu with priorities
- Icon/color indicators

---

### `lib/features/tasks/presentation/widgets/date_picker_widget.dart`
**Purpose**: Date selection widget
**Contains**: 
- Date picker trigger
- Selected date display
- Optional date formatting

---

## 🔗 Import Organization

### Don't Import Across Layers (Unidirectional)
```dart
// ✅ CORRECT
presentation/ → domain/ → data/
presentation/ → core/
domain/ → core/
data/ → core/

// ❌ WRONG
data/ → presentation/
domain/ → presentation/
domain/ → data/
```

### Example Correct Imports
```dart
// In presentation/cubits/task_cubit.dart
import '../../domain/usecases/add_task_usecase.dart';
import '../cubits/task_state.dart';

// In domain/usecases/add_task_usecase.dart
import '../repositories/task_repository.dart';
import '../entities/task_entity.dart';

// In data/repositories/task_repository_impl.dart
import '../../domain/repositories/task_repository.dart';
import '../datasources/local_task_datasource.dart';
```

---

This guide provides the complete blueprint for implementing your Task Manager app! 🎉
