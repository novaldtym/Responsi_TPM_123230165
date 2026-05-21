import 'package:hive/hive.dart';

part 'favorite_model.g.dart';

@HiveType(typeId: 0)
class FavoriteModel extends HiveObject {
  @HiveField(0)
  final String spellName;

  @HiveField(1)
  final String spellUse;

  @HiveField(2)
  final int spellIndex;

  @HiveField(3)
  final String username;

  FavoriteModel({
    required this.spellName,
    required this.spellUse,
    required this.spellIndex,
    required this.username,
  });
}
