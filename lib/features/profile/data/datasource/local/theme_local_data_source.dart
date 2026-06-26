import 'package:task_manager/services/hive_service.dart';

class ThemeLocalDataSource {
  HiveService hiveService;
  ThemeLocalDataSource(this.hiveService);

  Future<bool> isDark() async {
    return await hiveService.get<bool>(
      "settings",
      "isDark",
    ) ?? false;
  }

  Future<void> toggleTheme(bool isDark) async {
    return hiveService.put<bool>("settings", "isDark", isDark);
  }
}
