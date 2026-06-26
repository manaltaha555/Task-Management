import 'package:get_it/get_it.dart';
import 'package:dio/dio.dart';
import 'package:task_manager/features/authentication/presentation/cubit/auth_cubit.dart';
import 'package:task_manager/features/authentication/data/repositories/auth_repository_impl.dart';
import 'package:task_manager/features/authentication/data/dataresources/auth_local_datasource.dart';
import 'package:task_manager/features/authentication/data/dataresources/auth_remote_datasource.dart';
import 'package:task_manager/features/authentication/domain/repository/auth_repository.dart';
import 'package:task_manager/features/tasks/data/datasources/local/projects_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/local/tasks_local_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/remote/project_remote_data_source.dart';
import 'package:task_manager/features/tasks/data/datasources/remote/tasks_remote_data_source.dart';
import 'package:task_manager/features/tasks/data/repositories/project_repository_impl.dart';
import 'package:task_manager/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:task_manager/features/tasks/domain/repositories/project_repository.dart';
import 'package:task_manager/features/tasks/domain/repositories/task_repository.dart';
import 'package:task_manager/features/tasks/domain/usecases/add_task_usecase.dart';
import 'package:task_manager/features/tasks/domain/usecases/create_project_usecase.dart';
import 'package:task_manager/features/tasks/domain/usecases/delete_project_usecase.dart';
import 'package:task_manager/features/tasks/domain/usecases/delete_task_usecase.dart';
import 'package:task_manager/features/tasks/domain/usecases/get_all_tasks_usecase.dart';
import 'package:task_manager/features/tasks/domain/usecases/get_projects_usecase.dart';
import 'package:task_manager/features/tasks/domain/usecases/toggle_task_usecase.dart';
import 'package:task_manager/features/profile/presentation/cubit/theme_cubit.dart';
import 'package:task_manager/features/profile/data/datasource/local/theme_local_data_source.dart';
import 'package:task_manager/features/tasks/presentation/cubits/project_cubit.dart';
import 'package:task_manager/features/tasks/presentation/cubits/task_cubit.dart';
import 'package:task_manager/services/api_service.dart';
import 'package:task_manager/services/hive_service.dart';
import 'package:task_manager/services/secure_storage_service.dart';

final sl = GetIt.instance;

void setup() {
  // External
  sl.registerLazySingleton(() => Dio());

  // Core services
  sl.registerLazySingleton(() => HiveService.instance);
  sl.registerLazySingleton(() => SecureStorageService());
  sl.registerLazySingleton(
    () => ApiService(dio: sl(), secureStorageService: sl()),
  );

  // Data sources
  sl.registerLazySingleton(() => AuthRemoteDatasource(sl<Dio>()));
  sl.registerLazySingleton(
    () => AuthLocalDatasource(hiveService: sl(), secureStorageService: sl()),
  );
  sl.registerLazySingleton(() => TasksRemoteDataSource(apiService: sl()));
  sl.registerLazySingleton(() => TasksLocalDataSource(hiveService: sl()));
  sl.registerLazySingleton(() => ProjectsRemoteDataSource(apiService: sl()));
  sl.registerLazySingleton(() => ProjectsLocalDataSource(hiveService: sl()));
  sl.registerLazySingleton(() => ThemeLocalDataSource(sl()));

  // Repositories
  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(remote: sl(), local: sl()),
  );
  sl.registerLazySingleton<TaskRepository>(
    () => TaskRepositoryImpl(remoteDataSource: sl(), localDataSource: sl()),
  );
  sl.registerLazySingleton<ProjectRepository>(
    () => ProjectRepositoryImpl(
      remoteDataSource: sl(),
      localDataSource: sl(),
      tasksLocalDataSource: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetProjectTasksUseCase(repository: sl()));
  sl.registerLazySingleton(() => AddTaskUseCase(repository: sl()));
  sl.registerLazySingleton(() => ToggleTaskUseCase(repository: sl()));
  sl.registerLazySingleton(() => GetProjectsUseCase(repository: sl()));
  sl.registerLazySingleton(() => CreateProjectUseCase(repository: sl()));
  sl.registerLazySingleton(() => DeleteTaskUseCase(repository: sl()));
  sl.registerLazySingleton(() => DeleteProjectUseCase(repository: sl()));

  // Feature / Theme
  sl.registerLazySingleton(() => ThemeCubit(sl()));

  // Cubits
  sl.registerLazySingleton(() => AuthCubit(sl()));
  sl.registerLazySingleton(
    () => TaskCubit(
      getProjectTasksUseCase: sl(),
      addTaskUseCase: sl(),
      toggleTaskUseCase: sl(),
      deleteTaskUseCase: sl(),
    ),
  );
  sl.registerLazySingleton(
    () => ProjectCubit(
      getProjectsUseCase: sl(),
      createProjectUseCase: sl(),
      deleteProjectUseCase: sl(),
    ),
  );
}
