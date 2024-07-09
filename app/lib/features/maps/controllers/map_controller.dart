import 'package:app/core/helper/sql_helper.dart';
import 'package:app/features/maps/models/map_pasien.dart';
import 'package:app/features/pasien/models/desa.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';

class MapGetxController extends GetxController {
  SQLHelper database = SQLHelper.instance;

  RxList<MapPasien> mappasien = <MapPasien>[].obs;

  // RxList all = <Pasien>[].obs;
  // RxList allDesa = <Desa>[].obs;
  // RxInt idDesa = 0.obs;

  // Future<void> getAll() async {
  //   Database db = await database.db;
  //   List<Map<String, dynamic>> data = await db.query("tbl_pasien");

  //   if (data.isNotEmpty) {
  //     all(Pasien.toJsonList(data));
  //     all.refresh();
  //   } else {
  //     all.clear();
  //     all.refresh();
  //   }
  // }

  Future<List<Desa>> getDesaID(int idDesa) async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query(
      "tbl_desa",
      where: 'id = ?',
      whereArgs: [idDesa],
    );

    return Desa.toJsonList(data);

    // if (data.isNotEmpty) {
    //   allDesa(Desa.toJsonList(data));
    //   allDesa.refresh();
    // } else {
    //   allDesa.clear();
    //   allDesa.refresh();
    // }
  }

  Future<void> getAll() async {
    Database db = await database.db;
    // List<MapPasien> mapPasien = [];
    List<Map<String, dynamic>> mapPasien = [];
    List<Map<String, dynamic>> data = await db.query("tbl_pasien");

    for (var el in data) {
      List<Map<String, dynamic>> dataDesa = await db
          .query("tbl_desa", where: 'desa = ?', whereArgs: [el['desa']]);

      for (var el2 in dataDesa) {
        // mapPasien.add(MapPasien(
        //   namaIbu: el['namaIbu'],
        //   desa: el['desa'],
        //   noHPNoWa: el['noHPNoWa'],
        //   lat: double.parse(el2['lat']),
        //   long: double.parse(el2['long']),
        // ));
        mapPasien.add({
          'namaIbu': el['namaIbu'],
          'desa': el['desa'],
          'noHPNoWa': el['noHPNoWa'],
          'lat': double.parse(el2['lat']),
          'long': double.parse(el2['long']),
        });
      }
    }
    // return mapPasien;

    // return List.generate(mapPasien.length, (i) {
    //   return MapPasien(
    //     namaIbu: mapPasien[i]['namaIbu'],
    //     desa: mapPasien[i]['desa'],
    //     noHPNoWa: mapPasien[i]['noHPNoWa'],
    //     lat: double.parse(mapPasien[i]['lat']),
    //     long: double.parse(mapPasien[i]['long']),
    //   );
    // });
    if (mapPasien.isNotEmpty) {
      mappasien(MapPasien.toJsonList(mapPasien));
      mappasien.refresh();
    } else {
      mappasien.clear();
      mappasien.refresh();
    }
  }

  @override
  void onInit() {
    getAll();
    super.onInit();
  }
}
