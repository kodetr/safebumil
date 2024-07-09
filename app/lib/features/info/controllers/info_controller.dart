import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/util/auth_manager.dart';
import 'package:app/features/pemeriksaan/models/periksa.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';

import '../../pasien/models/pasien.dart';

class InfoController extends GetxController {
  final AuthenticationManager _authmanager = Get.put(AuthenticationManager());
  SQLHelper database = SQLHelper.instance;
  RxList resikoResults = <Pasien>[].obs;
  // RxList periksaResults = <Periksa>[].obs;

  @override
  void onInit() {
    // getresiko('');
    super.onInit();
  }

  // Future<void> getresiko(String query) async {
  //   final Database db = await database.db;
  //   List<Map<String, dynamic>> resiko = await db.query('tbl_pasien',
  //       where: "tingkat_resiko = ?",
  //       whereArgs: ['%$query%'],
  //       orderBy: 'id DESC');

  //   if (resiko.isNotEmpty) {
  //     resikoResults(Pasien.toJsonList(resiko));
  //   } else {
  //     resikoResults.clear();
  //     resikoResults.refresh();
  //   }
  // }

  Future<void> getPasienByResiko(String resiko) async {
    final Database db = await database.db;
    late List<Map<String, dynamic>> data;
    if (resiko == "HPL") {
      DateTime now = DateTime.now();
      String tahun = DateFormat('yyyy').format(now);
      String bulan = DateFormat('MM').format(now);

      data = await db.rawQuery('''
              SELECT tbl_pasien.*
              FROM tbl_pasien
              JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
              WHERE strftime('%m', tbl_kehamilan.hpl) = ? 
              AND strftime('%Y', tbl_kehamilan.hpl) = ? 
            ''', [bulan, tahun]);
    } else {
      data = await db.rawQuery('''
        SELECT tbl_pasien.*
        FROM tbl_pasien
        JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
        WHERE tbl_kehamilan.resiko_kspr = ? 
        AND tbl_kehamilan.abortus = false
        AND tbl_kehamilan.lahir = false
        GROUP BY tbl_kehamilan.id
      ''', [resiko]);
    }

    // if (_authmanager.getRole() == 'Kader') {
    //   data = await db.rawQuery(
    //     '''SELECT tbl_pasien.* FROM tbl_pasien
    //     JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
    //     JOIN tbl_periksa ON tbl_kehamilan.id = tbl_periksa.kehamilan_id
    //     WHERE tbl_periksa.resiko_kspr = ? AND tbl_periksa.desa_id = ? GROUP BY tbl_pasien.id
    //   ''',
    //     [resiko, _authmanager.getDesaId()],
    //   );
    // } else if (_authmanager.getRole() == 'Puskesmas') {
    //   data = await db.rawQuery(
    //     '''SELECT tbl_pasien.* FROM tbl_pasien
    //     JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
    //     JOIN tbl_periksa ON tbl_kehamilan.id = tbl_periksa.kehamilan_id
    //     WHERE tbl_periksa.resiko_kspr = ? AND tbl_periksa.puskesmas_id = ? GROUP BY tbl_pasien.id
    //   ''',
    //     [resiko, _authmanager.getPuskesmasId()],
    //   );
    // } else if (_authmanager.getRole() == 'Admin') {
    //   data = await db.rawQuery(
    //     '''SELECT tbl_pasien.* FROM tbl_pasien
    //     JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
    //     JOIN tbl_periksa ON tbl_kehamilan.id = tbl_periksa.kehamilan_id
    //     WHERE tbl_periksa.resiko_kspr = ? GROUP BY tbl_pasien.id
    //   ''',
    //     [resiko],
    //   );
    // }

    if (resiko.isNotEmpty) {
      resikoResults(Pasien.toJsonList(data));
    } else {
      resikoResults.clear();
      resikoResults.refresh();
    }
  }

  Future<dynamic> readIdPeriksaDetail(int idPasien, String resiko) async {
    Database db = await database.db;

    // List<Map<String, dynamic>> dataAll = await db.rawQuery('''
    //   SELECT tbl_periksa_detail.id
    //   FROM tbl_periksa_detail
    //   JOIN tbl_periksa ON tbl_periksa_detail.periksa_id = tbl_periksa.id
    //   JOIN tbl_kehamilan ON tbl_periksa.kehamilan_id = tbl_kehamilan.id
    //   WHERE tbl_kehamilan.pasien_id = ?
    // ''', [idPasien]);

    List<Map<String, dynamic>> dataAll = await db.rawQuery('''
      SELECT tbl_periksa_detail.*
      FROM tbl_periksa_detail
      JOIN tbl_periksa ON tbl_periksa_detail.periksa_id = tbl_periksa.id
      JOIN tbl_kehamilan ON tbl_periksa.kehamilan_id = tbl_kehamilan.id
    ''');

    print('data all ${dataAll[0]} - $idPasien - $resiko');

    // JOIN tbl_pasien ON tbl_periksa.pasien_id = tbl_pasien.id
    //  ORDER BY tbl_periksa_detail.id DESC LIMIT 1
    return dataAll[0].isNotEmpty ? dataAll[0] : 0;
  }

  Future<List<String>> loadDesa(int id) async {
    Database db = await database.db;
    List<String> data = [];
    List<Map<String, dynamic>> maps =
        await db.query('tbl_desa', where: 'id=?', whereArgs: [id]);

    for (var element in maps) {
      data.add(element['desa']);
    }

    return data;
  }
}
