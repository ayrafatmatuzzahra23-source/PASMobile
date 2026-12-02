import 'package:get/get.dart';
import 'package:pas_mobile/menu/feat.dart';
import 'package:pas_mobile/menu/home.dart';
import 'package:pas_mobile/menu/profile.dart';
import 'package:pas_mobile/pages/login_page.dart';
import 'package:pas_mobile/pages/main_menu_pages.dart';
import 'package:pas_mobile/pages/menu_drawer_page.dart';
import 'package:pas_mobile/pages/transaksi_pembelian_page.dart';

class Routes {
  static const String login = '/login';
  static const String menudrawerpage = '/menudrawerpage';
  static const String mainmenupage = '/mainmenupage';
  static const String featPage = '/featPage';
  static const String homePage = '/homePage';
  static const String profilePage = '/profilePage';
  static const String transaksipembelian = '/transaksipembelian';

  static final myPages = [
    GetPage(name: login, page: () => LoginPage()),
    GetPage(name: menudrawerpage, page: () => MenuDrawerPage()),
    GetPage(name: mainmenupage, page: () => MainMenuPage()),
    GetPage(name: featPage, page: () => FeatPage()),
    GetPage(name: homePage, page: () => HomePage()),
    GetPage(name: profilePage, page: () => ProfilePage()),
    GetPage(name: transaksipembelian, page: () => TransaksiPembelianPage()),
  ];
}
