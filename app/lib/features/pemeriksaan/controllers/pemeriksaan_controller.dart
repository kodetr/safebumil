import 'dart:convert';
import 'package:app/core/config/api.dart';
import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/shared/pref_kehamilan.dart';
import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/core/shared/pref_pemeriksaan.dart';
import 'package:app/core/util/cache_manager.dart';
import 'package:app/features/kehamilan/models/kehamilan.dart';
import 'package:app/features/pasien/models/kader.dart';
import 'package:app/features/pemeriksaan/models/periksa.dart';
import 'package:app/features/pemeriksaan/models/periksa_details.dart';
import 'package:app/theme/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

import 'package:http/http.dart' as http;

class PemeriksaanController extends GetxController with CacheManager {
  RxBool isLoading = false.obs;
  SQLHelper database = SQLHelper.instance;

  final allPeriksa = <Periksa>[].obs;
  final allPeriksaRendah = <Periksa>[].obs;
  final allPeriksaTinggi = <Periksa>[].obs;
  final periksaDetailItem = <Periksa>[].obs;

  RxList allKehamilan = <Kehamilan>[].obs;
  RxInt idPeriksa = 0.obs;
  RxBool abortusDanLahir = false.obs;
  RxInt dataCount = 0.obs;

  Future<void> getAllPeriksa() async {
    Database db = await database.db;

    List<Map<String, dynamic>> dataPeriksa = await db.query(
      "tbl_periksa",
      where: 'kehamilan_id=?',
      whereArgs: [await PrefKehamilan.readIdKehamilan()],
      orderBy: 'id DESC',
    );

    print('TTTTT: ${await PrefKehamilan.readIdKehamilan()}');
    print('TTTTT: $dataPeriksa');

    if (dataPeriksa.isNotEmpty) {
      allPeriksa(List.generate(dataPeriksa.length, (i) {
        return Periksa(
          id: dataPeriksa[i]['id'],
          kehamilan_id: dataPeriksa[i]['kehamilan_id'],
          tingkat_resiko: dataPeriksa[i]['tingkat_resiko'],
          resiko_kspr: dataPeriksa[i]['resiko_kspr'],
          tanggal_anc: dataPeriksa[i]['tanggal_anc'],
          tanggal_anc_selanjutnya: dataPeriksa[i]['tanggal_anc_selanjutnya'],
          kader_id: dataPeriksa[i]['kader_id'],
          puskesmas_id: dataPeriksa[i]['puskesmas_id'],
        );
      }));
      allPeriksa.refresh();
    } else {
      allPeriksa.clear();
      allPeriksa.refresh();
    }
  }

  Future<void> getAllPeriksaRendah(String tingkatResiko) async {
    Database db = await database.db;

    List<Map<String, dynamic>> dataPeriksa = await db.query("tbl_periksa",
        where: 'kehamilan_id=? AND tingkat_resiko=?',
        whereArgs: [await PrefKehamilan.readIdKehamilan(), tingkatResiko]);

    if (dataPeriksa.isNotEmpty) {
      allPeriksaRendah(List.generate(dataPeriksa.length, (i) {
        return Periksa(
          id: dataPeriksa[i]['id'],
          kehamilan_id: dataPeriksa[i]['kehamilan_id'],
          tingkat_resiko: dataPeriksa[i]['tingkat_resiko'],
          resiko_kspr: dataPeriksa[i]['resiko_kspr'],
          tanggal_anc: dataPeriksa[i]['tanggal_anc'],
          tanggal_anc_selanjutnya: dataPeriksa[i]['tanggal_anc_selanjutnya'],
          kader_id: dataPeriksa[i]['kader_id'],
          puskesmas_id: dataPeriksa[i]['puskesmas_id'],
        );
      }));
      allPeriksaRendah.refresh();
    } else {
      allPeriksaRendah.clear();
      allPeriksaRendah.refresh();
    }
  }

  Future<void> getAllPeriksaTinggi(String tingkatResiko) async {
    Database db = await database.db;

    List<Map<String, dynamic>> dataPeriksa = await db.query("tbl_periksa",
        where: 'kehamilan_id=? AND tingkat_resiko=?',
        whereArgs: [await PrefKehamilan.readIdKehamilan(), tingkatResiko]);

    if (dataPeriksa.isNotEmpty) {
      allPeriksaTinggi(List.generate(dataPeriksa.length, (i) {
        return Periksa(
          id: dataPeriksa[i]['id'],
          kehamilan_id: dataPeriksa[i]['kehamilan_id'],
          tingkat_resiko: dataPeriksa[i]['tingkat_resiko'],
          resiko_kspr: dataPeriksa[i]['resiko_kspr'],
          tanggal_anc: dataPeriksa[i]['tanggal_anc'],
          tanggal_anc_selanjutnya: dataPeriksa[i]['tanggal_anc_selanjutnya'],
          kader_id: dataPeriksa[i]['kader_id'],
          puskesmas_id: dataPeriksa[i]['puskesmas_id'],
        );
      }));
      allPeriksaTinggi.refresh();
    } else {
      allPeriksaTinggi.clear();
      allPeriksaTinggi.refresh();
    }
  }

// menampilkan data dibagian pemeriksaan detail
  Future<void> getPeriksaDetailItem() async {
    Database db = await database.db;
    List<Map<String, dynamic>> dataPeriksa = await db.query("tbl_periksa",
        where: 'id=?', whereArgs: [await PrefPemeriksaan.readIDPeriksa()]);

    if (dataPeriksa.isNotEmpty) {
      periksaDetailItem(List.generate(dataPeriksa.length, (i) {
        return Periksa(
          id: dataPeriksa[i]['id'],
          kehamilan_id: dataPeriksa[i]['kehamilan_id'],
          tingkat_resiko: dataPeriksa[i]['tingkat_resiko'],
          resiko_kspr: dataPeriksa[i]['resiko_kspr'],
          tanggal_anc: dataPeriksa[i]['tanggal_anc'],
          tanggal_anc_selanjutnya: dataPeriksa[i]['tanggal_anc_selanjutnya'],
          kader_id: dataPeriksa[i]['kader_id'],
          puskesmas_id: dataPeriksa[i]['puskesmas_id'],
        );
      }));
      periksaDetailItem.refresh();
    } else {
      periksaDetailItem.clear();
      periksaDetailItem.refresh();
    }
  }

  Future<List<Map<String, dynamic>>> getPasien() async {
    Database db = await database.db;

    List<Map<String, dynamic>> dataKehamilan = await db.query("tbl_kehamilan",
        where: 'id=?', whereArgs: [await PrefKehamilan.readIdKehamilan()]);

    List<Map<String, dynamic>> dataPasien = await db.query("tbl_pasien",
        where: 'id=?', whereArgs: [dataKehamilan[0]['pasien_id']]);
    return dataPasien;
  }

  Future<String> getNamaPemeriksa() async {
    Database db = await database.db;

    List<Map<String, dynamic>> dataKehamilan = await db.query("tbl_kehamilan",
        where: 'id=?', whereArgs: [await PrefKehamilan.readIdKehamilan()]);

    List<Map<String, dynamic>> dataPasien = await db.query("tbl_pasien",
        where: 'id=?', whereArgs: [dataKehamilan[0]['pasien_id']]);
    return dataPasien[0]['nama'];
  }

  // Future<String> getDesa(dynamic idPuskesmas) async {
  //   Database db = await database.db;
  //   List<Map<String, dynamic>> dataPeriksa = await db
  //       .query("tbl_desa", where: 'puskesmas_id=?', whereArgs: [idPuskesmas]);
  //   return dataPeriksa[0]['desa'];
  // }

  Future<List<Map<String, dynamic>>> getDesa(dynamic desaId) async {
    Database db = await database.db;
    List<Map<String, dynamic>> dataPeriksa =
        await db.query("tbl_desa", where: 'id=?', whereArgs: [desaId]);
    return dataPeriksa;
  }

  Future<List<Map<String, dynamic>>> getPuskesmas(dynamic idPuskesmas) async {
    Database db = await database.db;
    List<Map<String, dynamic>> dataPeriksa = await db
        .query("tbl_puskesmas", where: 'id=?', whereArgs: [idPuskesmas]);
    return dataPeriksa;
  }

  Future<List<Map<String, dynamic>>> getKecamatan(dynamic idPuskesmas) async {
    Database db = await database.db;
    List<Map<String, dynamic>> dataPeriksa = await db
        .query("tbl_kecamatan", where: 'id=?', whereArgs: [idPuskesmas]);
    return dataPeriksa;
  }

  Future<int> getTingkatResiko(String tingkatResiko) async {
    Database db = await database.db;

    List<Map<String, dynamic>> data = await db.query("tbl_periksa",
        where: 'kehamilan_id=? AND tingkat_resiko=?',
        whereArgs: [await PrefKehamilan.readIdKehamilan(), tingkatResiko]);
    return data[0].length;
  }

  Future<PeriksaDetail> getPeriksaDetail(int periksaId) async {
    Database db = await database.db;

    List<Map<String, dynamic>> item = await db.query("tbl_periksa_detail",
        where: 'periksa_id=?', whereArgs: [periksaId]);

    if (item.isNotEmpty) {
      return PeriksaDetail(
        tanggal_anc: item[0]['tanggal_anc'],
        tanggal_anc_selanjutnya: item[0]['tanggal_anc_selanjutnya'],
        periksa_id: item[0]['periksa_id'],
        usia_kehamilan: item[0]['usia_kehamilan'],
        trimester: item[0]['trimester'],
        kunjungan: item[0]['kunjungan'],
        diperiksa_oleh: item[0]['diperiksa_oleh'],
        nama_pemeriksa1: item[0]['nama_pemeriksa1'],
        nama_pemeriksa2: item[0]['nama_pemeriksa2'],
        bb_sekarang: item[0]['bb_sekarang'],
        status_gizi: item[0]['status_gizi'],
        pemeriksaan_fisik: item[0]['pemeriksaan_fisik'],
        nadi: item[0]['nadi'],
        respiratory_rate: item[0]['respiratory_rate'],
        suhu_badan: item[0]['suhu_badan'],
        td_sis: item[0]['td_sis'],
        td_dias: item[0]['td_dias'],
        map: item[0]['map'],
        tfu: item[0]['tfu'],
        kepala_masuk_pap: item[0]['kepala_masuk_pap'],
        taksiran_berat_janin: item[0]['taksiran_berat_janin'],
        letak_janin: item[0]['letak_janin'],
        jumlah_janin: item[0]['jumlah_janin'],
        detak_jantung_janin: item[0]['detak_jantung_janin'],
        komplikasi_kehamilan: item[0]['komplikasi_kehamilan'],
        periksa_hb: item[0]['periksa_hb'],
        periksa_protein_urin: item[0]['periksa_protein_urin'],
        periksa_reduksi_gula_darah: item[0]['periksa_reduksi_gula_darah'],
        periksa_hiv: item[0]['periksa_hiv'],
        periksa_sifilis: item[0]['periksa_sifilis'],
        periksa_hbsag: item[0]['periksa_hbsag'],
        periksa_malaria: item[0]['periksa_malaria'],
        periksa_tbc: item[0]['periksa_tbc'],
        usg: item[0]['usg'],
        diagnosa: item[0]['diagnosa'],
        keluhan_ibu: item[0]['keluhan_ibu'],
        faktor_resiko_kehamilan: item[0]['faktor_resiko_kehamilan'],
        faktor_resiko_pre_eklampsia: item[0]['faktor_resiko_pre_eklampsia'],
      );
    } else {
      return PeriksaDetail();
    }
  }

  // Future<Periksa> getPeriksaItem(int periksaId) async {
  //   Database db = await database.db;

  //   List<Map<String, dynamic>> item =
  //       await db.query("tbl_periksa", where: 'id=?', whereArgs: [periksaId]);

  //   if (item.isNotEmpty) {
  //     return Periksa(
  //       tingkat_resiko: item[0]['tingkat_resiko'],
  //       resiko_kspr: item[0]['resiko_kspr'],
  //       tanggal_anc: item[0]['tanggal_anc'],
  //       tanggal_anc_selanjutnya: item[0]['tanggal_anc_selanjutnya'],
  //     );
  //   } else {
  //     return Periksa();
  //   }
  // }

  Future<List<Map<String, dynamic>>> getPeriksaItem(int periksaId) async {
    Database db = await database.db;

    List<Map<String, dynamic>> item =
        await db.query("tbl_periksa", where: 'id=?', whereArgs: [periksaId]);

    return item;
  }

  Future<Kehamilan> getKehamilan(int idKehamilan) async {
    Database db = await database.db;

    List<Map<String, dynamic>> item = await db
        .query("tbl_kehamilan", where: 'id=?', whereArgs: [idKehamilan]);

    // if (item.isNotEmpty) {}

    return Kehamilan(
      tb: item[0]['tb'],
      bb_sebelum_hamil: item[0]['bb_sebelum_hamil'],
    );
  }

  Future<List<Map<String, dynamic>>> getKader(int idKader) async {
    Database db = await database.db;

    List<Map<String, dynamic>> item =
        await db.query("tbl_kader", where: 'id=?', whereArgs: [idKader]);
    return item;
    // if (item.isNotEmpty) {
    //   return Kader(
    //     nama: item[0]['tb'] ?? 0,
    //   );
    // } else {
    //   return Kader(nama: '');
    // }
  }

  Future<void> getAllKehamilan() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_kehamilan",
        where: 'pasien_id=?', whereArgs: [await PrefPasien.readIDPasien()]);

    if (data.isNotEmpty) {
      allKehamilan(Kehamilan.toJsonList(data));
      allKehamilan.refresh();
    } else {
      allKehamilan.clear();
      allKehamilan.refresh();
    }
  }

  Future<void> getAbortusDanLahir() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data1 = await db.query("tbl_kehamilan",
        where: 'pasien_id=? AND abortus=?',
        whereArgs: [await PrefPasien.readIDPasien(), '1']);

    List<Map<String, dynamic>> data2 = await db.query("tbl_kehamilan",
        where: 'pasien_id=? AND lahir=?',
        whereArgs: [await PrefPasien.readIDPasien(), '1']);

    if (data1.isNotEmpty || data2.isNotEmpty) {
      abortusDanLahir.value = true;
    } else {
      abortusDanLahir.value = false;
    }
  }

  Future delete(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_periksa",
      where: 'id = ?',
      whereArgs: [id],
    );
    await getAllPeriksa();
  }

// TODO SERVER TO SQLITE - PERIKSA
// -----------------------------------------------------------------------------------------
  Future<List<Periksa>> fetchPeriksaFromServer() async {
    isLoading.value = true;
    final url =
        Uri.parse('${Api.periksa}/${await PrefKehamilan.readIdKehamilan()}');
    // final url = Uri.parse(Api.periksaAll);
    final token = getToken();

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );
      print(response.body);
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body)['data'];
        return List.generate(jsonData.length, (i) {
          return Periksa(
            id: jsonData[i]['id'],
            kehamilan_id: jsonData[i]['kehamilan_id'],
            tingkat_resiko: jsonData[i]['tingkat_resiko'],
            resiko_kspr: jsonData[i]['resiko_kspr'],
            tanggal_anc: jsonData[i]['tanggal_anc'],
            tanggal_anc_selanjutnya: jsonData[i]['tanggal_anc_selanjutnya'],
            kader_id: jsonData[i]['kader_id'],
            puskesmas_id: jsonData[i]['puskesmas_id'],
          );
        });
      } else {
        throw Exception('Failed to load data from server');
      }
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
  }

  Future<void> savePeriksaToSQLite(
      BuildContext context, List<Periksa> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_periksa',
          where: 'kehamilan_id=?',
          whereArgs: [await PrefKehamilan.readIdKehamilan()]);

      // Masukkan data baru
      for (var item in data) {
        await txn.insert(
          'tbl_periksa',
          {
            "id": item.id,
            "kehamilan_id": item.kehamilan_id,
            "tingkat_resiko": item.tingkat_resiko,
            "resiko_kspr": item.resiko_kspr,
            "tanggal_anc": item.tanggal_anc,
            "tanggal_anc_selanjutnya": item.tanggal_anc_selanjutnya,
            "kader_id": item.kader_id,
            "puskesmas_id": item.puskesmas_id,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });

    isLoading.value = false;
    getAllPeriksa();
  }

// TODO SERVER TO SQLITE - PERIKSA DETAIL
// -----------------------------------------------------------------------------------------
  Future<PeriksaDetail> fetchDetailFromServer(BuildContext context) async {
    Database db = await database.db;

    var idPeriksa = 0;
    List<Map<String, dynamic>> dataPeriksa = await db.query("tbl_periksa",
        where: 'kehamilan_id=?',
        whereArgs: [await PrefKehamilan.readIdKehamilan()]);

    for (var element in dataPeriksa) {
      idPeriksa = element['id'];
    }

    isLoading.value = true;
    final url = Uri.parse('${Api.periksa}/$idPeriksa/detail');
    final token = getToken();

    try {
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body)['data'];

        if (jsonData.length > 0) {
          return PeriksaDetail(
            id: jsonData['id'],
            periksa_id: jsonData['periksa_id'],
            usia_kehamilan: jsonData['usia_kehamilan'],
            trimester: jsonData['trimester'],
            kunjungan: jsonData['kunjungan'],
            tanggal_anc: jsonData['tanggal_anc'],
            tanggal_anc_selanjutnya: jsonData['tanggal_anc_selanjutnya'],
            diperiksa_oleh: jsonData['diperiksa_oleh'],
            // nama_pemeriksa1: jsonData['nama_pemeriksa1'],
            // nama_pemeriksa2: jsonData['nama_pemeriksa2'],
            bb_sekarang: jsonData['bb_sekarang'],
            status_gizi: jsonData['status_gizi'],
            pemeriksaan_fisik: jsonData['pemeriksaan_fisik'],
            nadi: jsonData['nadi'],
            respiratory_rate: jsonData['respiratory_rate'],
            suhu_badan: jsonData['suhu_badan'],
            td_sis: jsonData['td_sis'],
            td_dias: jsonData['td_dias'],
            map: jsonData['map'],
            tfu: jsonData['tfu'],
            jumlah_janin: jsonData['jumlah_janin'],
            kepala_masuk_pap: jsonData['kepala_masuk_pap'],
            detak_jantung_janin: jsonData['detak_jantung_janin'],
            taksiran_berat_janin: jsonData['taksiran_berat_janin'],
            komplikasi_kehamilan: jsonData['komplikasi_kehamilan'],
            periksa_hb: jsonData['periksa_hb'],
            periksa_protein_urin: jsonData['periksa_protein_urin'],
            periksa_reduksi_gula_darah: jsonData['periksa_reduksi_gula_darah'],
            periksa_hiv: jsonData['periksa_hiv'],
            periksa_sifilis: jsonData['periksa_sifilis'],
            periksa_hbsag: jsonData['periksa_hbsag'],
            periksa_malaria: jsonData['periksa_malaria'],
            periksa_tbc: jsonData['periksa_tbc'],
            usg: jsonData['usg'],
            letak_janin: jsonData['letak_janin'],
            diagnosa: jsonData['diagnosa'],
            keluhan_ibu: jsonData['keluhan_ibu'],
            faktor_resiko_pre_eklampsia:
                jsonData['faktor_resiko_pre_eklampsia'],
            faktor_resiko_kehamilan: jsonData['faktor_resiko_kehamilan'],
          );
        } else {
          CustomSnackBar.showToast(context, "Tidak ada data");
          return PeriksaDetail();
        }
      } else {
        throw Exception('Failed to load data from server');
      }
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
  }

  Future<void> savePeriksaDetailToSQLite(
      BuildContext context, PeriksaDetail item) async {
    if (item.id != null) {
      Database db = await database.db;
      await db.transaction((txn) async {
        // Hapus data yang ada
        await txn.delete('tbl_periksa_detail',
            where: 'periksa_id=?', whereArgs: [item.periksa_id]);
        // Masukkan data baru
        await txn.insert(
          'tbl_periksa_detail',
          {
            "id": item.id,
            "periksa_id": item.periksa_id,
            "usia_kehamilan": item.usia_kehamilan,
            "trimester": item.trimester,
            "kunjungan": item.kunjungan,
            "tanggal_anc": item.tanggal_anc,
            "tanggal_anc_selanjutnya": item.tanggal_anc_selanjutnya,
            "diperiksa_oleh": item.diperiksa_oleh,
            // "nama_pemeriksa1": item.nama_pemeriksa1,
            // "nama_pemeriksa2": item.nama_pemeriksa2,
            "bb_sekarang": item.bb_sekarang,
            "status_gizi": item.status_gizi,
            "pemeriksaan_fisik": item.pemeriksaan_fisik,
            "nadi": item.nadi,
            "respiratory_rate": item.respiratory_rate,
            "suhu_badan": item.suhu_badan,
            "td_sis": item.td_sis,
            "td_dias": item.td_dias,
            "map": item.map,
            "tfu": item.tfu,
            "jumlah_janin": item.jumlah_janin,
            "kepala_masuk_pap": item.kepala_masuk_pap,
            "detak_jantung_janin": item.detak_jantung_janin,
            "taksiran_berat_janin": item.taksiran_berat_janin,
            "komplikasi_kehamilan": jsonEncode(item.komplikasi_kehamilan),
            "periksa_hb": item.periksa_hb,
            "periksa_protein_urin": item.periksa_protein_urin,
            "periksa_reduksi_gula_darah": item.periksa_reduksi_gula_darah,
            "periksa_hiv": item.periksa_hiv,
            "periksa_sifilis": item.periksa_sifilis,
            "periksa_hbsag": item.periksa_hbsag,
            "periksa_malaria": item.periksa_malaria,
            "periksa_tbc": item.periksa_tbc,
            "usg": item.usg,
            "letak_janin": item.letak_janin,
            "diagnosa": item.diagnosa,
            "keluhan_ibu": item.keluhan_ibu,
            "faktor_resiko_pre_eklampsia":
                jsonEncode(item.faktor_resiko_pre_eklampsia),
            "faktor_resiko_kehamilan": jsonEncode(item.faktor_resiko_kehamilan),
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      });
      CustomSnackBar.showToast(context, "Load data berhasil");
    }
    isLoading.value = false;
  }

// -----------------------------------------------------------------------------------------
// TODO SQLITE TO SERVER - PERIKSA
// -----------------------------------------------------------------------------------------

  Future<void> savePeriksaToServer(BuildContext context) async {
    isLoading.value = true;
    Database db = await database.db;

    List<Map<String, dynamic>> dataPeriksa = await db.query("tbl_periksa");

    List<Map<String, dynamic>> dataDetail =
        await db.query("tbl_periksa_detail");

    List<Map<String, dynamic>> combinedList = [];

    for (var el1 in dataPeriksa) {
      if (el1['kehamilan_id'] == await PrefKehamilan.readIdKehamilan()) {
        for (var el2 in dataDetail) {
          if (el1['id'] == el2['periksa_id']) {
            int jumlahJanin = 0;

            if (el2['jumlah_janin'] == 'Tunggal') {
              jumlahJanin = 1;
            } else if (el2['jumlah_janin'] == 'Ganda') {
              jumlahJanin = 2;
            } else if (el2['jumlah_janin'] == '>2') {
              jumlahJanin = 3;
            } else {
              jumlahJanin = 0;
            }

            combinedList.add({
              'id': el1['id'].toString(),
              'kehamilan_id': el1['kehamilan_id'].toString(),
              // 'kehamilan_id': item['kehamilan_id'].toString(),
              'tingkat_resiko': el1['tingkat_resiko'].toString(),
              'resiko_kspr': el1['resiko_kspr'].toString(),
              'tanggal_anc': el1['tanggal_anc'].toString(),
              'tanggal_anc_selanjutnya':
                  el1['tanggal_anc_selanjutnya'].toString(),
              'kader_id': el1['kader_id'].toString(),
              'puskesmas_id': el1['puskesmas_id'] ?? 0,

              'usia_kehamilan': el2['usia_kehamilan'].toString(),
              'trimester': el2['trimester'].toString(),
              'kunjungan': el2['kunjungan'].toString(),
              'diperiksa_oleh': el2['diperiksa_oleh'].toString(),
              // 'nama_pemeriksa1': el2['nama_pemeriksa1'].toString(),
              // 'nama_pemeriksa2': el2['nama_pemeriksa2'].toString(),
              'bb_sekarang': el2['bb_sekarang'].toString(),
              'status_gizi': el2['status_gizi'].toString(),
              'pemeriksaan_fisik': el2['pemeriksaan_fisik'].toString(),
              'nadi': el2['nadi'].toString(),
              'respiratory_rate': el2['respiratory_rate'].toString(),
              'suhu_badan': el2['suhu_badan'].toString(),
              'td_sis': el2['td_sis'].toString(),
              'td_dias': el2['td_dias'].toString(),
              'map': el2['map'].toString(),
              'tfu': el2['tfu'].toString(),
              'kepala_masuk_pap': el2['kepala_masuk_pap'] ?? '',
              'taksiran_berat_janin': el2['taksiran_berat_janin'] ?? 0,
              'letak_janin': el2['letak_janin'] ?? 'null',
              'jumlah_janin': jumlahJanin,
              'detak_jantung_janin': el2['detak_jantung_janin'] ?? '',
              // 'komplikasi_kehamilan': jsonDecode(item['komplikasi_kehamilan']),
              'periksa_hb': el2['periksa_hb'].toString(),
              'periksa_protein_urin': el2['periksa_protein_urin'] ?? '',
              'periksa_reduksi_gula_darah':
                  el2['periksa_reduksi_gula_darah'] ?? 0,
              'periksa_hiv': el2['periksa_hiv'] ?? '',
              'periksa_sifilis': el2['periksa_sifilis'] ?? '',
              'periksa_hbsag': el2['periksa_hbsag'] ?? '',
              'periksa_malaria': el2['periksa_malaria'] ?? '',
              'periksa_tbc': el2['periksa_tbc'] ?? '',
              'usg': el2['usg'].toString(),
              'diagnosa': el2['diagnosa'].toString(),
              'keluhan_ibu': el2['keluhan_ibu'].toString(),
              'faktor_resiko_kehamilan':
                  jsonDecode(el2['faktor_resiko_kehamilan']),
              'faktor_resiko_pre_eklampsia':
                  jsonDecode(el2['faktor_resiko_pre_eklampsia']),
            });
          }
        }
      }
    }

    final baseURL =
        Uri.parse('${Api.periksa}/${await PrefKehamilan.readIdKehamilan()}');
    final token = getToken();

    try {
      // final response = await http.get(
      //   baseURL,
      //   headers: {
      //     'Content-Type': 'application/json',
      //     'Accept': 'application/json',
      //     'Authorization': 'Bearer $token',
      //   },
      // );
      // print('${response.statusCode}');
      // final List<dynamic> jsonData = jsonDecode(response.body)['data'];

      // print(combinedList);
      for (var item in combinedList) {
        // int jumlah_janin = 0;

        // bool dataExists =
        //     jsonData.any((localItem) => localItem['id'] == item['id']);

        // if (dataExists) {
        //   // update
        // } else {

        http.Response response = await http.post(
          baseURL,
          headers: {
            'Content-Type': 'application/json',
            'Accept': 'application/json',
            'Authorization': 'Bearer $token',
          },
          body: jsonEncode(item),
        );
        print(response.body);
        if (response.statusCode == 200) {
          print('Data berhasil terkirim ke server.');
          CustomSnackBar.showToast(context, "Sync data berhasil");
        }
      }

      isLoading.value = false;

      getAllPeriksa();
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
  }

  Future<void> getCountData() async {
    Database db = await database.db;
    List<Map<String, dynamic>> item = await db.query('tbl_kehamilan',
        where: 'pasien_id=?', whereArgs: [await PrefPasien.readIDPasien()]);

    int count = item.length;
    print(count);
    dataCount.value = count;
  }

  @override
  void onInit() {
    getAllPeriksa();
    getAbortusDanLahir();

    // getPeriksaAllAndDetail();
    super.onInit();
  }
}
