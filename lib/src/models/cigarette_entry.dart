import 'package:hive/hive.dart';

part 'cigarette_entry.g.dart';

@HiveType(typeId: 1)
class CigaretteEntry {
  @HiveField(0)
  int id;

  @HiveField(1)
  DateTime dateTime;

  @HiveField(2)
  int? cravingsLevel;

  @HiveField(3)
  String? mood;

  CigaretteEntry({
    required this.id,
    required this.dateTime,
    this.cravingsLevel,
    this.mood,
  });
}
