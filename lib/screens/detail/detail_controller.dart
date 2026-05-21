import 'package:get/get.dart';
import '../../models/book_model.dart';

class DetailController extends GetxController {
  late BookModel book;

  @override
  void onInit() {
    super.onInit();
    book = Get.arguments as BookModel;
  }
}
