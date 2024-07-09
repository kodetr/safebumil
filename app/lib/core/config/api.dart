class Api {
  static const _host = 'https://pekanpagi.id/api/v1';
  // static const _host = 'http://116.193.191.2/api/v1';
  static const login = '$_host/login';
  static const user = '$_host/user';
  static const pasien = '$_host/pasien';
  static const pasienSync = '$_host/pasien-sync'; //sync
  static const kader = '$_host/kader';
  static const puskesmas = '$_host/puskesmas';
  static const kehamilan = '$_host/kehamilan';
  static const kehamilanPasienId = '$_host/kehamilan/pasien'; // {pasien_id}
  static const kehamilanTerakhir =
      '$_host/kehamilan/pasien'; // {pasien_id}/terakhir
  static const kecamatan = '$_host/master/kecamatan';
  static const desa = '$_host/master/desa';
  static const periksa = '$_host/kehamilan/periksa';

  static const periksaAll = '$_host/periksa';
}
