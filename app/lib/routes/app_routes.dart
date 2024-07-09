part of 'app_pages.dart';

abstract class Routes {
  Routes._();
  static const SPLASH = _Paths.SPLASH;
  static const HOME = _Paths.HOME;
  static const PASIEN = _Paths.PASIEN;
  static const PASIENINPUT = _Paths.PASIENINPUT;
  static const KEHAMILAN = _Paths.KEHAMILAN;
  static const KEHAMILANINPUT = _Paths.KEHAMILANINPUT;
  static const PEMERIKSAAN = _Paths.PEMERIKSAAN;
  static const PEMERIKSAANVIEW = _Paths.PEMERIKSAANVIEW;
  static const PEMERIKSAANDETAIL = _Paths.PEMERIKSAANDETAIL;
  static const PEMERIKSAANINPUT1 = _Paths.PEMERIKSAANINPUT1;
  static const PEMERIKSAANINPUT2 = _Paths.PEMERIKSAANINPUT2;
  static const PEMERIKSAANINPUT3 = _Paths.PEMERIKSAANINPUT3;
  static const PEMERIKSAANINPUT4 = _Paths.PEMERIKSAANINPUT4;
  static const PEMERIKSAANINPUT5 = _Paths.PEMERIKSAANINPUT5;
  static const MAP = _Paths.MAP;
  static const SETTING = _Paths.SETTING;
  static const INFO = _Paths.INFO;
  static const DOWNLOADDATA = _Paths.DOWNLOADDATA;
}

abstract class _Paths {
  _Paths._();
  static const SPLASH = '/splash';
  static const HOME = '/home';
  static const PASIEN = '/pasien';
  static const PASIENINPUT = '/pasien-input';
  static const KEHAMILAN = '/kehamilan';
  static const KEHAMILANINPUT = '/kehamilan-input';
  static const PEMERIKSAAN = '/pemeriksaan';
  static const PEMERIKSAANVIEW = '/pemeriksaan-view';
  static const PEMERIKSAANDETAIL = '/pemeriksaan-detail';
  static const PEMERIKSAANINPUT1 = '/pemeriksaan-input-1';
  static const PEMERIKSAANINPUT2 = '/pemeriksaan-input-2';
  static const PEMERIKSAANINPUT3 = '/pemeriksaan-input-3';
  static const PEMERIKSAANINPUT4 = '/pemeriksaan-input-4';
  static const PEMERIKSAANINPUT5 = '/pemeriksaan-input-5';
  static const MAP = '/map';
  static const SETTING = '/setting';
  static const DOWNLOADDATA = '/download-data';
  static const INFO = '/info';
}
