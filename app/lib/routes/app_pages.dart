import 'package:app/features/home/bindings/home_binding.dart';
import 'package:app/features/home/homepage.dart';
import 'package:app/features/info/bindings/info_binding.dart';
import 'package:app/features/info/info_page.dart';
import 'package:app/features/kehamilan/bindings/kehamilan_binding.dart';
import 'package:app/features/kehamilan/bindings/kehamilan_input_binding.dart';
import 'package:app/features/kehamilan/kehamilan_input_page.dart';
import 'package:app/features/kehamilan/kehamilan_page.dart';
import 'package:app/features/maps/bindings/map_binding.dart';
import 'package:app/features/maps/maps_page.dart';
import 'package:app/features/pasien/bindings/pasien_binding.dart';
import 'package:app/features/pasien/bindings/pasien_input_binding.dart';
import 'package:app/features/pasien/pasien_input_page.dart';
import 'package:app/features/pasien/pasien_page.dart';
import 'package:app/features/pemeriksaan/bindings/pemeriksaan_binding.dart';
import 'package:app/features/pemeriksaan/bindings/pemeriksaan_input_binding.dart';
import 'package:app/features/pemeriksaan/pemeriksaan_detail_page.dart';
import 'package:app/features/pemeriksaan/pemeriksaan_input1_page.dart';
import 'package:app/features/pemeriksaan/pemeriksaan_input2_page.dart';
import 'package:app/features/pemeriksaan/pemeriksaan_input3_page.dart';
import 'package:app/features/pemeriksaan/pemeriksaan_input4_page.dart';
import 'package:app/features/pemeriksaan/pemeriksaan_input5_page.dart';
import 'package:app/features/pemeriksaan/pemeriksaan_page.dart';
import 'package:app/features/pemeriksaan/pemeriksaan_page_view.dart';
import 'package:app/features/settings/download_data.dart';
import 'package:app/features/settings/setting_page.dart';
import 'package:app/features/splash/splashscreen.dart';
import 'package:get/get.dart';
part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.SPLASH;

  static final routes = [
    GetPage(
      name: _Paths.SPLASH,
      page: () => SplashPage(),
      // binding: SplashBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.PASIEN,
      page: () => const PasienPage(),
      binding: PasienBinding(),
    ),
    GetPage(
      name: _Paths.PASIENINPUT,
      page: () => const PasienInputPage(),
      binding: PasienInputBinding(),
    ),
    GetPage(
      name: _Paths.KEHAMILAN,
      page: () => const KehamilanPage(),
      binding: KehamilanBinding(),
    ),
    GetPage(
      name: _Paths.KEHAMILANINPUT,
      page: () => const KehamilanInputPage(),
      binding: KehamilanInputBinding(),
    ),
    GetPage(
      name: _Paths.PEMERIKSAAN,
      page: () => const PemeriksaanPage(),
      binding: PemeriksaanBinding(),
    ),
    GetPage(
      name: _Paths.PEMERIKSAANVIEW,
      page: () => PemeriksaanPageView(),
      binding: PemeriksaanBinding(),
    ),
    GetPage(
      name: _Paths.PEMERIKSAANDETAIL,
      page: () => const PemeriksaanDetailPage(),
      binding: PemeriksaanBinding(),
    ),
    GetPage(
      name: _Paths.PEMERIKSAANINPUT1,
      page: () => const PemeriksaanInput1Page(),
      binding: PemeriksaanInputBinding(),
    ),
    GetPage(
      name: _Paths.PEMERIKSAANINPUT2,
      page: () => const PemeriksaanInput2Page(),
      binding: PemeriksaanInputBinding(),
    ),
    GetPage(
      name: _Paths.PEMERIKSAANINPUT3,
      page: () => const PemeriksaanInput3Page(),
      binding: PemeriksaanInputBinding(),
    ),
    GetPage(
      name: _Paths.PEMERIKSAANINPUT4,
      page: () => const PemeriksaanInput4Page(),
      binding: PemeriksaanInputBinding(),
    ),
    GetPage(
      name: _Paths.PEMERIKSAANINPUT5,
      page: () => const PemeriksaanInput5Page(),
      binding: PemeriksaanInputBinding(),
    ),
    GetPage(
      name: _Paths.MAP,
      page: () => const MapsPage(),
      binding: MapBinding(),
    ),
    GetPage(
      name: _Paths.SETTING,
      page: () => const SettingsPage(),
    ),
    GetPage(
      name: _Paths.INFO,
      page: () => const InfoPage(),
      binding: InfoBinding(),
    ),
    GetPage(
      name: _Paths.DOWNLOADDATA,
      page: () => const DownloadData(),
    ),
  ];
}
