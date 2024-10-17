import 'dart:convert';

import 'package:app/core/config/api.dart';
import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/util/auth_manager.dart';
import 'package:app/core/util/cache_manager.dart';
import 'package:app/features/auth/services/sync_all.dart';
import 'package:app/features/home/model/pasien_response_model.dart';
import 'package:app/features/pasien/models/desa.dart';
import 'package:app/features/pasien/models/kader.dart';
import 'package:app/features/pasien/models/kecamatan.dart';
import 'package:app/features/pasien/models/pasien.dart';
import 'package:app/features/pasien/models/puskesmas.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/services/pasien_service.dart';
import 'package:app/services/user_service.dart';
import 'package:app/theme/result_item.dart';
import 'package:app/theme/snackbar.dart';
import 'package:app/widget/myappbar.dart';
import 'package:app/theme/extention.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:intl/intl.dart';
import 'package:sqflite/sqflite.dart';
import '../../theme/light_color.dart';
import '../../theme/text_styles.dart';
import '../../theme/theme.dart';

class HomePage extends StatefulWidget with CacheManager {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final AuthenticationManager _authmanager = Get.put(AuthenticationManager());

  // late List<PasienModel> pasienDataList;
  SQLHelper database = SQLHelper.instance;

  RxBool isLoading = false.obs;

  RxList allPasien = <Pasien>[].obs;

  RxList ancHariIni = <Pasien>[].obs;

  final List<MenuData> menu = [
    MenuData(1, Icons.people_alt_outlined, 'Pasien'),
    MenuData(2, Icons.map, 'Map'),

    // MenuData(3, Icons.medical_services, 'Pemeriksaan'),
    // MenuData(4, Icons.logout, 'Logout')
  ];

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  late final UserService _userService;
  late final PasienService _pasienService;
  List<Data>? pasienData = [];

  SyncAll getData = SyncAll();

  @override
  void initState() {
    _userService = Get.put(UserService());
    _pasienService = Get.put(PasienService());
    countHpl();
    refreshPasien();
    super.initState();
  }

  Future refreshPasien() async {
    SyncAll sa = SyncAll();
    await sa.savePasienToSQLite(await sa.fetchPasienFromServer());
  }

  Future<void> getUser() async {
    final response = await _userService.fetchUser();

    if (response != null) {
      response.email;
    } else {}
  }

  Future<void> getPasien() async {
    final response = await _pasienService.fetchPasien();

    if (response != null) {
    } else {}
  }

  // @override
  Widget _header() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text("Hello,", style: TextStyles.title.subTitleColor),
        Text("${_authmanager.getNama()}", style: TextStyles.h2Style),
      ],
    ).p16;
  }

  Widget _searchField(BuildContext context) {
    return Container(
      height: 55,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      width: MediaQuery.of(context).size.width,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.all(Radius.circular(13)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: LightColor.grey.withOpacity(.3),
            blurRadius: 15,
            offset: const Offset(5, 5),
          )
        ],
      ),
      child: TextField(
        decoration: InputDecoration(
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          border: InputBorder.none,
          hintText: "Search",
          hintStyle: TextStyles.body.subTitleColor,
          suffixIcon: SizedBox(
              width: 50,
              child: const Icon(Icons.search, color: LightColor.purple)
                  .alignCenter
                  .ripple(() {}, borderRadius: BorderRadius.circular(13))),
        ),
      ),
    );
  }

  Widget _category(BuildContext context) {
    return Column(
      children: <Widget>[
        Padding(
          padding:
              const EdgeInsets.only(top: 8, right: 16, left: 16, bottom: 4),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text("Informasi", style: TextStyles.title.bold),
              Text(
                "See All",
                style: TextStyles.titleNormal
                    .copyWith(color: Theme.of(context).primaryColor),
              ).p(8).ripple(() {})
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.all(5.0),
          height: 260,
          child: GridView.count(
            primary: false,
            crossAxisCount: 2,
            mainAxisSpacing: 1,
            childAspectRatio: 4 / 2.4,
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 5),
            children: [
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.INFO, arguments: 'Sangat Tinggi');
                },
                child: FutureBuilder(
                  future: countInformasi(tingkatResiko: 'Sangat Tinggi'),
                  builder: (context, snapshot) => _infoCard(
                      context,
                      "Resiko Sangat Tinggi",
                      "${snapshot.data} pasien",
                      Icons.dangerous,
                      color: LightColor.redPastel,
                      lightColor: LightColor.red),
                ),
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.INFO, arguments: 'Tinggi');
                },
                child: FutureBuilder(
                  future: countInformasi(tingkatResiko: 'Tinggi'),
                  builder: (context, snapshot) => _infoCard(context,
                      "Resiko Tinggi", "${snapshot.data} pasien", Icons.warning,
                      color: LightColor.yellowPastel,
                      lightColor: LightColor.yellow),
                ),
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.INFO, arguments: 'Rendah');
                },
                child: FutureBuilder(
                  future: countInformasi(tingkatResiko: 'Rendah'),
                  builder: (context, snapshot) => _infoCard(context, "Normal",
                      "${snapshot.data} pasien", Icons.check_circle,
                      color: LightColor.greenPastel,
                      lightColor: LightColor.greenBorder),
                ),
              ),
              InkWell(
                onTap: () {
                  Get.toNamed(Routes.INFO, arguments: 'HPL');
                },
                child: FutureBuilder(
                  future: countHpl(),
                  builder: (context, snapshot) => _infoCard(context, "HPL",
                      "${snapshot.data} pasien", Icons.notifications,
                      color: LightColor.bluePastel,
                      lightColor: LightColor.blueBorder),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _categoryCard(BuildContext context, String title, String subtitle,
      {required Color color, required Color lightColor}) {
    TextStyle titleStyle = TextStyles.title.bold.white;
    TextStyle subtitleStyle = TextStyles.body.bold.white;
    if (AppTheme.fullWidth(context) < 392) {
      titleStyle = TextStyles.body.bold.white;
      subtitleStyle = TextStyles.bodySm.bold.white;
    }
    return AspectRatio(
      aspectRatio: 6 / 8,
      child: Container(
        height: 280,
        width: AppTheme.fullWidth(context) * .3,
        margin: const EdgeInsets.only(left: 10, right: 10, bottom: 20, top: 10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          boxShadow: <BoxShadow>[
            BoxShadow(
              offset: const Offset(4, 4),
              blurRadius: 10,
              color: lightColor.withOpacity(.8),
            )
          ],
        ),
        child: ClipRRect(
          borderRadius: const BorderRadius.all(Radius.circular(20)),
          child: Container(
            child: Stack(
              children: <Widget>[
                Positioned(
                  top: -20,
                  left: -20,
                  child: CircleAvatar(
                    backgroundColor: lightColor,
                    radius: 60,
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Flexible(
                      flex: 1,
                      child: Text(title, style: titleStyle).hP8,
                    ),
                    Flexible(
                      child: Text(
                        subtitle,
                        style: subtitleStyle,
                      ).hP8,
                    ),
                  ],
                ).p16
              ],
            ),
          ),
        ).ripple(() {},
            borderRadius: const BorderRadius.all(Radius.circular(20))),
      ),
    );
  }

  Widget _inCard(
      BuildContext context, String title, String subtitle, IconData iconData,
      {required Color color, required Color lightColor}) {
    return Container(
      color: LightColor.background,
      margin: const EdgeInsets.all(4.0),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                iconData,
                color: color,
                size: 36,
              ),
              const SizedBox(
                width: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: color),
                  ),
                  Text(subtitle),
                ],
              )
            ],
          ),
          Container(
            color: color,
            height: 2.0,
          )
        ],
      ),
    );
  }

  Widget _infoCard(
      BuildContext context, String title, String subtitle, IconData iconData,
      {required Color color, required Color lightColor}) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Card(
        color: color,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(0.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: FittedBox(
                      child: Container(
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        child: Text(
                          title,
                          overflow: TextOverflow.clip,
                          softWrap: false,
                          maxLines: 3,
                          style: TextStyle(
                              color: lightColor,
                              fontSize: 15,
                              fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(30),
                            bottomLeft: Radius.circular(30),
                            bottomRight: Radius.circular(30)),
                        color: Color.fromRGBO(255, 255, 255, 0.38)),
                    child: Icon(
                      iconData,
                      color: lightColor,
                      size: 30,
                    ),
                  )
                ],
              ),
              // Container(
              //     alignment: Alignment.center,
              //     padding: const EdgeInsets.only(bottom: 10),
              //     child: Text(
              //       subtitle,
              //       style: TextStyle(
              //         fontSize: 27,
              //         color: lightColor,
              //       ),
              //     )),
              Text(subtitle,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall!
                      .copyWith(color: lightColor)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _pasiensList(BuildContext context) {
    return SliverList(
      delegate: SliverChildListDelegate(
        [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text("Menu", style: TextStyles.title.bold),

              IconButton(
                  icon: Icon(
                    Icons.sort,
                    color: Theme.of(context).primaryColor,
                  ),
                  onPressed: () {})
              // .p(12).ripple(() {}, borderRadius: BorderRadius.all(Radius.circular(20))),
            ],
          ).hP16,
          menuList(context),
          getpasienWidgetList(context)
        ],
      ),
    );
  }

  Widget getpasienWidgetList(BuildContext context) {
    // return Column(
    //     children: pasienDataList.map((x) {
    //   return _pasienTile(context, x);
    // }).toList());
    return Container(
      margin: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: LightColor.grey, width: 1.0),
        color: Colors.white,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(10.0),
            child: Text(
              "Kunjungan ANC Hari ini",
              style: TextStyles.title.bold,
            ),
          ),
          const Divider(
            thickness: 1.0,
            height: 1.0,
            color: LightColor.grey,
          ),
          FutureBuilder(
            future: kunjunganANChariIni(),
            builder: (ctx, snapshot) => Obx(
              () => (ancHariIni.isEmpty)
                  ? const Padding(
                      padding: EdgeInsets.all(10.0),
                      child: Center(
                        child: Text("Tidak ada kunjungan hari ini"),
                      ),
                    )
                  : ListView.separated(
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemCount: ancHariIni.length,
                      itemBuilder: (ctx, index) {
                        Pasien pasien = ancHariIni[index];
                        return ListTile(
                          tileColor: LightColor.extraLightBlue,
                          leading: Container(
                            width: 46,
                            height: 46,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                image: DecorationImage(
                                    image: pasien.image != null
                                        ? MemoryImage(pasien.image!)
                                        : const AssetImage(
                                                'assets/images/profile.png')
                                            as ImageProvider)),
                          ),
                          title: Text('${pasien.nama}'),
                          subtitle: Text('${pasien.no_hp}'),
                          // phone: '${pasien.noHPNoWa}',
                          onTap: () {
                            Get.toNamed(Routes.PEMERIKSAAN);
                          },
                        );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return const Divider(
                          thickness: 1.0,
                          height: 1.0,
                          color: LightColor.grey,
                        );
                      },
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _pasienTile(BuildContext context, Pasien pasien) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.all(Radius.circular(20)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            offset: const Offset(4, 4),
            blurRadius: 10,
            color: LightColor.grey.withOpacity(.2),
          ),
          BoxShadow(
            offset: const Offset(-3, 0),
            blurRadius: 15,
            color: LightColor.grey.withOpacity(.1),
          )
        ],
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
        child: ListTile(
          contentPadding: const EdgeInsets.all(0),
          leading: ClipRRect(
            borderRadius: const BorderRadius.all(Radius.circular(13)),
            child: Container(
              height: 55,
              width: 55,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15),
                color: Colors.white, //randomColor(),
              ),
              child: Image.asset(
                'assets/images/profile.png',
                height: 50,
                width: 50,
                fit: BoxFit.contain,
              ),
            ),
          ),
          title: Text(pasien.nama!, style: TextStyles.title.bold),
          subtitle: Text(
            pasien.no_hp!,
            style: TextStyles.bodySm.subTitleColor.bold,
          ),
          trailing: Icon(
            Icons.health_and_safety,
            size: 30,
            color: Theme.of(context).primaryColor,
          ),
        ),
      ).ripple(() {
        // Navigator.pushNamed(context, "/DetailPage", arguments: model);
      }, borderRadius: const BorderRadius.all(Radius.circular(20))),
    );
  }

  Widget menuList(BuildContext context) {
    return Scrollbar(
      thickness: 3,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const BouncingScrollPhysics(),
                  itemCount: menu.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      childAspectRatio: 1.2,
                      crossAxisCount: 2,
                      crossAxisSpacing: 12.0,
                      mainAxisSpacing: 12.0),
                  itemBuilder: (BuildContext context, int index) {
                    return Card(
                      shadowColor: Colors.transparent,
                      elevation: 1.5,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.0)),
                      child: InkWell(
                        onTap: () {
                          if (menu[index].id == 1) {
                            Get.toNamed(Routes.PASIEN);
                          } else {
                            Get.toNamed(Routes.MAP);
                          }
                        },
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: <Widget>[
                            Icon(
                              menu[index].icon,
                              size: 50,
                              color: Colors.pink,
                            ),
                            const SizedBox(height: 20),
                            Text(
                              menu[index].title,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                  fontSize: 16,
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      appBar: const MyAppbar(),
      // backgroundColor: Theme.of(context).backgroundColor,
      body: CustomScrollView(
        slivers: <Widget>[
          SliverList(
            delegate: SliverChildListDelegate(
              [
                _header(),
                // _searchField(),
                _category(context),
              ],
            ),
          ),

          _pasiensList(context)

          // menuList()
        ],
      ),
    );
  }

  dialogOption(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        padding: const EdgeInsets.all(30),
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: lightBackgroundColor,
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Data Pasien',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: semiBold,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              FutureBuilder(
                future: getAllPasien(),
                builder: (ctx, snapshot) => Obx(
                  () => (allPasien.isEmpty)
                      ? const Center(
                          child: Text("Tidak ada data"),
                        )
                      : GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  mainAxisSpacing: 17,
                                  crossAxisSpacing: 17,
                                  crossAxisCount: 2,
                                  childAspectRatio: 1 / 1.2),
                          scrollDirection: Axis.vertical,
                          shrinkWrap: true,
                          itemCount: allPasien.length,
                          itemBuilder: (ctx, index) {
                            Pasien pasien = allPasien[index];
                            return ResultItemFormPemantauan(
                              widgetImage: pasien.image != null
                                  ? MemoryImage(pasien.image!)
                                  : const AssetImage(
                                          'assets/images/profile.png')
                                      as ImageProvider,
                              name: '${pasien.nama}',
                              // phone: '${pasien.noHPNoWa}',
                              onTap: () {
                                Get.toNamed(Routes.KEHAMILAN);
                              },
                            );
                          },
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void loadData(BuildContext context) async {
    Get.back();
    CustomSnackBar.showLoaderDialog(context, 'Load');
    await saveKecamatanToSQLite(context, await fetchKecamatanFromServer());
    await saveDesaToSQLite(context, await fetchDesaFromServer());
    await saveKaderToSQLite(context, await fetchKaderFromServer());
    await savePuskesmasToSQLite(context, await fetchPuskesmasFromServer());
    await savePasienToSQLite(context, await fetchPasienFromServer());

    isLoading.value = false;
    CustomSnackBar.showToast(context, "Load data berhasil");
    Get.back();
  }

  Future<int> countInformasi({String? tingkatResiko}) async {
    Database db = await database.db;
    late List<Map<String, dynamic>> maps;
    // SELECT * FROM tbl_periksa WHERE resiko_kspr = ? AND puskesmas_id = ?

    if (_authmanager.getRole() == 'Kader') {
      // maps = await db.rawQuery(
      //   '''SELECT count(resiko_kspr) FROM tbl_periksa
      //   JOIN tbl_kader ON tbl_periksa.kader_id = tbl_kader.id
      //   WHERE tbl_periksa.resiko_kspr = ? AND tbl_kader.desa_id = ?
      // ''',
      //   // [tingkatResiko, _authmanager.getDesaId()],
      //   [tingkatResiko, _authmanager.getDesaId()],
      // );
      maps = await db.rawQuery(
        '''SELECT DISTINCT COUNT(*) FROM tbl_kehamilan
        JOIN tbl_pasien ON tbl_kehamilan.pasien_id = tbl_pasien.id
        WHERE tbl_kehamilan.resiko_kspr = ?
        AND tbl_kehamilan.abortus = false
        AND tbl_kehamilan.lahir = false
        AND tbl_pasien.desa_id = ? ''',
        [tingkatResiko, _authmanager.getDesaId()],
      );
      // print('puskesmas : ${_authmanager.getPuskesmasId()}');
      // print('desa : ${_authmanager.getDesaId()}');
      // print('resiko : $tingkatResiko');
    } else if (_authmanager.getRole() == 'Puskesmas') {
      maps = await db.rawQuery(
        '''SELECT DISTINCT COUNT(*) FROM tbl_kehamilan 
        JOIN tbl_pasien ON tbl_kehamilan.pasien_id = tbl_pasien.id 
        JOIN tbl_desa ON tbl_pasien.desa_id = tbl_desa.id 
        WHERE tbl_kehamilan.resiko_kspr = ?
        AND tbl_kehamilan.abortus = false
        AND tbl_kehamilan.lahir = false
        AND tbl_desa.puskesmas_id = ?''',
        [tingkatResiko, _authmanager.getPuskesmasId()],
      );

      print(maps);
    }
    // else if (_authmanager.getRole() == 'Admin') {
    //   maps = await db.rawQuery(
    //     '''SELECT * FROM tbl_periksa
    //     JOIN tbl_kader ON tbl_periksa.kader_id = tbl_kader.id
    //     WHERE tbl_periksa.resiko_kspr = ?
    //   ''',
    //     [tingkatResiko],
    //   );
    // }

    print(maps);

    return Sqflite.firstIntValue(maps) ?? 0;
  }

  Future<int> countHpl() async {
    DateTime now = DateTime.now();
    String tahun = DateFormat('yyyy').format(now);
    String bulan = DateFormat('MM').format(now);
    print(tahun);
    print(bulan);

    Database db = await database.db;
    late List<Map<String, dynamic>> maps;

    if (_authmanager.getRole() == 'Kader') {
      maps = await db.rawQuery(
        '''SELECT COUNT(*) FROM tbl_kehamilan 
        JOIN tbl_pasien ON tbl_kehamilan.pasien_id= tbl_pasien.id 
        WHERE strftime('%m', tbl_kehamilan.hpl) = ? 
        AND strftime('%Y', tbl_kehamilan.hpl) = ? 
        AND tbl_pasien.desa_id = ?''',
        [bulan, tahun, _authmanager.getDesaId()],
      );
    } else if (_authmanager.getRole() == 'Puskesmas') {
      maps = await db.rawQuery(
        '''SSELECT COUNT(*) FROM tbl_kehamilan
        JOIN tbl_pasien ON tbl_kehamilan.pasien_id= tbl_pasien.id
        WHERE strftime('%m', tbl_kehamilan.hpl) = ?
        AND strftime('%Y', tbl_kehamilan.hpl) = ?
        AND  tbl_pasien.desa_id = ?''',
        [bulan, tahun, _authmanager.getDesaId()],
      );
    }

    print(maps);

    return Sqflite.firstIntValue(maps) ?? 0;
  }

  Future kunjunganANChariIni() async {
    Database db = await database.db;

    DateTime now = DateTime.now();
    String today = DateFormat('yyyy-MM-dd').format(now);
    // String today = '2023-12-15';

    late List<Map<String, dynamic>> anc;

    if (_authmanager.getRole() == 'Kader') {
      anc = await db.rawQuery(
        '''
      SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
      JOIN tbl_periksa ON tbl_kehamilan.id = tbl_periksa.kehamilan_id
      JOIN tbl_kader ON tbl_periksa.kader_id = tbl_kader.id
      WHERE tbl_periksa.tanggal_anc_selanjutnya = ? AND tbl_kader.desa_id = ?
    ''',
        [today, _authmanager.getDesaId()],
      );
    } else if (_authmanager.getRole() == 'Puskesmas') {
      anc = await db.rawQuery(
        '''
      SELECT tbl_pasien.*
      FROM tbl_pasien
      JOIN tbl_kehamilan ON tbl_pasien.id = tbl_kehamilan.pasien_id
      JOIN tbl_periksa ON tbl_kehamilan.id = tbl_periksa.kehamilan_id
      WHERE tbl_periksa.tanggal_anc_selanjutnya = ? AND tbl_periksa.puskesmas_id = ?
    ''',
        [today, _authmanager.getPuskesmasId()],
      );
    } else if (_authmanager.getRole() == 'Admin') {}

    if (anc.isNotEmpty) {
      ancHariIni(Pasien.toJsonList(anc));
      ancHariIni.refresh();
    } else {
      ancHariIni.clear();
      ancHariIni.refresh();
    }
  }

  Future getAllPasien() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_pasien");

    if (data.isNotEmpty) {
      allPasien(Pasien.toJsonList(data));
      allPasien.refresh();
    } else {
      allPasien.clear();
      allPasien.refresh();
    }
  }

// TODO SERVER TO SQLITE - KECAMATAN
  Future<List<Kecamatan>> fetchKecamatanFromServer() async {
    isLoading.value = true;
    final url = Uri.parse(Api.kecamatan);

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body)['data'];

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

  Future<void> saveKecamatanToSQLite(
      BuildContext context, List<Kecamatan> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_kecamatan');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_kecamatan', item.toJson());
      }
    });
  }

  // -----------------------------------------------------------------------------------------
  Future<List<Desa>> fetchDesaFromServer() async {
    final url = Uri.parse(Api.desa);

    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final List<dynamic> jsonData = jsonDecode(response.body)['data'];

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

  Future<void> saveDesaToSQLite(BuildContext context, List<Desa> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_desa');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_desa', item.toJson());
      }
    });
  }

  // TODO SERVER TO SQLITE - PASIEN
  Future<List<Pasien>> fetchPasienFromServer() async {
    final url = Uri.parse(Api.pasien);
    final token = widget.getToken();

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

        return List.generate(jsonData.length, (i) {
          return Pasien(
            id: jsonData[i]['id'],
            nama: jsonData[i]['nama'],
            nik: jsonData[i]['nik'],
            no_kk: jsonData[i]['no_kk'],
            no_hp: jsonData[i]['no_hp'],
            no_hp_suami: jsonData[i]['no_hp_suami'],
            nama_suami: jsonData[i]['nama_suami'],
            alamat: jsonData[i]['alamat'],
            tanggal_lahir: jsonData[i]['tanggal_lahir'],
            desa_id: jsonData[i]['desa_id'],
            lat: jsonData[i]['lat'],
            long: jsonData[i]['long'],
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

  Future<void> savePasienToSQLite(
      BuildContext context, List<Pasien> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_pasien');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_pasien', item.toJson());
      }
    });
  }

  // TODO SERVER TO SQLITE - KADER
  Future<List<Kader>> fetchKaderFromServer() async {
    final url = Uri.parse(Api.kader);
    final token = widget.getToken();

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

  Future<void> saveKaderToSQLite(BuildContext context, List<Kader> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_kader');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_kader', item.toJson());
      }
    });
  }

  // TODO SERVER TO SQLITE - PUSKESMAS
  Future<List<Puskesmas>> fetchPuskesmasFromServer() async {
    final url = Uri.parse(Api.puskesmas);
    final token = widget.getToken();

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

  Future<void> savePuskesmasToSQLite(
      BuildContext context, List<Puskesmas> data) async {
    Database db = await database.db;
    await db.transaction((txn) async {
      // Hapus data yang ada
      await txn.delete('tbl_puskesmas');

      // Masukkan data baru
      for (var item in data) {
        await txn.insert('tbl_puskesmas', item.toJson());
      }
    });
  }

  // -----------------------------------------------------------------------------------------
  Future<List<Pasien>> pasienSQLiteToServer() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query("tbl_pasien");
    return Pasien.toJsonList(data);
  }

  Future<void> savePasienToServer(
      BuildContext context, List<Pasien> data) async {
    isLoading.value = true;

    final baseURL = Uri.parse(Api.pasien);
    final token = widget.getToken();
    final List<dynamic> jsonDataList =
        data.map((item) => item.toJsonForServer()).toList();

    try {
      final responsePasien = await http.get(
        baseURL,
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      final List<dynamic> jsonDataPasien =
          jsonDecode(responsePasien.body)['data'];

      final List<dynamic> dataAll = [];

      for (var item in jsonDataList) {
        bool dataExists =
            jsonDataPasien.any((localItem) => localItem['nik'] == item['nik']);

        if (dataExists) {
          // update
          // print(item['nama']);
        } else {
          dataAll.add(item);
        }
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
          }),
        );

        if (response.statusCode == 200) {
          print('Data berhasil terkirim ke server.');
          CustomSnackBar.showToast(context, "Sync data berhasil");
          isLoading.value = false;
        } else if (response.statusCode == 422) {
          print('Kesalahan validasi: ${response.body}');
          CustomSnackBar.showToast(context, "Data yang di Sync tidak ada");
          isLoading.value = false;
        } else {
          throw Exception('Failed to load data from server');
        }
      }

      Get.back();
    } catch (e) {
      throw Exception('Jaringan Error : $e');
    }
  }
}

class MenuData {
  MenuData(this.id, this.icon, this.title);
  final int id;
  final IconData icon;
  final String title;
}
