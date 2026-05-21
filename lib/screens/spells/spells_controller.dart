import 'package:get/get.dart';
import '../../models/spell_model.dart';
import '../../models/favorite_model.dart';
import '../../services/api_service.dart';
import '../../services/auth_service.dart';
import '../../services/hive_service.dart';
import '../../routes/app_routes.dart';

class SpellsController extends GetxController {
  var spells = <SpellModel>[].obs;
  var isLoading = true.obs;
  var username = ''.obs;
  var favoriteIndices = <int>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() async {
    isLoading.value = true;
    username.value = await AuthService.getUsername() ?? 'Guest';

    try {
      spells.value = await ApiService.fetchSpells();
      refreshFavorites();
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat spells: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void refreshFavorites() {
    final favs = HiveService.getFavoritesByUsername(username.value);
    favoriteIndices.value = favs.map((f) => f.spellIndex).toList();
  }

  bool isFavorite(int spellIndex) {
    return favoriteIndices.contains(spellIndex);
  }

  void toggleFavorite(SpellModel spell) async {
    final favItem = FavoriteModel(
      spellName: spell.spell,
      spellUse: spell.use,
      spellIndex: spell.index,
      username: username.value,
    );
    await HiveService.toggleFavorite(favItem);
    refreshFavorites();
  }

  void logout() async {
    await AuthService.logout();
    Get.offAllNamed(Routes.login);
  }
}
