import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/util/auth_manager.dart';
import 'package:app/core/util/cache_manager.dart';
import 'package:app/features/pasien/models/pasien.dart';
import 'package:app/theme/theme.dart';
import 'package:app/widget/buttons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:get/get.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:sqflite/sqflite.dart';
import 'package:url_launcher/url_launcher.dart';

const myPosition = LatLng(-8.4113954, 116.1063447);

class MapsPage extends StatefulWidget {
  const MapsPage({super.key});

  @override
  State<MapsPage> createState() => _MapsPageState();
}

class _MapsPageState extends State<MapsPage> with CacheManager {
  final AuthenticationManager _authmanager = Get.put(AuthenticationManager());
  List<Marker> _markers = [];
  List listdesa = [];
  SQLHelper database = SQLHelper.instance;

  Future<List<Pasien>> _getMarker() async {
    print('user : ${_authmanager.getPuskesmasId()}');
    Database db = await database.db;

    late List<Map<String, dynamic>> maps;

    if (_authmanager.getRole() == 'Kader') {
      maps = await db.query(
        'tbl_pasien',
        where: 'desa_id=?',
        whereArgs: [_authmanager.getDesaId()],
      );
    } else if (_authmanager.getRole() == 'Puskesmas') {
      maps = await db.rawQuery('''SELECT * FROM tbl_pasien 
        JOIN tbl_desa ON tbl_pasien.desa_id = tbl_desa.id 
        WHERE tbl_desa.puskesmas_id = ? 
      ''', [_authmanager.getPuskesmasId()]);
      print('get Marker : ${_authmanager.getPuskesmasId()}');
      print('get : $maps');
    } else if (_authmanager.getRole() == 'Admin') {
      maps = await db.query(
        'tbl_pasien',
      );
    }

    // List<Map<String, dynamic>> maps = await db.query(
    //   'tbl_pasien',
    //   where: 'id=?',
    //   whereArgs: [_authmanager.getId()],
    // );
    // return List.generate(maps.length, (i) {
    //   return Pasien(
    //     id: maps[i]['id'],
    //     nama: maps[i]['nama'],
    //     desa_id: maps[i]['desa_id'],
    //     no_hp: maps[i]['no_hp'],
    //     lat: maps[i]['lat'],
    //     long: maps[i]['long'],
    //   );
    // });

    return List.generate(maps.length, (i) {
      return Pasien(
        id: maps[i]['id'],
        nama: maps[i]['nama'],
        desa_id: maps[i]['desa_id'],
        no_hp: maps[i]['no_hp'],
        lat: maps[i]['lat'],
        long: maps[i]['long'],
      );
    });
  }

  Future<List<Pasien>> getMarkerByResiko(String resiko) async {
    print('resiko : $resiko');
    final Database db = await database.db;

    // List<Map<String, dynamic>> maps = await db.rawQuery('''
    //   SELECT tbl_pasien.*
    //   FROM tbl_pasien
    //   JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
    //   JOIN tbl_periksa ON tbl_kehamilan.id = tbl_periksa.kehamilan_id
    //   WHERE tbl_periksa.tingkat_resiko = ?
    // ''', [resiko]);

    late List<Map<String, dynamic>> maps;

    if (_authmanager.getRole() == 'Kader') {
      maps = await db.rawQuery('''
      SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
      JOIN tbl_periksa ON tbl_kehamilan.id = tbl_periksa.kehamilan_id
      WHERE tbl_periksa.tingkat_resiko = ? AND tbl_periksa.desa_id = ?
    ''', [resiko, _authmanager.getDesaId()]);
    } else if (_authmanager.getRole() == 'Puskesmas') {
      maps = await db.rawQuery('''
      SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
      JOIN tbl_periksa ON tbl_kehamilan.id = tbl_periksa.kehamilan_id
      WHERE tbl_periksa.tingkat_resiko = ? AND tbl_periksa.puskesmas_id = ?
    ''', [resiko, _authmanager.getPuskesmasId()]);
      print(maps);
    } else if (_authmanager.getRole() == 'Admin') {
      maps = await db.query(
        'tbl_pasien',
      );
    }

    return List.generate(maps.length, (i) {
      return Pasien(
        id: maps[i]['id'],
        nama: maps[i]['nama'],
        desa_id: maps[i]['desa_id'],
        no_hp: maps[i]['no_hp'],
        lat: maps[i]['lat'],
        long: maps[i]['long'],
      );
    });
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

// belum bisa berfungsi
  Future<List<Map<String, dynamic>>> loadPeriksa(int idPasien) async {
    print('ID Pasien : $idPasien');
    Database db = await database.db;

    List<Map<String, dynamic>> mapsAll = await db.rawQuery('''
      SELECT * FROM tbl_periksa
      JOIN tbl_kehamilan ON tbl_periksa.kehamilan_id = tbl_kehamilan.id
      WHERE tbl_kehamilan.pasien_id = ? 
    ''', [idPasien]);

    return mapsAll;
  }

  void loadMarkers(String data) async {
    final List<Pasien> markers;
    if (data == 'All') {
      markers = await _getMarker();
    } else if (data == 'Resiko Rendah') {
      markers = await getMarkerByResiko('rendah');
    } else if (data == 'Resiko Tinggi') {
      markers = await getMarkerByResiko('tinggi');
    } else {
      markers = await _getMarker();
    }

    setState(() {
      _markers = markers
          .map((marker) {
            return Marker(
              point: LatLng(marker.lat!, marker.long!),
              child: GestureDetector(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: Text(marker.nama!),
                          content: Column(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              FutureBuilder(
                                future: loadDesa(marker.desa_id!),
                                builder: (context, snapshot) => Text(
                                    snapshot.hasData
                                        ? snapshot.data!.elementAt(0)
                                        : ''),
                              ),
                              // Text(aw loadDesa(marker.desa_id!)),
                              // Row(
                              //   children: [
                              //     Text(marker.no_hp ?? ''),
                              //   ],
                              // ),
                              const SizedBox(
                                height: 15,
                              ),
                              CustomFillButton(
                                color: purpleColor,
                                title: 'Whatsapp',
                                onPressed: () async {
                                  _openWhatsApp(marker.no_hp ?? '');
                                },
                              ),
                              const SizedBox(
                                height: 10,
                              ),
                              CustomFillButton(
                                color: purpleColor,
                                title: 'Google Map',
                                onPressed: () async {
                                  _openMap(marker.lat.toString(),
                                      marker.long.toString());
                                },
                              )
                            ],
                          ),
                        );
                      });
                },
                child: FutureBuilder(
                    future: loadPeriksa(marker.id!),
                    builder: (context, snapshot) {
                      if (snapshot.data != null) {
                        for (var element in snapshot.data!) {
                          print(
                              'tingkat resiko : ${element['tingkat_resiko']}');
                          // if (element['resiko_kehamilan'] == null) {
                          //   return const Icon(
                          //     Icons.location_on,
                          //     color: Colors.grey,
                          //     size: 40.0,
                          //   );
                          // }
                          if (element['tingkat_resiko'] == 'rendah') {
                            return const Icon(
                              Icons.location_on,
                              color: Colors.yellow,
                              size: 40.0,
                            );
                          }

                          // if (element['tingkat_resiko'] == 'rendah') {
                          // return Icon(
                          //   Icons.location_on,
                          //   color: element['tingkat_resiko'] == 'rendah'
                          //       ? Colors.yellow
                          //       : Colors.red,
                          //   size: 40.0,
                          // );
                          // }
                          if (element['tingkat_resiko'] == 'tinggi') {
                            return const Icon(
                              Icons.location_on,
                              color: Colors.red,
                              size: 40.0,
                            );
                          }
                        }
                      }

                      return const Icon(
                        Icons.location_on,
                        color: Colors.green,
                        size: 40.0,
                      );
                    }),
              ),
            );
          })
          .cast<Marker>()
          .toList();
    });
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    await launchUrl(launchUri);
  }

  Future<void> _openMap(String lat, String lng) async {
    Uri googleMapsUrl = Uri.parse("comgooglemaps://?center=$lat,$lng");
    Uri appleMapsUrl = Uri.parse("https://maps.apple.com/?q=$lat,$lng");

    if (await canLaunchUrl(googleMapsUrl)) {
      await launchUrl(googleMapsUrl);
    }
    if (await canLaunchUrl(appleMapsUrl)) {
      await launchUrl(appleMapsUrl);
    } else {
      throw "Couldn't launch URL";
    }
  }

  void _openWhatsApp(String nophone) async {
    Uri url = Uri.parse("https://wa.me/$nophone");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  void initState() {
    // getCurrentLocation();
    super.initState();
    loadMarkers('All');
  }

  String dropdownValue = 'All';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: const Text('Peta'),
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
      ),
      body: myPosition == null
          ? const CircularProgressIndicator()
          : FlutterMap(
              options: const MapOptions(
                initialCenter: LatLng(-8.345396, 116.096),
                initialZoom: 9.5,
              ),
              children: [
                TileLayer(
                  urlTemplate:
                      'https://api.mapbox.com/styles/v1/{id}/tiles/{z}/{x}/{y}?access_token={accessToken}',
                  additionalOptions: {
                    'accessToken': dotenv.get('MAPBOX_ACCESS_TOKEN'),
                    'id': 'mapbox/streets-v12',
                    // 'style':
                    //     'mapbox://styles/anapolo/cl1gia3ae001a14q4eahc8q55',
                  },
                ),
                MarkerLayer(markers: _markers),
                // RichAttributionWidget(
                //   attributions: [
                //     TextSourceAttribution(
                //       'OpenStreetMap contributors',
                //       onTap: () {},
                //     ),
                //   ],
                // ),
              ],
            ),
      floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      floatingActionButton: Container(
        width: 160,
        margin: const EdgeInsets.only(top: 100),
        padding: const EdgeInsets.only(left: 10, right: 10),
        color: lightBackgroundColor,
        child: Form(
          child: DropdownButtonFormField<String>(
            value: dropdownValue,
            onChanged: (String? newValue) {
              setState(() {
                dropdownValue = newValue!;
                loadMarkers(newValue);
              });
            },
            items: <String>[
              'All',
              'KRST',
              'KRT',
              'KRR',
              'Resiko Tinggi',
              'Resiko Rendah'
            ].map<DropdownMenuItem<String>>((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
