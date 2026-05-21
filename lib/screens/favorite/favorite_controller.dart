import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../models/favorite_model.dart';
import '../../services/hive_service.dart';
import '../../services/auth_service.dart';
import '../../services/notification_service.dart';

class FavoriteController extends GetxController {
  var favoriteItems = <FavoriteModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  void loadFavorites() async {
    String currentUser = await AuthService.getUsername() ?? '';
    favoriteItems.value = HiveService.getFavoritesByUsername(currentUser);
  }

  void deleteItem(int index) {
    Get.defaultDialog(
      title: 'Hapus Favorite',
      middleText: 'Yakin ingin menghapus spell ini dari favorit?',
      textConfirm: 'Ya, Hapus',
      textCancel: 'Batal',
      confirmTextColor: Colors.white,
      buttonColor: Colors.red,
      onConfirm: () async {
        String currentUser = await AuthService.getUsername() ?? '';
        List<dynamic> keys = HiveService.getFavoriteKeysByUsername(currentUser);
        
        if (index < keys.length) {
          final spellName = favoriteItems[index].spellName;
          int hiveKey = keys[index];
          await HiveService.deleteFavoriteItem(hiveKey);
          
          // Show local notification
          NotificationService.showNotification(
            title: 'Favorite Dihapus',
            body: '$spellName telah dihapus dari favorit',
          );
          
          Get.back();
          loadFavorites();
          Get.snackbar('Berhasil', 'Spell dihapus dari favorit');
        }
      },
    );
  }
}
