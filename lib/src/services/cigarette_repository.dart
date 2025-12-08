import 'package:hive/hive.dart';
import '../models/cigarette_entry.dart';
import 'local_storage.dart';

class CigaretteRepository {
  final Box<CigaretteEntry> _box = LocalStorage.entriesBox;

  List<CigaretteEntry> getAll() {
    return _box.values.toList();
  }

  Future<void> addEntry(CigaretteEntry entry) async {
    await _box.add(entry);
  }

  Future<void> deleteEntry(int index) async {
    await _box.deleteAt(index);
  }

  Future<void> clearAll() async {
    await _box.clear();
  }
}
