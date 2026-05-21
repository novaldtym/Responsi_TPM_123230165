import 'package:get/get.dart';
import 'package:responsi_123230165/screens/login/login_view.dart';
import 'package:responsi_123230165/screens/books/books_view.dart';
import 'package:responsi_123230165/screens/detail/detail_view.dart';
import 'package:responsi_123230165/screens/spells/spells_view.dart';
import 'package:responsi_123230165/screens/favorite/favorite_view.dart';
import 'package:responsi_123230165/screens/profile/profile_view.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(name: Routes.login, page: () => LoginView()),
    GetPage(name: Routes.books, page: () => BooksView()),
    GetPage(name: Routes.detail, page: () => DetailView()),
    GetPage(name: Routes.spells, page: () => SpellsView()),
    GetPage(name: Routes.favoriteSpells, page: () => FavoriteView()),
    GetPage(name: Routes.profile, page: () => ProfileView()),
  ];
}
