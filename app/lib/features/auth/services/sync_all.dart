import 'dart:convert';
import 'package:app/core/config/api.dart';
import 'package:app/core/helper/sql_helper.dart';
import 'package:app/features/kehamilan/models/kehamilan.dart';
import 'package:app/features/pasien/models/desa.dart';
import 'package:app/features/pasien/models/kader.dart';
import 'package:app/features/pasien/models/kecamatan.dart';
import 'package:app/features/pasien/models/pasien.dart';
import 'package:app/features/pasien/models/puskesmas.dart';
import 'package:app/features/pemeriksaan/models/periksa.dart';
import 'package:app/features/pemeriksaan/models/periksa_details.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

import 'package:sqflite/sqflite.dart';
import 'package:app/core/util/cache_manager.dart';
import 'package:http/http.dart' as http;

class SyncAll extends GetConnect with CacheManager {
  SQLHelper database = SQLHelper.instance;

  Future<bool> getAllData() async {
    SmartDialog.showLoading();
    //   await Future.delayed(const Duration(seconds: 2));
    //   await saveKecamatanToSQLite(await fetchKecamatanFromServer());
    //   await Future.delayed(const Duration(seconds: 2));
    //   await saveDesaToSQLite(await fetchDesaFromServer());
    //   await Future.delayed(const Duration(seconds: 2));
    //   await saveKaderToSQLite(await fetchKaderFromServer());
    //   await Future.delayed(const Duration(seconds: 2));
    //   await savePuskesmasToSQLite(await fetchPuskesmasFromServer());
    await Future.delayed(const Duration(seconds: 2));
    await savePasienToSQLite(await fetchPasienFromServer());
    await Future.delayed(const Duration(seconds: 2));
    await saveKehamilanToSQLite(await fetchKehamilanFromServer());
    await Future.delayed(const Duration(seconds: 2));
    await savePeriksaToSQLite(await fetchPeriksaFromServer());
    await Future.delayed(const Duration(seconds: 2));
    await savePeriksaDetailToSQLite(await fetchPeriksaDetailFromServer());
    //   // await fetchPeriksaDetailFromServer();
    SmartDialog.dismiss();
    return true;
  }

// * KECAMATAN
// * ---------------------------------------------------------------------------
// * ---------------------------------------------------------------------------
  Future<void> saveKecamatanToSQLite(List<Kecamatan> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_kecamatan');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_kecamatan', item.toJson());
      }
      print('kecamatan local');
    });
  }

  Future<List<Kecamatan>> fetchKecamatanFromServer() async {
    final url = Uri.parse(Api.kecamatan);

    try {
      final response = await http.get(url);
      // print(response.body);
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body)['data'];
        print('kecamatan server');
        return List.generate(jsonData.length, (i) {
          return Kecamatan(
            id: jsonData[i]['id'],
            nama: jsonData[i]['nama'],
          );
        });
      } else {
        throw Exception('Failed to load data from server');
      }
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
  }

// ! ---------------------------------------------------------------------------
// ! DESA
// ! ---------------------------------------------------------------------------
// ! ---------------------------------------------------------------------------
  Future<void> saveDesaToSQLite(List<Desa> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_desa');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_desa', item.toJson());
      }
      print('desa local');
    });
  }

  Future<List<Desa>> fetchDesaFromServer() async {
    final url = Uri.parse(Api.desa);

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body)['data'];
        print('desa server');
        return List.generate(jsonData.length, (i) {
          return Desa(
            id: jsonData[i]['id'],
            desa: jsonData[i]['nama'],
            puskesmas_id: jsonData[i]['puskesmas_id'],
            lat: jsonData[i]['lat'],
            long: jsonData[i]['long'],
          );
        });
      } else {
        throw Exception('Failed to load data from server');
      }
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
  }

// ? ---------------------------------------------------------------------------
// ? KADER
// ? ---------------------------------------------------------------------------
// ? ---------------------------------------------------------------------------
  Future<void> saveKaderToSQLite(List<Kader> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_kader');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_kader', item.toJson());
      }
      print('kader local');
    });
  }

  Future<List<Kader>> fetchKaderFromServer() async {
    final url = Uri.parse(Api.kader);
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
        final List<dynamic> jsonData = jsonDecode(response.body)['data'];
        print('kader server');
        return List.generate(jsonData.length, (i) {
          return Kader(
            id: jsonData[i]['id'],
            nik: jsonData[i]['nik'],
            user_id: jsonData[i]['user_id'],
            nama: jsonData[i]['nama'],
            lat: jsonData[i]['lat'],
            long: jsonData[i]['long'],
            no_hp: jsonData[i]['no_hp'],
            golongan_darah: jsonData[i]['golongan_darah'],
            rhesus: jsonData[i]['rhesus'],
            tanggal_lahir: jsonData[i]['tanggal_lahir'],
            jenis_kelamin: jsonData[i]['jenis_kelamin'],
            alamat: jsonData[i]['alamat'],
            pekerjaan_id: jsonData[i]['pekerjaan_id'],
            kecamatan_id: jsonData[i]['kecamatan_id'],
            desa_id: jsonData[i]['desa_id'],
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

// * ---------------------------------------------------------------------------
// * PUSKESMAS
// * ---------------------------------------------------------------------------
// * ---------------------------------------------------------------------------
  Future<void> savePuskesmasToSQLite(List<Puskesmas> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_puskesmas');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_puskesmas', item.toJson());
      }
      print('puskesmas local');
    });
  }

  Future<List<Puskesmas>> fetchPuskesmasFromServer() async {
    final url = Uri.parse(Api.puskesmas);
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
        final List<dynamic> jsonData = jsonDecode(response.body)['data'];
        print('puskesmas server');
        return List.generate(jsonData.length, (i) {
          return Puskesmas(
            id: jsonData[i]['id'],
            user_id: jsonData[i]['user_id'],
            nama: jsonData[i]['nama'],
            alamat: jsonData[i]['alamat'],
            no_hp: jsonData[i]['no_hp'],
            no_hp_admin: jsonData[i]['no_hp_admin'],
          );
        });
      } else {
        throw Exception('Failed to load data from server');
      }
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
  }

// * ---------------------------------------------------------------------------
// * PASIEN
// * ---------------------------------------------------------------------------
// * ---------------------------------------------------------------------------
  Future<void> savePasienToSQLite(List<Pasien> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_pasien');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_pasien', item.toJson());
      }
      print('pasien local');
    });
  }

  Future<List<Pasien>> fetchPasienFromServer() async {
    final url = Uri.parse(Api.pasien);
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
        final List<dynamic> jsonData = jsonDecode(response.body)['data'];
        print('pasien server');
        return List.generate(jsonData.length, (i) {
          return Pasien(
            id: jsonData[i]['id'],
            nama: jsonData[i]['nama'],
            bpjs: jsonData[i]['bpjs'],
            nik: jsonData[i]['nik'],
            no_kk: jsonData[i]['no_kk'],
            no_hp: jsonData[i]['no_hp'],
            nama_suami: jsonData[i]['nama_suami'],
            no_hp_suami: jsonData[i]['no_hp_suami'],
            usia_menikah_pertama: jsonData[i]['usia_menikah_pertama'],
            pernikahan_ke: jsonData[i]['pernikahan_ke'],
            alamat: jsonData[i]['alamat'],
            tanggal_lahir: jsonData[i]['tanggal_lahir'],
            desa_id: jsonData[i]['desa_id'],
            lat: jsonData[i]['lat'].toString(),
            long: jsonData[i]['long'].toString(),
            gol_darah: jsonData[i]['gol_darah'],
            rhesus: jsonData[i]['rhesus'],
          );
        });
      } else {
        throw Exception('Failed to load data from server');
      }
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
  }

// ! ---------------------------------------------------------------------------
// ! KEHAMILAN
// ! ---------------------------------------------------------------------------
// ! ---------------------------------------------------------------------------

  Future<void> saveKehamilanToSQLite(List<Kehamilan> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_kehamilan');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert(
          'tbl_kehamilan',
          item.toJson(),
          // conflictAlgorithm: ConflictAlgorithm.replace,
        );

        // await txn.insert(
        //   'tbl_kehamilan',
        //   {
        //     "id": item.id,
        //     "pasien_id": item.pasien_id,
        //     "hpht": item.hpht,
        //     "hpl": item.hpl,
        //     "usia_ibu": item.usia_ibu,
        //     "riwayat_komplikasi_persalinan":
        //         jsonEncode(item.riwayat_komplikasi_persalinan),
        //     "riwayat_penyakit": jsonEncode(item.riwayat_penyakit),
        //     "riwayat_penyakit_keluarga":
        //         jsonEncode(item.riwayat_penyakit_keluarga),
        //     "riwayat_perilaku_resiko": jsonEncode(item.riwayat_perilaku_resiko),
        //     "bb_sebelum_hamil": item.bb_sebelum_hamil,
        //     "tb": item.tb,
        //     "imt": item.imt,
        //     "persalinan": item.persalinan,
        //     "kehamilan": item.kehamilan,
        //     "keguguran": item.keguguran,
        //     "anak_hidup": item.anak_hidup,
        //     "jarak_kehamilan": item.jarak_kehamilan,
        //     "pernah_operasi_sesar": item.pernah_operasi_sesar,
        //     "pernah_gagal_melahirkan": item.pernah_gagal_melahirkan,
        //     "lahir": 0,
        //     "abortus": 0,
        //   },
        //   conflictAlgorithm: ConflictAlgorithm.replace,
        // );
      }
    });
    print('kehamilan local');
  }

  Future<List<Kehamilan>> fetchKehamilanFromServer() async {
    final url = Uri.parse(Api.kehamilan);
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
        final List<dynamic> jsonData = jsonDecode(response.body)['data'];
        print('kehamilan server');
        return List.generate(jsonData.length, (i) {
          return Kehamilan(
            id: jsonData[i]['id'],
            pasien_id: jsonData[i]['pasien_id'],
            hpht: jsonData[i]['hpht'],
            hpl: jsonData[i]['hpl'],
            usia_ibu: jsonData[i]['usia_ibu'],
            riwayat_komplikasi_persalinan: jsonData[i]
                ['riwayat_komplikasi_persalinan'],
            riwayat_komplikasi_persalinan_lainnya: jsonData[i]
                ['riwayat_komplikasi_persalinan_lainnya'],
            riwayat_penyakit: jsonData[i]['riwayat_penyakit'],
            riwayat_penyakit_lainnya: jsonData[i]['riwayat_penyakit_lainnya'],
            riwayat_penyakit_keluarga: jsonData[i]['riwayat_penyakit_keluarga'],
            riwayat_penyakit_keluarga_lainnya: jsonData[i]
                ['riwayat_penyakit_keluarga_lainnya'],
            riwayat_perilaku_resiko: jsonData[i]['riwayat_perilaku_resiko'],
            riwayat_perilaku_resiko_lainnya: jsonData[i]
                ['riwayat_perilaku_resiko_lainnya'],
            bb_sebelum_hamil: jsonData[i]['bb_sebelum_hamil'].toString(),
            tb: jsonData[i]['tb'],
            imt: jsonData[i]['imt'],
            jarak_kehamilan: jsonData[i]['jarak_kehamilan'],
            jarak_kehamilan_bulan: jsonData[i]['jarak_kehamilan_bulan'],
            kehamilan: jsonData[i]['kehamilan'],
            persalinan: jsonData[i]['persalinan'],
            keguguran: jsonData[i]['keguguran'],
            anak_hidup: jsonData[i]['anak_hidup'],
            // jarak_kehamilan_tahun: jsonData[i]['jarak_kehamilan_tahun'],
            // jarak_kehamilan_bulan: jsonData[i]['jarak_kehamilan_bulan'],
            // riwayat_persalinan: jsonData[i]['riwayat_persalinan'],
            abortus: jsonData[i]['abortus'],
            lahir: jsonData[i]['lahir'],
            resiko_kspr: jsonData[i]['resiko_kspr'],
            resiko_kehamilan: jsonData[i]['resiko_kehamilan'],
          );
        });
      } else {
        throw Exception('Failed to load data from server');
      }
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
  }

// ? ---------------------------------------------------------------------------
// ? PEMERIKSAAN
// ? ---------------------------------------------------------------------------
// ? ---------------------------------------------------------------------------

  Future<List<Periksa>> fetchPeriksaFromServer() async {
    final url = Uri.parse(Api.periksaAll);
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
        print('pemeriksaan server');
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

  Future<void> savePeriksaToSQLite(List<Periksa> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_periksa');
      // Masukkan data baru
      for (var item in data) {
        await txn.insert(
          'tbl_periksa',
          item.toJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        // await txn.insert(
        //   'tbl_periksa',
        //   {
        //     "id": item.id,
        //     "kehamilan_id": item.kehamilan_id,
        //     "tingkat_resiko": item.tingkat_resiko,
        //     "resiko_kspr": item.resiko_kspr,
        //     "tanggal_anc": item.tanggal_anc,
        //     "tanggal_anc_selanjutnya": item.tanggal_anc_selanjutnya,
        //     "kader_id": item.kader_id,
        //     "puskesmas_id": item.puskesmas_id,
        //   },
        // );
      }
    });
    print('pemeriksaan local');
  }

// * ---------------------------------------------------------------------------
// * PEMERIKSAAN DETAIL
// * ---------------------------------------------------------------------------
// * ---------------------------------------------------------------------------

  // Future<PeriksaDetail> fetchPeriksaDetailFromServer() async {
  Future fetchPeriksaDetailFromServer() async {
    final url = Uri.parse(Api.periksaAll);
    final token = getToken();

    // try {
    final response = await http.get(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      print('detail server');
      List<dynamic> jsonData = jsonDecode(response.body)['data'];
      for (var element in jsonData) {
        // print(element['id'].toString());
        if (element['detail'] != null) {
          PeriksaDetail periksa = PeriksaDetail.fromJson(element['detail']);
          // print('${periksa.id} : ${periksa.kunjungan}');
          return PeriksaDetail(
            id: periksa.id,
            periksa_id: periksa.periksa_id,
            usia_kehamilan: periksa.usia_kehamilan,
            trimester: periksa.trimester,
            kunjungan: periksa.kunjungan,
            tanggal_anc: periksa.tanggal_anc,
            tanggal_anc_selanjutnya: periksa.tanggal_anc_selanjutnya,
            diperiksa_oleh: periksa.diperiksa_oleh,
            bb_sekarang: periksa.bb_sekarang,
            status_gizi: periksa.status_gizi,
            pemeriksaan_fisik: periksa.pemeriksaan_fisik,
            nadi: periksa.nadi,
            respiratory_rate: periksa.respiratory_rate,
            suhu_badan: periksa.suhu_badan,
            td_sis: periksa.td_sis,
            td_dias: periksa.td_dias,
            map: periksa.map,
            tfu: periksa.tfu,
            jumlah_janin: periksa.jumlah_janin,
            kepala_masuk_pap: periksa.kepala_masuk_pap,
            detak_jantung_janin: periksa.detak_jantung_janin,
            taksiran_berat_janin: periksa.taksiran_berat_janin,
            komplikasi_kehamilan: periksa.komplikasi_kehamilan,
            periksa_hb: periksa.periksa_hb,
            periksa_protein_urin: periksa.periksa_protein_urin,
            periksa_reduksi_gula_darah: periksa.periksa_reduksi_gula_darah,
            periksa_hiv: periksa.periksa_hiv,
            periksa_sifilis: periksa.periksa_sifilis,
            periksa_hbsag: periksa.periksa_hbsag,
            periksa_malaria: periksa.periksa_malaria,
            periksa_tbc: periksa.periksa_tbc,
            usg: periksa.usg,
            letak_janin: periksa.letak_janin,
            diagnosa: periksa.diagnosa,
            keluhan_ibu: periksa.keluhan_ibu,
            faktor_resiko_pre_eklampsia: periksa.faktor_resiko_pre_eklampsia,
            faktor_resiko_kehamilan: periksa.faktor_resiko_kehamilan,
          );
        }
      }

      // return PeriksaDetail(
      //       id: jsonData['id'],
      //       periksa_id: jsonData['periksa_id'],
      //       usia_kehamilan: jsonData['usia_kehamilan'],
      //       trimester: jsonData['trimester'],
      //       kunjungan: jsonData['kunjungan'],
      //       tanggal_anc: jsonData['tanggal_anc'],
      //       tanggal_anc_selanjutnya: jsonData['tanggal_anc_selanjutnya'],
      //       diperiksa_oleh: jsonData['diperiksa_oleh'],
      //       bb_sekarang: jsonData['bb_sekarang'],
      //       status_gizi: jsonData['status_gizi'],
      //       pemeriksaan_fisik: jsonData['pemeriksaan_fisik'],
      //       nadi: jsonData['nadi'],
      //       respiratory_rate: jsonData['respiratory_rate'],
      //       suhu_badan: jsonData['suhu_badan'],
      //       td_sis: jsonData['td_sis'],
      //       td_dias: jsonData['td_dias'],
      //       map: jsonData['map'],
      //       tfu: jsonData['tfu'],
      //       jumlah_janin: jsonData['jumlah_janin'],
      //       kepala_masuk_pap: jsonData['kepala_masuk_pap'],
      //       detak_jantung_janin: jsonData['detak_jantung_janin'],
      //       taksiran_berat_janin: jsonData['taksiran_berat_janin'],
      //       komplikasi_kehamilan: jsonData['komplikasi_kehamilan'],
      //       periksa_hb: jsonData['periksa_hb'],
      //       periksa_protein_urin: jsonData['periksa_protein_urin'],
      //       periksa_reduksi_gula_darah: jsonData['periksa_reduksi_gula_darah'],
      //       periksa_hiv: jsonData['periksa_hiv'],
      //       periksa_sifilis: jsonData['periksa_sifilis'],
      //       periksa_hbsag: jsonData['periksa_hbsag'],
      //       periksa_malaria: jsonData['periksa_malaria'],
      //       periksa_tbc: jsonData['periksa_tbc'],
      //       usg: jsonData['usg'],
      //       letak_janin: jsonData['letak_janin'],
      //       diagnosa: jsonData['diagnosa'],
      //       keluhan_ibu: jsonData['keluhan_ibu'],
      //       faktor_resiko_pre_eklampsia:
      //           jsonData['faktor_resiko_pre_eklampsia'],
      //       faktor_resiko_kehamilan: jsonData['faktor_resiko_kehamilan'],
      //     );

      // print(jsonData);
    } else {
      throw Exception('Failed to load data from server');
    }
    // } catch (e) {
    //   throw Exception('Jaringan Error : $e');
    // }
  }

  Future<void> savePeriksaDetailToSQLite(PeriksaDetail item) async {
    if (item.id != null) {
      Database db = await database.db;
      await db.transaction((txn) async {
        // Hapus data yang ada
        await txn.delete('tbl_periksa_detail',
            where: 'periksa_id=?', whereArgs: [item.periksa_id]);

        // Masukkan data baru
        await txn.insert(
          'tbl_periksa_detail',
          item.toJson(),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
        // await txn.insert(
        //   'tbl_periksa_detail',
        //   {
        //     "id": item.id,
        //     "periksa_id": item.periksa_id,
        //     "usia_kehamilan": item.usia_kehamilan,
        //     "trimester": item.trimester,
        //     "kunjungan": item.kunjungan,
        //     "tanggal_anc": item.tanggal_anc,
        //     "tanggal_anc_selanjutnya": item.tanggal_anc_selanjutnya,
        //     "diperiksa_oleh": item.diperiksa_oleh,
        //     "bb_sekarang": item.bb_sekarang,
        //     "status_gizi": item.status_gizi,
        //     "pemeriksaan_fisik": item.pemeriksaan_fisik,
        //     "nadi": item.nadi,
        //     "respiratory_rate": item.respiratory_rate,
        //     "suhu_badan": item.suhu_badan,
        //     "td_sis": item.td_sis,
        //     "td_dias": item.td_dias,
        //     "map": item.map,
        //     "tfu": item.tfu,
        //     "jumlah_janin": item.jumlah_janin,
        //     "kepala_masuk_pap": item.kepala_masuk_pap,
        //     "detak_jantung_janin": item.detak_jantung_janin,
        //     "taksiran_berat_janin": item.taksiran_berat_janin,
        //     "komplikasi_kehamilan": jsonEncode(item.komplikasi_kehamilan),
        //     "periksa_hb": item.periksa_hb,
        //     "periksa_protein_urin": item.periksa_protein_urin,
        //     "periksa_reduksi_gula_darah": item.periksa_reduksi_gula_darah,
        //     "periksa_hiv": item.periksa_hiv,
        //     "periksa_sifilis": item.periksa_sifilis,
        //     "periksa_hbsag": item.periksa_hbsag,
        //     "periksa_malaria": item.periksa_malaria,
        //     "periksa_tbc": item.periksa_tbc,
        //     "usg": item.usg,
        //     "letak_janin": item.letak_janin,
        //     "diagnosa": item.diagnosa,
        //     "keluhan_ibu": item.keluhan_ibu,
        //     "faktor_resiko_pre_eklampsia":
        //         jsonEncode(item.faktor_resiko_pre_eklampsia),
        //     "faktor_resiko_kehamilan": jsonEncode(item.faktor_resiko_kehamilan),
        //   },
        //   conflictAlgorithm: ConflictAlgorithm.replace,
        // );
      });
      print('detail local');
    }
  }
}
