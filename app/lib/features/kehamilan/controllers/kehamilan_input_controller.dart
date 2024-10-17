import 'dart:convert';

import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/shared/pref_kehamilan.dart';
import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/features/kehamilan/controllers/kehamilan_controller.dart';
import 'package:app/features/kehamilan/models/kehamilan.dart';
import 'package:app/theme/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';

class KehamilanInputController extends GetxController {
  final KehamilanController kehamilanC = Get.find();
  SQLHelper database = SQLHelper.instance;

  RxBool isLoading = false.obs;
  final hariPertamaHaidTerakhirController = TextEditingController();
  final hariPerkiraanLahirController = TextEditingController();
  // final riwayatPenyakitController = TextEditingController();
  // final riwayatPenyakitKeluargaController = TextEditingController();
  // final riwayatPrilakuBeresikoController = TextEditingController();
  final bbSebelumHamilController = TextEditingController();
  final tBController = TextEditingController();
  final iMTController = TextEditingController();
  final kehamilanController = TextEditingController();
  final keguguranController = TextEditingController();
  final persalinanController = TextEditingController();
  final anakHidupController = TextEditingController();
  final jarakKehamilanTahunController = TextEditingController();
  final jarakKehamilanBulanController = TextEditingController();
  final riwayatKomplikasiPersalinanLainnyaController = TextEditingController();
  final riwayatPenyakitLainnyaController = TextEditingController();
  final riwayatPenyakitKeluargaLainnyaController = TextEditingController();
  final riwayatPerilakuBeresikoLainnyaController = TextEditingController();

  RxString riwayatKomplikasiPersalinanlainnya = ''.obs;
  RxString riwayatPenyakitlainnya = ''.obs;
  RxString riwayatPenyakitKeluargalainnya = ''.obs;
  RxString riwayatPerilakuBeresikolainnya = ''.obs;

  RxString riwayatPersalinan = ''.obs;
  RxList selectedRiwayatKomplikasi = [].obs;
  RxList selectedRiwayatPenyakit = [].obs;
  RxList selectedRiwayatPenyakitKeluarga = [].obs;
  RxList selectedRiwayatPerilakuBeresiko = [].obs;
  RxInt usia_ibu = 0.obs;
  final idKehamilan = 0.obs;

  RxList riwayatKomplikasi = [
    'Ante Parfum Bleeding (APB)',
    'Pendarahan Pasca Persalinan (HPP)',
    'Ketuban Pecah Dini',
    'Hipertensi dalam Kehamilan (HDK)',
    'Preeklampsia',
    'Eklampsia',
    'Infeksi',
    'Mola hidatidosa',
    'Kehamilan Ektopik Terganggu',
    'Lainnya',
  ].obs;

  RxList riwayatPerilaku = [
    'Tidak ada',
    'Hipertensi',
    'Jantung',
    'Tyroid',
    'Alergi',
    'Autoimun',
    'Diabetes',
    'Asma',
    'TB',
    'Jiwa',
    'Sifilis',
    'Hepatitis B',
    'HIV',
    'IMS',
    'Lainnya',
  ].obs;

  RxList riwayatPerilakuBeresiko = [
    'Tidak ada',
    'Merokok',
    'Alkohol',
    'Pola Makan Berisiko',
    'Penyelahgunaan Narkoba',
    'Aktivitas Fisik Kurang',
    'Perokok Pasif',
    'Lainnya',
  ].obs;

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  Future<void> loadData() async {
    var hariPHaidTerakhir = await PrefKehamilan.readHariPertamaHaidTerakhir();
    var hariPerkiraanLahir = await PrefKehamilan.readHariPerkiraanLahir();
    // var rKomplikasiKehamilandanPersalinanSebelumnya = await PrefKehamilan
    //     .readRiwayatKomplikasiKehamilandanPersalinanSebelumnya();
    // var rPenyakit = await PrefKehamilan.readRiwayatPenyakit();
    // var rPenyakitKeluarga = await PrefKehamilan.readRiwayatPenyakitKeluarga();
    // var rPrilakuBeresiko = await PrefKehamilan.readRiwayatPerilakuBerisiko();
    var bbSebelumHamil = await PrefKehamilan.readBBSebelumHamil();
    var tB = await PrefKehamilan.readTB();
    var iMT = await PrefKehamilan.readIMT();
    var rp = await PrefKehamilan.readRiwayatPersalinan();
    var kehamilan = await PrefKehamilan.readKehamilan();
    var keguguran = await PrefKehamilan.readKeguguran();
    var persalinan = await PrefKehamilan.readPersalinan();
    var anakHidup = await PrefKehamilan.readAnakHidup();
    var jkTahun = await PrefKehamilan.readJarakKehamilaanTahun();
    var jkBulan = await PrefKehamilan.readJarakKehamilaanBulan();

    hariPertamaHaidTerakhirController.text = hariPHaidTerakhir;
    hariPerkiraanLahirController.text = hariPerkiraanLahir;

    // riwayatKomplikasiKehamilandanPersalinanSebelumnya.value =
    //     rKomplikasiKehamilandanPersalinanSebelumnya;
    // if (riwayatPenyakit.value == 'Lainnya') {
    //   riwayatPenyakitController.text = rPenyakit;
    // } else {
    //   riwayatPenyakit.value = rPenyakit;
    // }
    // if (riwayatPenyakit.value == 'Lainnya') {
    //   riwayatPenyakitKeluargaController.text = rPenyakitKeluarga;
    // } else {
    //   riwayatPenyakitKeluarga.value = rPenyakitKeluarga;
    // }
    // if (riwayatPrilakuBeresiko.value == 'Lainnya') {
    //   riwayatPrilakuBeresikoController.text = rPrilakuBeresiko;
    // } else {
    //   riwayatPrilakuBeresiko.value = rPrilakuBeresiko;
    // }

    bbSebelumHamilController.text = bbSebelumHamil.toString();
    jarakKehamilanTahunController.text = jkTahun.toString();
    jarakKehamilanBulanController.text = jkBulan.toString();
    tBController.text = tB.toString();
    iMTController.text = iMT.toString();
    riwayatPersalinan.value = rp.toString();
    // kehamilanController.text = kehamilan.toString();
    keguguranController.text = keguguran.toString();
    persalinanController.text = persalinan.toString();
    anakHidupController.text = anakHidup.toString();

    // otomatis isi kehamilan tanpa perlu isi
    List data = await kehamilanMax(await PrefPasien.readIDPasien());
    for (var element in data) {
      if (element['max_kehamilan'] != null) {
        kehamilanController.text = (element['max_kehamilan'] + 1).toString();
        PrefKehamilan.saveKehamilan(int.parse(kehamilanController.text));
      } else {
        kehamilanController.text = '1';
        PrefKehamilan.saveKehamilan(1);
      }
    }

    if (Get.arguments != null) {
      Kehamilan k = Get.arguments;
      idKehamilan.value = k.id!;
      hariPertamaHaidTerakhirController.text = k.hpht!;
      hariPerkiraanLahirController.text = k.hpl!;
      bbSebelumHamilController.text = k.bb_sebelum_hamil.toString();
      tBController.text = k.tb.toString();
      iMTController.text = k.imt.toString();
      riwayatPersalinan.value = k.riwayat_persalinan != null
          ? k.riwayat_persalinan.toString()
          : 'Tidak ada';
      kehamilanController.text = k.kehamilan.toString();
      keguguranController.text = k.keguguran.toString();
      persalinanController.text = k.persalinan.toString();
      anakHidupController.text = k.anak_hidup.toString();
      selectedRiwayatKomplikasi.value = k.riwayat_komplikasi_persalinan;
      riwayatKomplikasiPersalinanLainnyaController.text =
          k.riwayat_komplikasi_persalinan_lainnya != null
              ? k.riwayat_komplikasi_persalinan_lainnya.toString()
              : '';
      selectedRiwayatPenyakit.value = k.riwayat_penyakit;
      riwayatPenyakitLainnyaController.text =
          k.riwayat_penyakit_lainnya.toString();
      selectedRiwayatPenyakitKeluarga.value = k.riwayat_penyakit_keluarga;
      riwayatPenyakitKeluargaLainnyaController.text =
          k.riwayat_penyakit_keluarga_lainnya.toString();
      selectedRiwayatPerilakuBeresiko.value = k.riwayat_perilaku_resiko;
      riwayatPerilakuBeresikoLainnyaController.text =
          k.riwayat_perilaku_resiko_lainnya.toString();
    }
  }

  save(BuildContext context) async {
    if (selectedRiwayatKomplikasi.isNotEmpty &&
        selectedRiwayatPenyakit.isNotEmpty &&
        selectedRiwayatPenyakitKeluarga.isNotEmpty &&
        selectedRiwayatPerilakuBeresiko.isNotEmpty &&
        hariPertamaHaidTerakhirController.text.isNotEmpty &&
        hariPerkiraanLahirController.text.isNotEmpty &&
        bbSebelumHamilController.text.isNotEmpty &&
        tBController.text.isNotEmpty &&
        // (iMTController.text.isNotEmpty &&
        //     double.parse(iMTController.text) >= 18.5) && // ini belum
        kehamilanController.text.isNotEmpty &&
        keguguranController.text.isNotEmpty &&
        persalinanController.text.isNotEmpty &&
        anakHidupController.text.isNotEmpty &&
        riwayatPersalinan.value.isNotEmpty &&
        jarakKehamilanTahunController.text.isNotEmpty &&
        jarakKehamilanBulanController.text.isNotEmpty) {
      isLoading.value = true;
      Database db = await database.db;

      if (Get.arguments != null) {
        await db.update(
          'tbl_kehamilan',
          {
            "hpht": hariPertamaHaidTerakhirController.text,
            "hpl": hariPerkiraanLahirController.text,
            "usia_ibu": usia_ibu.value,
            "riwayat_komplikasi_persalinan":
                jsonEncode(selectedRiwayatKomplikasi),
            "riwayat_komplikasi_persalinan_lainnya":
                riwayatKomplikasiPersalinanLainnyaController.text,
            "riwayat_penyakit": jsonEncode(selectedRiwayatPenyakit),
            "riwayat_penyakit_lainnya": riwayatPenyakitLainnyaController.text,
            "riwayat_penyakit_keluarga":
                jsonEncode(selectedRiwayatPenyakitKeluarga),
            "riwayat_penyakit_keluarga_lainnya":
                riwayatPenyakitKeluargaLainnyaController.text,
            "riwayat_perilaku_resiko":
                jsonEncode(selectedRiwayatPerilakuBeresiko),
            "riwayat_perilaku_resiko_lainnya":
                riwayatPerilakuBeresikoLainnyaController.text,
            "bb_sebelum_hamil": bbSebelumHamilController.text,
            "tb": tBController.text,
            "imt": iMTController.text,
            "persalinan": persalinanController.text,
            "kehamilan": kehamilanController.text,
            "keguguran": keguguranController.text,
            "anak_hidup": anakHidupController.text,
            "jarak_kehamilan": jarakKehamilanTahunController.text,
            "jarak_kehamilan_bulan": jarakKehamilanBulanController.text,
            "riwayat_persalinan": riwayatPersalinan.value,
            "lahir": 0,
            "abortus": 0,
          },
          where: 'id = ?',
          whereArgs: [idKehamilan.value],
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        CustomSnackBar.showToast(context, "Berhasil diubah");
        isLoading.value = false;
      } else {
        await db.insert(
          'tbl_kehamilan',
          {
            "hpht": hariPertamaHaidTerakhirController.text,
            "hpl": hariPerkiraanLahirController.text,
            "usia_ibu": usia_ibu.value,
            "riwayat_persalinan": riwayatPersalinan.value,
            "riwayat_komplikasi_persalinan":
                jsonEncode(selectedRiwayatKomplikasi),
            "riwayat_komplikasi_persalinan_lainnya":
                riwayatKomplikasiPersalinanLainnyaController.text,
            "riwayat_penyakit": jsonEncode(selectedRiwayatPenyakit),
            "riwayat_penyakit_lainnya": riwayatPenyakitLainnyaController.text,
            "riwayat_penyakit_keluarga":
                jsonEncode(selectedRiwayatPenyakitKeluarga),
            "riwayat_penyakit_keluarga_lainnya":
                riwayatPenyakitKeluargaLainnyaController.text,
            "riwayat_perilaku_resiko":
                jsonEncode(selectedRiwayatPerilakuBeresiko),
            "riwayat_perilaku_resiko_lainnya":
                riwayatPerilakuBeresikoLainnyaController.text,
            "bb_sebelum_hamil": bbSebelumHamilController.text,
            "tb": tBController.text,
            "imt": iMTController.text,
            "persalinan": persalinanController.text,
            "kehamilan": kehamilanController.text,
            "keguguran": keguguranController.text,
            "anak_hidup": anakHidupController.text,
            "jarak_kehamilan": jarakKehamilanTahunController.text,
            "jarak_kehamilan_bulan": jarakKehamilanBulanController.text,
            // "pernah_operasi_sesar": riwayatPersalinan.value,
            "lahir": 0,
            "abortus": 0,
            "pasien_id": await PrefPasien.readIDPasien(),
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        isLoading.value = false;

        CustomSnackBar.showToast(context, "Berhasil disimpan");
      }
      clear();

      await kehamilanC.getAll();
      Get.back();
    }
  }

  Future<void> getItemUsiaIbu() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_pasien",
        columns: [
          "nik",
        ],
        where: 'id=?',
        whereArgs: [await PrefPasien.readIDPasien()]);

    for (var el in data) {
      if (el['nik'].toString().length == 16) {
        DateTime tanggalLahir =
            DateFormat('yy-MM-dd').parse(getTanggalLahirFromNIK(el['nik']));
        int usia = hitungUsia(tanggalLahir);
        usia_ibu.value = usia;
      }
    }
  }

  clear() {
    PrefKehamilan.clearAll();
    hariPertamaHaidTerakhirController.text = '';
    hariPerkiraanLahirController.text = '';
    selectedRiwayatKomplikasi.clear();
    riwayatKomplikasiPersalinanLainnyaController.text = '';
    selectedRiwayatPenyakit.clear();
    riwayatPenyakitLainnyaController.text = '';
    selectedRiwayatPenyakitKeluarga.clear();
    riwayatPenyakitKeluargaLainnyaController.text = '';
    selectedRiwayatPerilakuBeresiko.clear();
    riwayatPerilakuBeresikoLainnyaController.text = '';
    bbSebelumHamilController.text = '0';
    tBController.text = '0';
    iMTController.text = '0';
    kehamilanController.text = '0';
    persalinanController.text = '0';
    keguguranController.text = '0';
    anakHidupController.text = '0';
    riwayatPersalinan.value = 'Normal';
    jarakKehamilanTahunController.text = '0';
    jarakKehamilanBulanController.text = '0';
  }

  String getTanggalLahirFromNIK(String nik) {
    int tahun = 0;
    int xtahun = int.parse(nik.substring(10, 12));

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

  int hitungUsia(DateTime tanggalLahir) {
    DateTime sekarang = DateTime.now();
    int usia = sekarang.year - tanggalLahir.year;
    if (sekarang.month < tanggalLahir.month ||
        (sekarang.month == tanggalLahir.month &&
            sekarang.day < tanggalLahir.day)) {
      usia--;
    }
    return usia;
  }

//   Future<bool> kehamilanExists(int id_kehamilan) async {
//     Database db = await database.db;
//     var result = await db.rawQuery(
//       'SELECT EXISTS(SELECT 1 FROM tbl_kehamilan WHERE id="$id_kehamilan")',
//     );
//     int exists = Sqflite.firstIntValue(result)!;
//     return exists == 1;
//   }

  Future kehamilanMax(int pasienId) async {
    Database db = await database.db;
    var result = await db.rawQuery(
      'SELECT MAX( kehamilan ) AS max_kehamilan FROM tbl_kehamilan WHERE pasien_id="$pasienId"',
    );
    return result;
  }
}

class ModelKehamilan {
  final int? id;
  final String? name;

  ModelKehamilan({
    this.id,
    this.name,
  });
}
