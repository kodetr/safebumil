import 'dart:convert';
import 'dart:io';

import 'package:app/core/config/api.dart';
import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/core/util/auth_manager.dart';
import 'package:app/core/util/cache_manager.dart';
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
  RxList allKehamilan = <Kehamilan>[].obs;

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

  Future<void> getAllKehamilan() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_kehamilan",
        where: 'pasien_id=?',
        whereArgs: [await PrefPasien.readIDPasien()],
        orderBy: 'id DESC');

    if (data.isNotEmpty) {
      allKehamilan(Kehamilan.toJsonList(data));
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

  Future<void> savePasienToServer(
      BuildContext context, List<Pasien> data) async {
    SmartDialog.showLoading();
    isLoading.value = true;

    final baseURL = Uri.parse(Api.pasienSync);
    final token = getToken();
    final List<dynamic> jsonDataList =
        data.map((item) => item.toJsonForServer()).toList();

    // try {
    // final responsePasien = await http.get(
    //   baseURL,
    //   headers: {
    //     'Content-Type': 'application/json',
    //     'Accept': 'application/json',
    //     'Authorization': 'Bearer $token',
    //   },
    // );

    // final List<dynamic> jsonDataPasien =
    //     jsonDecode(responsePasien.body)['data'];

    final List<dynamic> dataAll = [];

    for (var item in jsonDataList) {
      // bool dataExists =
      //     jsonDataPasien.any((localItem) => localItem['nik'] == item['nik']);
      // bool dataExists =
      //     jsonDataPasien.any((localItem) => localItem['id'] == item['id']);

      // if (dataExists) {
      //   // update
      //   print(item['nama']);
      //   print(item['pernikahan_ke']);
      //   print(item['desa_id']);
      // } else {
      dataAll.add(item);
      //   print(item['nama']);
      //   print(item['pernikahan_ke']);
      //   print(item['desa_id']);
      // }
    }

    for (var item in dataAll) {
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

      print(response.body);
      if (response.statusCode == 200) {
        SmartDialog.dismiss();
        print('Data berhasil terkirim ke server.');
        // CustomSnackBar.showToast(context, "Sync data berhasil");
        isLoading.value = false;
      } else if (response.statusCode == 422) {
        SmartDialog.dismiss();
        print('Kesalahan validasi: ${response.body}');
        // CustomSnackBar.showToast(context, "Data yang di Sync tidak ada");
        isLoading.value = false;
      } else {
        SmartDialog.dismiss();
        throw Exception('Failed to load data from server');
      }
    }

    // } catch (e) {
    //   throw Exception('Jaringan Error : $e');
    // }
  }

  // -----------------------------------------------------------------------------------------

  @override
  void onInit() {
    searchItems('');
    super.onInit();
  }
}
