import 'dart:math';
import 'dart:io';

import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/core/util/auth_manager.dart';
import 'package:app/features/pasien/controllers/pasien_controller.dart';
import 'package:app/features/pasien/models/desa.dart';
import 'package:app/features/pasien/models/pasien.dart';
import 'package:app/features/pasien/models/puskesmas.dart';
import 'package:app/theme/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:location/location.dart';
import 'package:uuid/uuid.dart';

class PasienInputController extends GetxController {
  final AuthenticationManager _authmanager = Get.put(AuthenticationManager());
  final PasienController pasienC = Get.find();

  SQLHelper database = SQLHelper.instance;

  RxBool isLoading = false.obs;

  RxList allPuskesmas = <Puskesmas>[].obs;
  RxList allDesa = <Desa>[].obs;
  final nomorKartuKeluargaControl = TextEditingController();
  final nomorKTPNIKControl = TextEditingController();
  final namaIbuControl = TextEditingController();
  final noHPNoWaControl = TextEditingController();
  final usiapertamaMenikahControl = TextEditingController();
  final alamatControl = TextEditingController();
  final noHPWASuamiControl = TextEditingController();
  final namaSuamiControl = TextEditingController();
  final tanggalLahirControl = TextEditingController();
  final latControl = TextEditingController();
  final longControl = TextEditingController();
  final noBPJSControl = TextEditingController();

  final idPasien = 0.obs;
  final puskesmas = ''.obs;
  final desa = ''.obs;
  final updatePuskesmas = ''.obs;
  final updateDesa = ''.obs;
  final gologanDarah = ''.obs;
  final pernikahanke = ''.obs;
  RxInt idDesa = 0.obs;

  final RxList<String> rhesus = ["+", "-"].obs;
  RxString selectRadioRhesus = '+'.obs;

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  Future<void> loadData() async {
    var nomorKartuKeluarga = await PrefPasien.readNomorKartuKeluarga();
    var nomorKTPNIK = await PrefPasien.readNomorKTPNIK();
    var namaIbu = await PrefPasien.readNamaIbu();
    var noHPNoWa = await PrefPasien.readNoHPNoWa();
    var usiaPertamaMenikah = await PrefPasien.readUsiaPertamaMenikah();
    var pus = await PrefPasien.readPuskesmas();
    var des = await PrefPasien.readDesa();
    var tglLahir = await PrefPasien.readTanggalLahir();
    var alamat = await PrefPasien.readAlamat();
    var namaSuami = await PrefPasien.readNamaSuami();
    var noHPWASuami = await PrefPasien.readNoHPWASuami();
    var golDarah = await PrefPasien.readGolonganDarah();
    var nobj = await PrefPasien.readNoBPJS();
    var rh = await PrefPasien.readRhesus();
    var lat = await PrefPasien.readLat();
    var long = await PrefPasien.readLong();

    nomorKartuKeluargaControl.text = nomorKartuKeluarga;
    nomorKTPNIKControl.text = nomorKTPNIK;
    namaIbuControl.text = Get.arguments != null ? namaIbu : "";
    noHPNoWaControl.text = noHPNoWa;
    usiapertamaMenikahControl.text = usiaPertamaMenikah;
    tanggalLahirControl.text = tglLahir;
    alamatControl.text = alamat;
    namaSuamiControl.text = namaSuami;
    noHPWASuamiControl.text = noHPWASuami;
    desa.value = des;
    puskesmas.value = pus;
    latControl.text = lat.toString();
    longControl.text = long.toString();
    gologanDarah.value = golDarah;
    selectRadioRhesus.value = rh;
    noBPJSControl.text = nobj;

    if (Get.arguments != null) {
      Pasien pasien = Get.arguments;
      idPasien.value = pasien.id!;
      nomorKartuKeluargaControl.text =
          pasien.no_kk == null ? '' : pasien.no_kk.toString();
      nomorKTPNIKControl.text = pasien.nik.toString();
      namaIbuControl.text = pasien.nama.toString();
      noHPNoWaControl.text =
          pasien.no_hp == null ? '' : pasien.no_hp.toString();
      usiapertamaMenikahControl.text = pasien.usia_menikah_pertama.toString();
      alamatControl.text =
          pasien.alamat == null ? '' : pasien.alamat.toString();
      namaSuamiControl.text =
          pasien.nama_suami == null ? '' : pasien.nama_suami.toString();
      noHPWASuamiControl.text =
          pasien.no_hp_suami == null ? '' : pasien.no_hp_suami.toString();
      tanggalLahirControl.text = pasien.tanggal_lahir.toString();

      latControl.text = pasien.lat.toString();
      longControl.text =
          pasien.long.toString(); // belum bisa ubah saat update set location

      idDesa.value = pasien.desa_id!;
      gologanDarah.value = pasien.gol_darah.toString();
      selectRadioRhesus.value = pasien.rhesus.toString();
      noBPJSControl.text = pasien.bpjs == null ? '' : pasien.bpjs.toString();

      pernikahanke.value = pasien.pernikahan_ke;

      getItemUpdateKecapatanDesa(pasien.desa_id!);
    }
    getAllPuskesmas();
  }

  onClickRadioRhesus(value) {
    selectRadioRhesus.value = value;
    PrefPasien.saveRhesus(value);
    update();
  }

  void setSelectedDesa(String value) {
    desa.value = value;
  }

  save(BuildContext context) async {
    if (nomorKTPNIKControl.text.isNotEmpty &&
        namaIbuControl.text.isNotEmpty &&
        tanggalLahirControl.text.isNotEmpty &&
        pernikahanke.value != 'Pilih..' &&
        alamatControl.text.isNotEmpty &&
        namaSuamiControl.text.isNotEmpty) {
      getItemDesa();

      isLoading.value = true;
      Database db = await database.db;

      if (Get.arguments != null) {
        await db.update(
          'tbl_pasien',
          {
            "no_kk": nomorKartuKeluargaControl.text,
            "nik": nomorKTPNIKControl.text,
            "nama": namaIbuControl.text,
            "no_hp": noHPNoWaControl.text,
            "usia_menikah_pertama": usiapertamaMenikahControl.text,
            "pernikahan_ke": pernikahanke.value,
            "desa_id": idDesa.value,
            "lat": latControl.text,
            "long": longControl.text,
            "alamat": alamatControl.text,
            "tanggal_lahir": tanggalLahirControl.text,
            "nama_suami": namaSuamiControl.text,
            "no_hp_suami": noHPWASuamiControl.text,
            "gol_darah": gologanDarah.value.isEmpty
                ? 'Tidak Diketahui'
                : gologanDarah.value,
            "bpjs": noBPJSControl.text,
            "rhesus": selectRadioRhesus.value,
          },
          where: 'id = ?',
          whereArgs: [idPasien.value],
          conflictAlgorithm: ConflictAlgorithm.replace,
        );

        CustomSnackBar.showToast(context, "Berhasil diubah");
      } else {
        bool exists = await isNikExists(db, nomorKTPNIKControl.text);
        if (exists) {
          CustomSnackBar.showToast(context, "Nik sudah terdaftar");
        } else {
          // var uuid = const Uuid();
          // var uniqueId = uuid.v4();
          var uniqueId = generateNumericUniqueId();
          print('id pasien : $uniqueId');

          await db.insert(
            'tbl_pasien',
            {
              "id": uniqueId,
              "no_kk": nomorKartuKeluargaControl.text,
              "nik": nomorKTPNIKControl.text,
              "nama": namaIbuControl.text,
              "no_hp": noHPNoWaControl.text,
              "usia_menikah_pertama": usiapertamaMenikahControl.text,
              "pernikahan_ke": pernikahanke.value,
              "desa_id": idDesa.value,
              "lat": latControl.text,
              "long": longControl.text,
              "alamat": alamatControl.text,
              "tanggal_lahir": tanggalLahirControl.text,
              "nama_suami": namaSuamiControl.text,
              "no_hp_suami": noHPWASuamiControl.text,
              "gol_darah": gologanDarah.value,
              "bpjs": noBPJSControl.text,
              "rhesus": gologanDarah.value != 'Tidak Diketahui'
                  ? selectRadioRhesus.value
                  : null,
            },
            conflictAlgorithm: ConflictAlgorithm.replace,
          );

          CustomSnackBar.showToast(context, "Berhasil disimpan");
          clear();
        }
      }

      isLoading.value = false;

      loadData();
      await pasienC.searchItems('');

      Get.back();
    } else {
      CustomSnackBar.showToast(context, "Inputan belum lengkap");
    }
  }

  Future<bool> isNikExists(Database db, String nik) async {
    final result = await db.query(
      'tbl_pasien',
      where: 'nik = ?',
      whereArgs: [nik],
    );

    return result.isNotEmpty;
  }

  Future<void> getAllPuskesmas() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_puskesmas",
        columns: [
          "id",
          "user_id",
          "nama",
          "alamat",
          "no_hp",
          "no_hp_admin",
        ],
        where: 'id=?',
        whereArgs: [_authmanager.getPuskesmasId()]);

    if (data.isNotEmpty) {
      allPuskesmas(Puskesmas.toJsonList(data));
      allPuskesmas.refresh();
      await getAllDesa();
    } else {
      allPuskesmas.clear();
      allPuskesmas.refresh();
    }
  }

  String generateNumericUniqueId() {
    var random = Random();
    var timestamp =
        DateTime.now().millisecondsSinceEpoch; // Timestamp dalam milidetik
    var randomNumber = random.nextInt(100000); // Angka acak lima digit
    return '$timestamp$randomNumber';
  }

  Future<void> getAllDesa() async {
    Database db = await database.db;
    if (puskesmas.value.isNotEmpty) {
      List<Map<String, dynamic>> data = await db.query("tbl_desa",
          columns: [
            "id",
            "desa",
            "lat",
            "long",
          ],
          where: 'id=?',
          whereArgs: [_authmanager.getDesaId()]);

      if (data.isNotEmpty) {
        allDesa(Desa.toJsonList(data));
        allDesa.refresh();
      } else {
        allDesa.clear();
        allDesa.refresh();
      }
    }
  }

  // Future<void> getAllPuskesmas() async {
  //   Database db = await database.db;
  //   List<Map<String, dynamic>> data = await db.query(
  //     "tbl_puskesmas",
  //     columns: [
  //       "id",
  //       "user_id",
  //       "nama",
  //       "alamat",
  //       "no_hp",
  //       "no_hp_admin",
  //     ],
  //   );

  //   if (data.isNotEmpty) {
  //     allPuskesmas(Puskesmas.toJsonList(data));
  //     allPuskesmas.refresh();
  //     await getAllDesa();
  //   } else {
  //     allPuskesmas.clear();
  //     allPuskesmas.refresh();
  //   }
  // }

  // Future<void> getAllDesa() async {
  //   Database db = await database.db;
  //   if (puskesmas.value.isNotEmpty) {
  //     List<Map<String, dynamic>> data = await db.query("tbl_desa",
  //         columns: [
  //           "id",
  //           "desa",
  //           "lat",
  //           "long",
  //         ],
  //         where: 'puskesmas_id=?',
  //         whereArgs: [await PrefPasien.readIdPuskesmas()]);

  //     if (data.isNotEmpty) {
  //       allDesa(Desa.toJsonList(data));
  //       allDesa.refresh();
  //     } else {
  //       allDesa.clear();
  //       allDesa.refresh();
  //     }
  //   }
  // }

  Future<void> getItemDesa() async {
    Database db = await database.db;

    List<Map<String, dynamic>> data = await db.query("tbl_desa",
        columns: [
          "id",
          "desa",
          "lat",
          "long",
        ],
        where: 'desa=?',
        whereArgs: [desa.value]);

    for (var el in data) {
      latControl.text = el['lat'];
      longControl.text = el['long'];

      idDesa.value = el['id'];
    }
    PrefPasien.saveLat(double.parse(latControl.text));
    PrefPasien.saveLong(double.parse(longControl.text));
  }

  Future<void> getItemUpdateKecapatanDesa(int idDesa) async {
    Database db = await database.db;
    int? puskesmasId = 0;
    List<Map<String, dynamic>> data = await db.query("tbl_desa",
        columns: [
          "id",
          "desa",
          "puskesmas_id",
        ],
        where: 'id=?',
        whereArgs: [idDesa]);

    for (var el in data) {
      desa.value = el['desa'];
      puskesmasId = el['puskesmas_id'];
    }

    List<Map<String, dynamic>> kecData = await db.query("tbl_puskesmas",
        columns: [
          "id",
          "nama",
        ],
        where: 'id=?',
        whereArgs: [puskesmasId]);

    for (var el in kecData) {
      puskesmas.value = el['nama'];
    }

    // desa.value = updateDesa.value;
    // puskesmas.value = updateKecamatan.value;
  }

  Future<void> currentLocation(BuildContext context) async {
    bool serviceEnabled;
    PermissionStatus permissionGranted;

    Location location = Location();

    serviceEnabled = await location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await location.requestService();
      if (!serviceEnabled) {
        return;
      }
    }

    permissionGranted = await location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await location.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }
    // return await location.getLocation();

    LocationData currentLocation = await location.getLocation();
    // print(currentLocation.latitude!);
    // print(currentLocation.longitude!);
    // latControl.text = currentLocation.latitude!.toString();
    // longControl.text = currentLocation.longitude!.toString();
    PrefPasien.saveLat(currentLocation.latitude!);
    PrefPasien.saveLong(currentLocation.longitude!);
    latControl.text = currentLocation.latitude.toString();
    longControl.text = currentLocation.longitude.toString();
    CustomSnackBar.showToast(context, "Lokasi berhasil ditemukan");
  }

  String getTanggalLahirFromNIK(String nik) {
    int tahun = 0;
    int xtahun = 0;
    if (nik.length > 15) {
      xtahun = int.parse(nik.substring(10, 12));

      // Asumsikan bahwa 2 digit tahun antara 50 dan 99 mewakili tahun 1900 hingga 1999,
      // sedangkan 2 digit tahun antara 0 dan 49 mewakili tahun 2000 hingga 2049.

      if (xtahun >= 50) {
        tahun = 1900 + xtahun;
      } else {
        tahun = 2000 + xtahun;
      }

      String bulan = nik.substring(8, 10);
      int tanggal = int.parse(nik.substring(6, 8)) - 40;
      return '$tahun-$bulan-$tanggal';
    }
    return '';
  }

  clear() {
    PrefPasien.clearAll();
    nomorKartuKeluargaControl.text = '';
    tanggalLahirControl.text = '';
    nomorKTPNIKControl.text = '';
    namaIbuControl.text = '';
    noBPJSControl.text = '';
    noHPNoWaControl.text = '';
    usiapertamaMenikahControl.text = '';
    pernikahanke.value = '1';
    latControl.text = '';
    longControl.text = '';
    desa.value = '';
    puskesmas.value = '';
    alamatControl.text = '';
    namaSuamiControl.text = '';
    noHPWASuamiControl.text = '';
    gologanDarah.value = 'Tidak Diketahui';
    selectRadioRhesus.value = '+';
  }
}
