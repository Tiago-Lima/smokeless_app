import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import '../models/cigarette_entry.dart';

class LocalStorage {
  static bool _initialized = false;

  static Future<void> initialize() async {
    if (_initialized) return;

    final dir = await getApplicationDocumentsDirectory();
    await Hive.initFlutter(dir.path);

    Hive.registerAdapter(CigaretteEntryAdapter());

    await Hive.openBox<CigaretteEntry>('cigarette_entries');
    await Hive.openBox('settings');

    _initialized = true;
  }

  static Box<CigaretteEntry> get entriesBox =>
      Hive.box<CigaretteEntry>('cigarette_entries');

  static Box get settingsBox => Hive.box('settings');
}
