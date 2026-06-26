import 'package:hive_ce/hive.dart';

class HiveService {
  HiveService._();

  static final HiveService instance = HiveService._();

  Future<void> put<T>(String box, String key, T value) async {
    final b = await Hive.openBox(box);
    await b.put(key, value);
  }

  Future<T?> get<T>(String box, String key) async {
    final b = await Hive.openBox(box);
    return b.get(key) as T?;
  }

  Future<void> clear(String box) async {
    final b = await Hive.openBox(box);
    await b.clear();
  }

  Future<void> clearAllBoxes() async {
    await Hive.deleteFromDisk();
  }

  Future<void> deleteBox(String box) async {
    if (Hive.isBoxOpen(box)) {
      final b = Hive.box(box);
      await b.close();
    }
    await Hive.deleteBoxFromDisk(box);
  }
}
