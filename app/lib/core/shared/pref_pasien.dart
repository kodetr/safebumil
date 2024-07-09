import 'package:app/core/shared/randomid.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PrefPasien {
  static saveNomorKartuKeluarga(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('nomorKartuKeluarga', input);
  }

  static readNomorKartuKeluarga() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('nomorKartuKeluarga') ?? '';
  }

  static saveNomorKTPNIK(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('nomorKTPNIK', input);
  }

  static readNomorKTPNIK() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('nomorKTPNIK') ?? '';
  }

  static saveNamaIbu(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('namaIbu', input);
  }

  static readNamaIbu() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('namaIbu') ?? '';
  }

  static saveNoHPNoWa(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('noHPNoWa', input);
  }

  static readNoHPNoWa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('noHPNoWa') ?? '';
  }

  static saveUsiaPertamaMenikah(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('usiapertamaMenikah', input);
  }

  static readUsiaPertamaMenikah() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('usiapertamaMenikah') ?? '';
  }

  static savePuskesmas(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('puskesmas', input);
  }

  static readPuskesmas() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('puskesmas') ?? '';
  }

  static saveIdPuskesmas(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('Idpuskesmas', input);
  }

  static readIdPuskesmas() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('Idpuskesmas') ?? 0;
  }

  static saveDesa(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('desa', input);
  }

  static readDesa() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('desa') ?? '';
  }

  static saveAlamat(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('alamat', input);
  }

  static readAlamat() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('alamat') ?? '';
  }

  static saveNamaSuami(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('namaSuami', input);
  }

  static readNamaSuami() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('namaSuami') ?? '';
  }

  static saveNoHPWASuami(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('noHPWASuami', input);
  }

  static readNoHPWASuami() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('noHPWASuami') ?? '';
  }

  static saveGolonganDarah(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('golonganDarah', input);
  }

  static readGolonganDarah() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('golonganDarah') ?? 'Tidak Diketahui';
  }

  static savePernikahanKe(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('pernikahanKe', input);
  }

  static readPernikahanKe() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('pernikahanKe') ?? 1;
  }

  static saveNoBPJS(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('nobpjs', input);
  }

  static readNoBPJS() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('nobpjs') ?? '';
  }

  static saveRhesus(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('rhesus', input);
  }

  static readRhesus() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('rhesus') ?? '+';
  }

  static saveTanggalLahir(String input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setString('tanggalLahir', input);
  }

  static readTanggalLahir() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getString('tanggalLahir') ?? '';
  }

  static saveLat(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('lat', input);
  }

  static readLat() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('lat') ?? '';
  }

  static saveLong(double input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setDouble('long', input);
  }

  static readLong() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getDouble('long') ?? '';
  }

  static clearAll() async {
    saveNomorKartuKeluarga('');
    saveNomorKTPNIK('');
    saveTanggalLahir('');
    saveNamaIbu('');
    saveNoHPNoWa('');
    savePuskesmas('');
    saveIdPuskesmas(0);
    saveDesa('');
    saveAlamat('');
    saveLat(0);
    saveLong(0);
    saveNamaSuami('');
    saveNoHPWASuami('');
    saveGolonganDarah('Tidak Diketahui');
    saveRhesus('+');
    saveNoBPJS('');
  }

  static saveIDPasien(int input) async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    pref.setInt('idPasien', input);
  }

  static readIDPasien() async {
    final SharedPreferences pref = await SharedPreferences.getInstance();
    return pref.getInt('idPasien') ?? 0;
  }
}
