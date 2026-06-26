import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task_manager/features/profile/presentation/cubit/theme_state.dart';
import 'package:task_manager/features/profile/data/datasource/local/theme_local_data_source.dart';

class ThemeCubit extends Cubit<ThemeState> {
  ThemeCubit(this.themeLocalDataSource) : super(const ThemeState());
  final ThemeLocalDataSource themeLocalDataSource;

  Future<void> loadTheme() async {
    final isDark = await themeLocalDataSource.isDark();
    emit(state.copyWith(isDark: isDark));
  }

  Future<void> toggleTheme() async {
    final newValue = !state.isDark;
    emit(state.copyWith(isDark: newValue));
    await themeLocalDataSource.toggleTheme(newValue);
  }
}
