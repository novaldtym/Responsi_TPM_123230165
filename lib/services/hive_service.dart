import 'package:hive_flutter/hive_flutter.dart';
import '../models/favorite_model.dart';

class HiveService {
  static final Box<FavoriteModel> _favBox = Hive.box<FavoriteModel>('favBox');

  static Future<void> addFavorite(FavoriteModel item) async {
    await _favBox.add(item);
  }

  static List<FavoriteModel> getFavoritesByUsername(String username) {
    return _favBox.values.where((item) => item.username == username).toList();
  }

  static bool isFavorite(String username, int spellIndex) {
    return _favBox.values.any(
      (item) => item.username == username && item.spellIndex == spellIndex,
    );
  }

  static Future<void> toggleFavorite(FavoriteModel item) async {
    final keys = _favBox.keys.toList();
    final values = _favBox.values.toList();

    for (int i = 0; i < values.length; i++) {
      if (values[i].username == item.username &&
          values[i].spellIndex == item.spellIndex) {
        await _favBox.delete(keys[i]);
        return;
      }
    }
    await _favBox.add(item);
  }

  static Future<void> removeFavorite(String username, int spellIndex) async {
    final keys = _favBox.keys.toList();
    final values = _favBox.values.toList();

    for (int i = 0; i < values.length; i++) {
      if (values[i].username == username &&
          values[i].spellIndex == spellIndex) {
        await _favBox.delete(keys[i]);
        return;
      }
    }
  }

  static Future<void> deleteFavoriteItem(int hiveKey) async {
    await _favBox.delete(hiveKey);
  }

  static List<dynamic> getFavoriteKeysByUsername(String username) {
    final keys = _favBox.keys.toList();
    final values = _favBox.values.toList();
    List<dynamic> userKeys = [];

    for (int i = 0; i < values.length; i++) {
      if (values[i].username == username) {
        userKeys.add(keys[i]);
      }
    }
    return userKeys;
  }
}
