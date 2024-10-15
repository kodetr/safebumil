import 'package:shared_preferences/shared_preferences.dart';

class PrefPemeriksaan {
  static saveTAG(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pidtag', input);
  }

  static readTAG() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pidtag') ?? 1;
  }

  static saveIDPemantauan(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pidPemantauan', input);
  }

  static readIDPemantauan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pidPemantauan') ?? 0;
  }

  static saveIDKader(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pidKader', input);
  }

  static readIDKader() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pidKader') ?? 0;
  }

  static saveIDPasien(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pidPasien', input);
  }

  static readIDPasien() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pidPasien') ?? 0;
  }

  static saveNomorRekamMedis(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pnomorRekamMedis', input);
  }

  static readNomorRekamMedis() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pnomorRekamMedis') ?? '';
  }

  static saveNamaIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pnamaIbu', input);
  }

  static readNamaIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pnamaIbu') ?? '';
  }

  static saveHPHT(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('phPHT', input);
  }

  static readHPHT() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('phPHT') ?? '';
  }

  static saveHPL(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('phPL', input);
  }

  static readHPL() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('phPL') ?? '';
  }

  static saveUsiaKehamilan(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pusiaKehamilan', input);
  }

  static readUsiaKehamilan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pusiaKehamilan') ?? 0;
  }

  static saveTrimester(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('ptrimester', input);
  }

  static readTrimester() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('ptrimester') ?? '';
  }

  static saveKunjungan(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkunjungan', input);
  }

  static readKunjungan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkunjungan') ?? '';
  }

  static saveTanggalANC(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('ptanggalANC', input);
  }

  static readTanggalANC() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('ptanggalANC') ?? '';
  }

  static saveTanggalANCSelanjutnya(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('ptanggalANCSelanjutnya', input);
  }

  static readTanggalANCSelanjutnya() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('ptanggalANCSelanjutnya') ?? '';
  }

  static saveDiperiksaOleh(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdiperiksaOleh', input);
  }

  static readDiperiksaOleh() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdiperiksaOleh') ?? '';
  }

  static saveNamaPemeriksa1(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pnamaPemeriksa1', input);
  }

  static readNamaPemeriksa1() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pnamaPemeriksa1') ?? '';
  }

  static saveNamaPemeriksa2(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pnamaPemeriksa2', input);
  }

  static readNamaPemeriksa2() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pnamaPemeriksa2') ?? '';
  }

  static saveBBSekarang(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pbBSekarang', input);
  }

  static readBBSekarang() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pbBSekarang') ?? '0';
  }

  static saveStatusGizi(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('pstatusGizi', input);
  }

  static readStatusGizi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('pstatusGizi') ?? 0;
  }

  static saveDataPemeriksaanFisik(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdataPemeriksaanFisik', input);
  }

  static readDataPemeriksaanFisik() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdataPemeriksaanFisik') ?? 'Normal';
  }

  static saveKesimpulanDataPemeriksaanFisik(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pKesimpulandataPemeriksaanFisik', input);
  }

  static readKesimpulanDataPemeriksaanFisik() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pKesimpulandataPemeriksaanFisik') ?? '';
  }

  static saveNadi(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pnadi', input);
  }

  static readNadi() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pnadi') ?? 0;
  }

  static saveRespiratoryRate(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('prespiratoryRate', input);
  }

  static readRespiratoryRate() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('prespiratoryRate') ?? 0;
  }

  static saveSuhuBadan(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('psuhuBadan', input);
  }

  static readSuhuBadan() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('psuhuBadan') ?? 0;
  }

  static saveTekananDarahSis(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('ptekananDarahSis', input);
  }

  static readTekananDarahSis() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('ptekananDarahSis') ?? 0;
  }

  static saveTekananDarahDias(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('ptekananDarahDias', input);
  }

  static readTekananDarahDias() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('ptekananDarahDias') ?? 0;
  }

  static saveMap(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('pmap', input);
  }

  static readMap() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('pmap') ?? 0;
  }

  static saveTinggiFundusUteri(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('ptinggiFundusUteri', input);
  }

  static readTinggiFundusUteri() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('ptinggiFundusUteri') ?? 0;
  }

  static saveTaksiranBeratJanin(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pTaksiranBeratJanin', input);
  }

  static readTaksiranBeratJanin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pTaksiranBeratJanin') ?? 0;
  }

  static saveJumlahJanin(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pjumlahJanin', input);
  }

  static readJumlahJanin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pjumlahJanin') ?? 'Belum diketahui';
  }

  static saveKepalaMasukPAP(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkepalaMasukPAP', input);
  }

  static readKepalaMasukPAP() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkepalaMasukPAP') ?? 'Belum diketahui';
  }

  static saveLetakJanin(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pletakJanin', input);
  }

  static readLetakJanin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pletakJanin') ?? 'Belum diketahui';
  }

  static saveDetakJantungJanin(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdetakJantungJanin', input);
  }

  static readDetakJantungJanin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdetakJantungJanin') ?? 'Belum diketahui';
  }

  static saveKomplikasiKehamilanSaatIni(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkomplikasiKehamilanSaatIni', input);
  }

  static readKomplikasiKehamilanSaatIni() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkomplikasiKehamilanSaatIni') ?? '';
  }

  static saveDilakukanPemeriksaanHB(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pdilakukanPemeriksaanHB', input);
  }

  static readDilakukanPemeriksaanHB() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pdilakukanPemeriksaanHB') ?? 0;
  }

  static saveDilakukanPemeriksaanProteinUrin(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanProteinUrin', input);
  }

  static readDilakukanPemeriksaanProteinUrin() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanProteinUrin') ??
        'Tidak diperiksa';
  }

  static saveDilakukanPemeriksaanReduksiGulaDarah(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pdilakukanPemeriksaanReduksiGulaDarah', input);
  }

  static readDilakukanPemeriksaanReduksiGulaDarah() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pdilakukanPemeriksaanReduksiGulaDarah') ?? 0;
  }

  static saveDilakukanPemeriksaanHIV(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanHIV', input);
  }

  static readDilakukanPemeriksaanHIV() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanHIV') ?? 'Tidak diperiksa';
  }

  static saveDilakukanPemeriksaanSifilis(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanSifilis', input);
  }

  static readDilakukanPemeriksaanSifilis() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanSifilis') ?? 'Tidak diperiksa';
  }

  static saveDilakukanPeeriksaanHBsAg(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPeeriksaanHBsAg', input);
  }

  static readDilakukanPeeriksaanHBsAg() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPeeriksaanHBsAg') ?? 'Tidak diperiksa';
  }

  static saveDilakukanPemeriksaanMalaria(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanMalaria', input);
  }

  static readDilakukanPemeriksaanMalaria() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanMalaria') ?? 'Tidak diperiksa';
  }

  static saveDilakukanPemeriksaanTBC(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdilakukanPemeriksaanTBC', input);
  }

  static readDilakukanPemeriksaanTBC() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdilakukanPemeriksaanTBC') ?? 'Tidak diperiksa';
  }

  static saveUSG(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('puSG', input);
  }

  static readUSG() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('puSG') ?? 'Tidak diperiksa';
  }

  static saveDiagnosa(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pdiagnosa', input);
  }

  static readDiagnosa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pdiagnosa') ?? '';
  }

  static saveKunjunganUlang(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkunjunganUlang', input);
  }

  static readKunjunganUlang() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkunjunganUlang') ?? '';
  }

  static saveKeluhanIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('pkeluhanIbu', input);
  }

  static readKeluhanIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('pkeluhanIbu') ?? '';
  }

  static saveIDPeriksa(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pidPeriksa', input);
  }

  static readIDPeriksa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pidPeriksa') ?? 0;
  }

  static clearAll() async {
    saveIDPemantauan(0);
    saveIDPasien(0);
    saveIDKader(0);
    saveNamaIbu('');
    saveHPHT('');
    saveHPL('');
    saveUsiaKehamilan(0);
    saveTrimester('');
    saveKunjungan('');
    saveTanggalANC('');
    saveTanggalANCSelanjutnya('');
    saveDiperiksaOleh('');
    saveNamaPemeriksa1('');
    saveNamaPemeriksa2('');
    saveBBSekarang('0');
    saveStatusGizi(0);
    saveDataPemeriksaanFisik('Normal');
    saveNadi(0);
    saveRespiratoryRate(0);
    saveSuhuBadan(0);
    saveTekananDarahSis(0);
    saveTekananDarahDias(0);
    saveMap(0);
    saveTinggiFundusUteri(0);
    saveJumlahJanin('Belum diketahui');
    saveKepalaMasukPAP('Belum diketahui');
    saveLetakJanin('Belum diketahui');
    saveDetakJantungJanin('Belum diketahui');
    saveKomplikasiKehamilanSaatIni('');
    saveDilakukanPemeriksaanHB(0);
    saveDilakukanPemeriksaanProteinUrin('Tidak diperiksa');
    saveDilakukanPemeriksaanReduksiGulaDarah(0);
    saveDilakukanPemeriksaanHIV('Tidak diperiksa');
    saveDilakukanPemeriksaanSifilis('Tidak diperiksa');
    saveDilakukanPeeriksaanHBsAg('Tidak diperiksa');
    saveDilakukanPemeriksaanMalaria('Tidak diperiksa');
    saveDilakukanPemeriksaanTBC('Tidak diperiksa');
    saveUSG('Tidak diperiksa');
    saveDiagnosa('');
    saveKunjunganUlang('');
    saveKeluhanIbu('');
  }
}
