import 'dart:convert';

import 'package:app/core/config/api.dart';
import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/core/util/cache_manager.dart';
import 'package:app/features/kehamilan/models/kehamilan.dart';
import 'package:app/theme/snackbar.dart';
import 'package:dartz/dartz_unsafe.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:http/http.dart' as http;

class KehamilanController extends GetxController with CacheManager {
  RxBool isLoading = false.obs;
  RxList<Kehamilan> all = <Kehamilan>[].obs;
  SQLHelper database = SQLHelper.instance;
  RxBool lahir = false.obs;
  RxBool abortus = false.obs;

  Future<void> getAll() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_kehamilan",
        where: 'pasien_id=?',
        whereArgs: [await PrefPasien.readIDPasien()],
        orderBy: 'id DESC');
    if (data.isNotEmpty) {
      // all(Kehamilan.toJsonList(data));
      all(
        List.generate(
          data.length,
          (i) {
            print(data[i]['pasien_id']);

            return Kehamilan(
              id: data[i]['id'],
              pasien_id: data[i]['pasien_id'],
              hpht: data[i]['hpht'],
              hpl: data[i]['hpl'],
              usia_ibu: data[i]['usia_ibu'],
              riwayat_komplikasi_persalinan:
                  jsonDecode(data[i]['riwayat_komplikasi_persalinan']),
              riwayat_penyakit: jsonDecode(data[i]['riwayat_penyakit']),
              riwayat_penyakit_keluarga:
                  jsonDecode(data[i]['riwayat_penyakit_keluarga']),
              riwayat_perilaku_resiko:
                  jsonDecode(data[i]['riwayat_perilaku_resiko']),
              bb_sebelum_hamil: data[i]['bb_sebelum_hamil'],
              tb: data[i]['tb'],
              imt: data[i]['imt'],
              kehamilan: data[i]['kehamilan'],
              persalinan: data[i]['persalinan'],
              keguguran: data[i]['keguguran'],
              anak_hidup: data[i]['anak_hidup'],
              jarak_kehamilan: data[i]['jarak_kehamilan'],
              jarak_kehamilan_bulan: data[i]['jarak_kehamilan_bulan'],
              riwayat_persalinan: data[i]['riwayat_persalinan'],
              abortus: data[i]['abortus'],
              lahir: data[i]['lahir'],
            );
          },
        ),
      );
      all.refresh();
    } else {
      all.clear();
      all.refresh();
    }
  }

  Future delete(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_kehamilan",
      where: 'id = ?',
      whereArgs: [id],
    );
    await getAll();
  }

  Future<void> getAbortus() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data1 = await db.query("tbl_kehamilan",
        where: 'pasien_id=? AND abortus=?',
        whereArgs: [await PrefPasien.readIDPasien(), '1']);

    List<Map<String, dynamic>> data2 = await db.query("tbl_kehamilan",
        where: 'pasien_id=? AND lahir=?',
        whereArgs: [await PrefPasien.readIDPasien(), '1']);

    if (data1.isNotEmpty || data2.isNotEmpty) {
      abortus.value = true;
    } else {
      abortus.value = false;
    }
  }

  Future<void> getLahir() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data1 = await db.query("tbl_kehamilan",
        where: 'pasien_id=? AND abortus=?',
        whereArgs: [await PrefPasien.readIDPasien(), '1']);

    List<Map<String, dynamic>> data2 = await db.query("tbl_kehamilan",
        where: 'pasien_id=? AND lahir=?',
        whereArgs: [await PrefPasien.readIDPasien(), '1']);

    if (data1.isNotEmpty || data2.isNotEmpty) {
      lahir.value = true;
    } else {
      lahir.value = false;
    }
  }

  Future updateAbortus(int idKehamilan) async {
    Database db = await database.db;
    await db.update(
      "tbl_kehamilan",
      {
        "abortus": '1',
      },
      where: "id = ?",
      whereArgs: [idKehamilan],
      conflictAlgorithm: ConflictAlgorithm.replace,
    );

    await getAll();
    await getAbortus();
  }

  Future updateLahir(int idKehamilan) async {
    Database db = await database.db;
    await db.update(
      "tbl_kehamilan",
      {
        "lahir": '1',
      },
      where: "id = ?",
      whereArgs: [idKehamilan],
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    await getAll();
    await getLahir();
  }

// TODO SERVER TO SQLITE - KEHAMILAN
// -----------------------------------------------------------------------------------------
  Future<List<Kehamilan>> fetchKehamilanFromServer() async {
    isLoading.value = true;
    // final url = Uri.parse(Api.kehamilan);
    final url = Uri.parse(
        '${Api.kehamilanPasienId}/${await PrefPasien.readIDPasien()}');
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
      final List<dynamic> jsonData = jsonDecode(response.body)['data'];

      return List.generate(jsonData.length, (i) {
        return Kehamilan(
          id: jsonData[i]['id'],
          pasien_id: jsonData[i]['pasien_id'],
          hpht: jsonData[i]['hpht'],
          hpl: jsonData[i]['hpl'],
          usia_ibu: jsonData[i]['usia_ibu'],
          riwayat_komplikasi_persalinan: jsonData[i]
              ['riwayat_komplikasi_persalinan'],
          riwayat_penyakit: jsonData[i]['riwayat_penyakit'],
          riwayat_penyakit_keluarga: jsonData[i]['riwayat_penyakit_keluarga'],
          riwayat_perilaku_resiko: jsonData[i]['riwayat_perilaku_resiko'],
          bb_sebelum_hamil: jsonData[i]['bb_sebelum_hamil'].toString(),
          tb: jsonData[i]['tb'],
          imt: jsonData[i]['imt'],
          kehamilan: jsonData[i]['kehamilan'],
          persalinan: jsonData[i]['persalinan'],
          keguguran: jsonData[i]['keguguran'],
          anak_hidup: jsonData[i]['anak_hidup'],
          jarak_kehamilan: jsonData[i]['jarak_kehamilan'],
          jarak_kehamilan_bulan: jsonData[i]['jarak_kehamilan_bulan'],
          riwayat_persalinan: jsonData[i]['riwayat_persalinan'],
          abortus: jsonData[i]['abortus'],
          lahir: jsonData[i]['lahir'],
        );
      });
    } else {
      throw Exception('Failed to load data from server');
    }
    // } catch (e) {
    //   throw Exception('Jaringan Error : $e');
    // }
  }

  Future<void> saveKehamilanToSQLite(List<Kehamilan> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_kehamilan',
          where: 'pasien_id=?', whereArgs: [await PrefPasien.readIDPasien()]);

      // Masukkan data baru
      for (var item in data) {
        await txn.insert(
          'tbl_kehamilan',
          {
            "id": item.id,
            "pasien_id": item.pasien_id,
            "hpht": item.hpht,
            "hpl": item.hpl,
            "usia_ibu": item.usia_ibu,
            "riwayat_komplikasi_persalinan":
                jsonEncode(item.riwayat_komplikasi_persalinan),
            "riwayat_penyakit": jsonEncode(item.riwayat_penyakit),
            "riwayat_penyakit_keluarga":
                jsonEncode(item.riwayat_penyakit_keluarga),
            "riwayat_perilaku_resiko": jsonEncode(item.riwayat_perilaku_resiko),
            "bb_sebelum_hamil": item.bb_sebelum_hamil,
            "tb": item.tb,
            "imt": item.imt,
            "persalinan": item.persalinan,
            "kehamilan": item.kehamilan,
            "keguguran": item.keguguran,
            "anak_hidup": item.anak_hidup,
            "jarak_kehamilan": item.jarak_kehamilan,
            "jarak_kehamilan_bulan": item.jarak_kehamilan_bulan,
            "riwayat_persalinan": item.riwayat_persalinan,
            "lahir": 0,
            "abortus": 0,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
    isLoading.value = false;
    getAll();
  }

// -----------------------------------------------------------------------------------------
// TODO SQLITE TO SERVER - KEHAMILAN
// -----------------------------------------------------------------------------------------

  Future<void> saveKehamilanToServer(BuildContext context) async {
    isLoading.value = true;
    Database db = await database.db;
    List<Map<String, dynamic>> localList = await db.query("tbl_kehamilan",
        where: 'pasien_id=?', whereArgs: [await PrefPasien.readIDPasien()]);

    // final baseURL = Uri.parse(Api.kehamilan);
    final baseURL = Uri.parse(
        '${Api.kehamilanPasienId}/${await PrefPasien.readIDPasien()}');
    final token = getToken();

    // for (var element in data) {
    //   // print(element.riwayat_komplikasi_persalinan);
    //   final List<dynamic> jsonData =
    //       jsonDecode('${element['riwayat_komplikasi_persalinan']}');

    //   print(jsonData);
    // }

    // try {
    //   final responsePasien = await http.get(
    //     baseURL,
    //     headers: {
    //       'Content-Type': 'application/json',
    //       'Accept': 'application/json',
    //       'Authorization': 'Bearer $token',
    //     },
    //   );

    // final List<dynamic> jsonDataPasien =
    //     jsonDecode(responsePasien.body)['data'];

    // final List<dynamic> dataAll = [];

    // for (var item in data) {
    //   print('ID Lokal : ${item['id']}');

    //   for (var element in jsonDataPasien) {
    //     print('ID Server : ${element['id']}');
    //   }

    // bool dataExists =
    //     jsonDataPasien.any((localItem) => localItem['id'] == item['id']);

    //   if (!dataExists) {
    //     // update
    //     // print(item['nama']);
    //     //   print('data sudah ada!');
    //     //   break;
    //     // } else {
    //     // dataAll.add(item);
    //     print('data belum ada!');
    //     // break;

    //       }
    //     }

    // for (var item in dataAll) {

    // for (var item in data) {
    //   http.Response response = await http.post(
    //     baseURL,
    //     headers: {
    //       'Content-Type': 'application/json',
    //       'Accept': 'application/json',
    //       'Authorization': 'Bearer $token',
    //     },
    //     // body: jsonEncode(item),
    //     body: jsonEncode({
    //       'pasien_id': await PrefPasien.readIDPasien(),
    //       // 'pasien_id': item['pasien_id'].toString(),
    //       'hpht': item['hpht'].toString(),
    //       'hpl': item['hpl'].toString(),
    //       'usia_ibu': item['usia_ibu'].toString(),
    //       'riwayat_persalinan': item['riwayat_persalinan'].toString(),
    //       'riwayat_komplikasi_persalinan':
    //           jsonDecode(item['riwayat_komplikasi_persalinan']),
    //       'riwayat_penyakit': jsonDecode(item['riwayat_penyakit']),
    //       'riwayat_penyakit_keluarga':
    //           jsonDecode(item['riwayat_penyakit_keluarga']),
    //       'riwayat_perilaku_resiko':
    //           jsonDecode(item['riwayat_perilaku_resiko']),
    //       'bb_sebelum_hamil': item['bb_sebelum_hamil'].toString(),
    //       'tb': item['tb'].toString(),
    //       'imt': item['imt'].toString(),
    //       'persalinan': item['persalinan'].toString(),
    //       'kehamilan': item['kehamilan'].toString(),
    //       'keguguran': item['keguguran'].toString(),
    //       'anak_hidup': item['anak_hidup'].toString(),
    //       'resiko_kehamilan': 'rendah',
    //       'jarak_kehamilan': item['jarak_kehamilan'].toString(), // tahun
    //       'jarak_kehamilan_bulan': item['jarak_kehamilan_bulan'],
    //       // 'pernah_operasi_sesar': item['pernah_operasi_sesar'].toString(),
    //       // 'pernah_gagal_melahirkan':
    //       //     item['pernah_gagal_melahirkan'].toString(),
    //       'lahir': item['lahir'].toString(),
    //       'abortus': item['abortus'].toString(),
    //     }),
    //   );

    //   if (response.statusCode == 200) {
    //     print('Data berhasil terkirim ke server.');
    //     CustomSnackBar.showToast(context, "Data berhasil sync");
    //   }
    //   print(response.statusCode);
    //   print(response.body);
    // }
    // }
    // }

    //----------------------------------------
    try {
      List<Map<String, dynamic>> serverList =
          await fetchDataFromServer(baseURL, token!);

      // print(serverList);
      compareData(localList, serverList);
    } catch (e) {
      print('Error: $e');
    }

    isLoading.value = false;
    getAll();
  }

  Future<List<Map<String, dynamic>>> fetchDataFromServer(
      Uri baseURL, String token) async {
    final response = await http.get(
      baseURL,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      // Periksa apakah respons adalah List atau Map
      dynamic data = jsonDecode(response.body)['data'];
      if (data is List) {
        return data.cast<Map<String, dynamic>>();
      } else if (data is Map) {
        return [data as Map<String, dynamic>];
      } else {
        throw Exception('Unexpected data type');
      }
    } else {
      throw Exception('Failed to load data from server');
    }
  }

  Future<void> postServer(Map<String, dynamic> item, bool tag) async {
    final baseURL = Uri.parse(
        '${Api.kehamilanPasienId}/${await PrefPasien.readIDPasien()}');
    final token = getToken();

    Map<String, dynamic> data = {};
    if (tag) {
      // body: jsonEncode(item),
      data = {
        'pasien_id': await PrefPasien.readIDPasien(),
        // 'pasien_id': item['pasien_id'].toString(),
        'hpht': item['hpht'].toString(),
        'hpl': item['hpl'].toString(),
        'usia_ibu': item['usia_ibu'].toString(),
        'riwayat_persalinan': item['riwayat_persalinan'].toString(),
        'riwayat_komplikasi_persalinan':
            jsonDecode(item['riwayat_komplikasi_persalinan']),
        'riwayat_penyakit': jsonDecode(item['riwayat_penyakit']),
        'riwayat_penyakit_keluarga':
            jsonDecode(item['riwayat_penyakit_keluarga']),
        'riwayat_perilaku_resiko': jsonDecode(item['riwayat_perilaku_resiko']),
        'bb_sebelum_hamil': item['bb_sebelum_hamil'].toString(),
        'tb': item['tb'].toString(),
        'imt': item['imt'].toString(),
        'persalinan': item['persalinan'].toString(),
        'kehamilan': item['kehamilan'].toString(),
        'keguguran': item['keguguran'].toString(),
        'anak_hidup': item['anak_hidup'].toString(),
        'resiko_kehamilan': 'rendah',
        'jarak_kehamilan': item['jarak_kehamilan'].toString(), // tahun
        'jarak_kehamilan_bulan': item['jarak_kehamilan_bulan'],
        // 'pernah_operasi_sesar': item['pernah_operasi_sesar'].toString(),
        // 'pernah_gagal_melahirkan':
        //     item['pernah_gagal_melahirkan'].toString(),
        'lahir': item['lahir'].toString(),
        'abortus': item['abortus'].toString(),
      };
    } else {
      // body: jsonEncode(item),
      data = {
        'id': item['id'].toString(),
        'pasien_id': await PrefPasien.readIDPasien(),
        // 'pasien_id': item['pasien_id'].toString(),
        'hpht': item['hpht'].toString(),
        'hpl': item['hpl'].toString(),
        'usia_ibu': item['usia_ibu'].toString(),
        'riwayat_persalinan': item['riwayat_persalinan'].toString(),
        'riwayat_komplikasi_persalinan':
            jsonDecode(item['riwayat_komplikasi_persalinan']),
        'riwayat_penyakit': jsonDecode(item['riwayat_penyakit']),
        'riwayat_penyakit_keluarga':
            jsonDecode(item['riwayat_penyakit_keluarga']),
        'riwayat_perilaku_resiko': jsonDecode(item['riwayat_perilaku_resiko']),
        'bb_sebelum_hamil': item['bb_sebelum_hamil'].toString(),
        'tb': item['tb'].toString(),
        'imt': item['imt'].toString(),
        'persalinan': item['persalinan'].toString(),
        'kehamilan': item['kehamilan'].toString(),
        'keguguran': item['keguguran'].toString(),
        'anak_hidup': item['anak_hidup'].toString(),
        'resiko_kehamilan': 'rendah',
        'jarak_kehamilan': item['jarak_kehamilan'].toString(), // tahun
        'jarak_kehamilan_bulan': item['jarak_kehamilan_bulan'],
        // 'pernah_operasi_sesar': item['pernah_operasi_sesar'].toString(),
        // 'pernah_gagal_melahirkan':
        //     item['pernah_gagal_melahirkan'].toString(),
        'lahir': item['lahir'].toString(),
        'abortus': item['abortus'].toString(),
      };
    }

    http.Response response = await http.post(
      baseURL,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(data),
    );

    if (response.statusCode == 200) {
      print('Data berhasil terkirim ke server.');
      await saveKehamilanToSQLite(await fetchKehamilanFromServer());
    }
    // print(response.statusCode);
    // print(response.body);
  }

  void compareData(List<Map<String, dynamic>> localList,
      List<Map<String, dynamic>> serverList) {
    Map<String, Map<String, dynamic>> serverMap = {
      for (var item in serverList) item['id'].toString(): item
    };

    for (Map<String, dynamic> localItem in localList) {
      String localID = localItem['id'].toString();

      if (serverMap.containsKey(localID)) {
        Map<String, dynamic> serverItem = serverMap[localID]!;

        bool isEqual = true;
        localItem.forEach((key, value) {
          if (serverItem[key] != value) {
            // print(
            //     'Difference found for ID $localID at key $key: Local($value) != Server(${serverItem[key]})');
            isEqual = false;
          }
        });

        if (isEqual) {
          print('Local data and server data are identical for ID: $localID');
        }

        // print('ID SERVER : $localID ada diserver'); // update
        print('server ${localItem['id']}');
        postServer(localItem, false);
      } else {
        print('lokal ${localItem['id']}');
        // print('ID LOKAL : $localID tidak ditemukan di server.'); // create
        postServer(localItem, true);
      }
    }
  }

  @override
  void onInit() {
    getAll();
    getAbortus();
    getLahir();
    super.onInit();
  }
}
