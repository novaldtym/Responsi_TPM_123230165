import 'package:get/get.dart';
import '../../models/book_model.dart';
import '../../services/api_service.dart';
import '../../services/auth_service.dart';
import '../../routes/app_routes.dart';

class BooksController extends GetxController {
  var books = <BookModel>[].obs;
  var isLoading = true.obs;
  var username = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadData();
  }

  void loadData() async {
    isLoading.value = true;
    username.value = await AuthService.getUsername() ?? 'Guest';

    try {
      books.value = await ApiService.fetchBooks();
    } catch (e) {
      Get.snackbar('Error', 'Gagal memuat buku: $e');
    } finally {
      isLoading.value = false;
    }
  }

  void logout() async {
    await AuthService.logout();
    Get.offAllNamed(Routes.login);
  }
}
