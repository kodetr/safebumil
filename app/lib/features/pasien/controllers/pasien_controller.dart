import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:app/core/config/api.dart';
import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/core/util/auth_manager.dart';
import 'package:app/core/util/cache_manager.dart';
import 'package:app/features/auth/services/sync_all.dart';
import 'package:app/features/kehamilan/models/kehamilan.dart';
import 'package:app/features/pasien/models/pasien.dart';
import 'package:app/theme/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:sqflite/sqflite.dart';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:http/http.dart' as http;

class PasienController extends GetxController with CacheManager {
  final AuthenticationManager _auth = Get.put(AuthenticationManager());
  RxBool isLoading = false.obs;
  SQLHelper database = SQLHelper.instance;
  // RxList all = <Pasien>[].obs;
  RxList searchResults = <Pasien>[].obs;
  final searchControl = TextEditingController();
  RxList<Kehamilan> allKehamilan = <Kehamilan>[].obs;

  Future delete(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_pasien",
      where: 'id = ?',
      whereArgs: [id],
    );
    await searchItems('');
  }

  Future deleteAll() async {
    Database db = await database.db;
    await db.delete(
      "tbl_pasien",
    );
    await searchItems('');
  }

  Future deleteKehamilanIDpasien(int id) async {
    Database db = await database.db;
    await db.delete(
      "tbl_kehamilan",
      where: 'pasien_id = ?',
      whereArgs: [id],
    );
    await searchItems('');
  }

  Future<void> searchItems(String query) async {
    final Database db = await database.db;

    late List<Map<String, dynamic>> dataSearch;
    late List<Map<String, dynamic>> dataAll;

    if (_auth.getRole() == 'Kader') {
      dataSearch = await db.rawQuery('''
      SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_desa ON tbl_pasien.desa_id = tbl_desa.id
      WHERE tbl_desa.id = ? AND nama LIKE ? OR no_hp LIKE ?
    ''', [_auth.getDesaId(), '%$query%', '%$query%']);

      dataAll = await db.rawQuery('''
      SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_desa ON tbl_pasien.desa_id = tbl_desa.id
      WHERE tbl_desa.id = ? ORDER BY tbl_pasien.id DESC
    ''', [_auth.getDesaId()]);
    } else if (_auth.getRole() == 'Puskesmas') {
      print('tetet ${_auth.getPuskesmasId()}');
      dataSearch = await db.rawQuery(
        '''
     SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_desa ON tbl_pasien.desa_id = tbl_desa.id
      WHERE tbl_desa.puskesmas_id = ? AND nama LIKE ? OR no_hp LIKE ? 
    ''',
        [_auth.getPuskesmasId(), '%$query%', '%$query%'],
      );

      dataAll = await db.rawQuery('''
      SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_desa ON tbl_pasien.desa_id = tbl_desa.id
      WHERE tbl_desa.puskesmas_id = ? ORDER BY tbl_pasien.id DESC
    ''', [_auth.getPuskesmasId()]);
    } else if (_auth.getRole() == 'Admin') {
      dataSearch = await db.rawQuery(
        '''SELECT * FROM tbl_pasien WHERE nama LIKE ? OR no_hp LIKE ?''',
        ['%$query%', '%$query%'],
      );

      dataAll =
          await db.rawQuery('''SELECT * FROM tbl_pasien ORDER BY id DESC''');

      // dataSearch = await db.query('tbl_pasien',
      //     where: "nama LIKE ? OR no_hp LIKE ?",
      //     whereArgs: ['%$query%', '%$query%'],
      //     orderBy: 'id DESC');

      // dataAll = await db.query("tbl_pasien ", orderBy: 'id DESC');
    }

    if (dataAll.isNotEmpty) {
      if (query.isEmpty) {
        searchResults(Pasien.toJsonList(dataAll));
        searchResults.refresh();
      } else {
        searchResults(Pasien.toJsonList(dataSearch));
        searchResults.refresh();
      }
    } else {
      searchResults.clear();
      searchResults.refresh();
    }
  }

  Future<void> updateImage(int id) async {
    final Database db = await database.db;

    final pickedFile = await showImagePickerDialog();
    if (pickedFile != null) {
      // final compress = await compressFile(file: pickedFile.readAsBytes());
      // final imageBytes = compress.readAsBytes();
      final imageBytes = await pickedFile.readAsBytes();
      await db.update(
        'tbl_pasien',
        {'image': imageBytes},
        where: 'id = ?',
        whereArgs: [id],
      );
    }
    await searchItems('');
  }

  Future<XFile> compressFile({required XFile? file}) async {
    final filePath = file!.path;

    final lastIndex = filePath.lastIndexOf(RegExp(r'.jp'));
    final splitted = filePath.substring(0, (lastIndex));
    final outPath = '${splitted}_out${filePath.substring(lastIndex)}';
    var result = await FlutterImageCompress.compressAndGetFile(
      file.path,
      outPath,
      quality: 30,
    );
    return result!;
  }

  Future<PickedFile?> showImagePickerDialog() async {
    final picker = ImagePicker();
    final pickedFile = await picker.getImage(source: ImageSource.camera);
    return pickedFile;
  }

  // Future<void> getAllKehamilan() async {
  //   Database db = await database.db;
  //   List<Map<String, dynamic>> data = await db.query("tbl_kehamilan",
  //       where: 'pasien_id=?',
  //       whereArgs: [await PrefPasien.readIDPasien()],
  //       orderBy: 'id DESC');

  //   if (data.isNotEmpty) {
  //     allKehamilan(Kehamilan.toJsonList(data));
  //     allKehamilan.refresh();
  //   } else {
  //     allKehamilan.clear();
  //     allKehamilan.refresh();
  //   }
  // }
  Future<void> getAllKehamilan() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_kehamilan",
        where: 'pasien_id=?',
        whereArgs: [await PrefPasien.readIDPasien()],
        orderBy: 'id DESC');
    if (data.isNotEmpty) {
      // all(Kehamilan.toJsonList(data));
      allKehamilan(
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
      allKehamilan.refresh();
    } else {
      allKehamilan.clear();
      allKehamilan.refresh();
    }
  }

  // -----------------------------------------------------------------------------------------
  // TODO SQLITE TO SERVER - PASIEN
  // -----------------------------------------------------------------------------------------
  Future<List<Pasien>> pasienSQLiteToServer() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_pasien");
    return Pasien.toJsonList(data);
  }

  Future<void> savePasienToServer(BuildContext context) async {
    SmartDialog.showLoading();
    isLoading.value = true;

    try {
      List localIds = await getAllIds();
      // log('$localIds');
      List saveAllUpdate = [];
      List saveAllCreate = [];
      // int existsOnServer = await checkIdOnServer(1835);
      for (var item in localIds) {
        int existsOnServer = await checkIdOnServer(item['id']);
        // log('${item['id']} == $existsOnServer');

        if (existsOnServer == item['id']) {
          // saveAllDataPasienToServer(item, true);
          log('ID $existsOnServer - ${item['id']} - ${item['nama']} sudah ada di server.');
          // update
          saveAllUpdate.add(item);
        } else {
          // saveAllDataPasienToServer(item, false);
          log('ID $existsOnServer - ${item['id']} - ${item['nama']} belum ada di server.');
          // create
          saveAllCreate.add(item);
        }
      }

      log('Create : $saveAllCreate');
      saveAllDataPasienToServerCreate(saveAllCreate);
      log('---------------------------------');
      saveAllDataPasienToServerUpdate(saveAllUpdate);
      log('Update : $saveAllUpdate');
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
    SmartDialog.dismiss();
  }

  // @override
  // void onClose() {
  //   super.onClose();
  //   print('Controller Closed');
  // }

  // @override
  // void onReady() {
  //   super.onReady();
  //   print('Controller Ready');
  // }

  Future<void> saveAllDataPasienToServerCreate(List itemAll) async {
    final baseURL = Uri.parse(Api.pasienSync);
    final token = getToken();

    for (var item in itemAll) {
      var response = await http.post(
        baseURL,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // body: jsonEncode(dataAll),
        body: jsonEncode({
          'nama': item['nama'],
          'nik': item['nik'],
          'no_kk': item['no_kk'],
          'no_hp': item['no_hp'],
          'nama_suami': item['nama_suami'],
          'no_hp_suami': item['no_hp_suami'],
          'alamat': item['alamat'],
          'tanggal_lahir': item['tanggal_lahir'],
          'desa_id': item['desa_id'],
          'lat': item['lat'],
          'long': item['long'],
          'gol_darah': item['gol_darah'],
          'rhesus': item['rhesus'],
          'bpjs': item['bpjs'],
          'usia_menikah_pertama': item['usia_menikah_pertama'],
          'pernikahan_ke': item['pernikahan_ke'],
        }),
      );
      if (response.statusCode == 200) {
        print('Data berhasil terkirim ke server.');
      } else if (response.statusCode == 422) {
        print('Kesalahan validasi: ${response.body}');
      }
    }
  }

  Future<void> saveAllDataPasienToServerUpdate(List itemAll) async {
    final baseURL = Uri.parse(Api.pasienSync);
    final token = getToken();

    for (var item in itemAll) {
      var response = await http.post(
        baseURL,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
        // body: jsonEncode(dataAll),
        body: jsonEncode({
          'id': item['id'],
          'nama': item['nama'],
          'nik': item['nik'],
          'no_kk': item['no_kk'],
          'no_hp': item['no_hp'],
          'nama_suami': item['nama_suami'],
          'no_hp_suami': item['no_hp_suami'],
          'alamat': item['alamat'],
          'tanggal_lahir': item['tanggal_lahir'],
          'desa_id': item['desa_id'],
          'lat': item['lat'],
          'long': item['long'],
          'gol_darah': item['gol_darah'],
          'rhesus': item['rhesus'],
          'bpjs': item['bpjs'],
          'usia_menikah_pertama': item['usia_menikah_pertama'],
          'pernikahan_ke': item['pernikahan_ke'],
        }),
      );
      if (response.statusCode == 200) {
        print('Data berhasil terkirim ke server.');
      } else if (response.statusCode == 422) {
        print('Kesalahan validasi: ${response.body}');
      }
    }
  }

  // Future<void> saveAllDataPasienToServer(var item, bool validasi) async {
  //   final baseURL = Uri.parse(Api.pasienSync);
  //   final token = getToken();

  //   if (validasi) {
  //     var response = await http.post(
  //       baseURL,
  //       headers: {
  //         'Content-Type': 'application/json',
  //         'Accept': 'application/json',
  //         'Authorization': 'Bearer $token',
  //       },
  //       // body: jsonEncode(dataAll),
  //       body: jsonEncode({
  //         'id': item['id'],
  //         'nama': item['nama'],
  //         'nik': item['nik'],
  //         'no_kk': item['no_kk'],
  //         'no_hp': item['no_hp'],
  //         'nama_suami': item['nama_suami'],
  //         'no_hp_suami': item['no_hp_suami'],
  //         'alamat': item['alamat'],
  //         'tanggal_lahir': item['tanggal_lahir'],
  //         'desa_id': item['desa_id'],
  //         'lat': item['lat'],
  //         'long': item['long'],
  //         'gol_darah': item['gol_darah'],
  //         'rhesus': item['rhesus'],
  //         'bpjs': item['bpjs'],
  //         'usia_menikah_pertama': item['usia_menikah_pertama'],
  //         'pernikahan_ke': item['pernikahan_ke'],
  //       }),
  //     );
  //     if (response.statusCode == 200) {
  //       print('Data berhasil terkirim ke server 1.');
  //     } else if (response.statusCode == 422) {
  //       print('Kesalahan validasi: ${response.body}');
  //     }
  //   } else {
  //     var response = await http.post(
  //       baseURL,
  //       headers: {
  //         'Content-Type': 'application/json',
  //         'Accept': 'application/json',
  //         'Authorization': 'Bearer $token',
  //       },
  //       // body: jsonEncode(dataAll),
  //       body: jsonEncode({
  //         'nama': item['nama'],
  //         'nik': item['nik'],
  //         'no_kk': item['no_kk'],
  //         'no_hp': item['no_hp'],
  //         'nama_suami': item['nama_suami'],
  //         'no_hp_suami': item['no_hp_suami'],
  //         'alamat': item['alamat'],
  //         'tanggal_lahir': item['tanggal_lahir'],
  //         'desa_id': item['desa_id'],
  //         'lat': item['lat'],
  //         'long': item['long'],
  //         'gol_darah': item['gol_darah'],
  //         'rhesus': item['rhesus'],
  //         'bpjs': item['bpjs'],
  //         'usia_menikah_pertama': item['usia_menikah_pertama'],
  //         'pernikahan_ke': item['pernikahan_ke'],
  //       }),
  //     );

  //     if (response.statusCode == 200) {
  //       print('Data berhasil terkirim ke server 2');
  //     } else if (response.statusCode == 422) {
  //       print('Kesalahan validasi: ${response.body}');
  //     }
  //   }
  // }

  Future<int> checkIdOnServer(int id) async {
    final baseURL = Uri.parse('${Api.pasien}/$id');
    final token = getToken();
    final response = await http.get(
      baseURL,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      var checkId = jsonDecode(response.body)['data']['id'];
      // log('id server: $checkId');
      // log('nama server: ${jsonDecode(response.body)['data']['id']}');
      return checkId;
      // return true;
    } else {
      return 0;
      // return false;
    }
  }

  // Future<List<int>> getAllIds() async {
  //   Database db = await database.db;
  //   final result = await db.query('tbl_pasien');
  //   return result.map((row) => row['id'] as int).toList();
  // }

  Future<List> getAllIds() async {
    Database db = await database.db;
    final result = await db.query('tbl_pasien');
    return result.toList();
  }

  // -----------------------------------------------------------------------------------------

  @override
  void onInit() {
    searchItems('');
    super.onInit();
  }
}
