import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/features/kehamilan/controllers/kehamilan_controller.dart';
import 'package:app/features/kehamilan/models/kehamilan.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/result_item.dart';
import 'package:app/theme/snackbar.dart';
import 'package:app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';

class KehamilanPage extends GetView<KehamilanController> {
  const KehamilanPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getLahir();
    controller.getAbortus();
    controller.getCountData();
    return WillPopScope(
      onWillPop: () async {
        Get.toNamed(Routes.PASIEN);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('KEHAMILAN'),
          actions: [
            // IconButton(
            //   icon: const Icon(Icons.cloud_download),
            //   onPressed: () async {
            //     showLoaderDialog(context, 'Load');
            //     await controller.saveKehamilanToSQLite(
            //         await controller.fetchKehamilanFromServer());

            //     controller.isLoading.value = false;
            //     CustomSnackBar.showToast(context, "Load data berhasil");

            //     Get.back();
            //   },
            // ),
            IconButton(
              icon: const Icon(Icons.cloud_sync),
              onPressed: () async {
                CustomSnackBar.showConfirmationDialog(
                    context, 'Sync semua data?', () async {
                  await controller.saveKehamilanToServer(context);
                  controller.isLoading.value = false;
                  CustomSnackBar.showToast(context, "Sync data berhasil");

                  Get.back();
                });
              },
            ),
          ],
        ),

        floatingActionButton: Obx(
          () {
            return Visibility(
              // visible: controller.lahir.value != true ? true : false,
              visible: controller.lahir.value != true &&
                      controller.abortus.value != true
                  ? true
                  : false,
              // lahir = true / abortus = true -> button active

              child: FloatingActionButton(
                onPressed: () async {
                  if (controller.dataCount.value > 0) {
                    CustomSnackBar.showToast(
                        context, "Tidak bisa tambah kehamilan");
                  } else {
                    Get.toNamed(Routes.KEHAMILANINPUT);
                  }
                },
                backgroundColor: (controller.dataCount.value) > 0
                    ? Colors.grey
                    : Colors.blue,
                foregroundColor: Colors.white,
                child: const Icon(Icons.add),
              ),
            );
          },
        ),

        // floatingActionButton: FutureBuilder(
        //   future: controller.getAbortusDanLahir(),
        //   builder: (context, snapshot) {
        //     return snapshot.data == '0'
        //         ? FloatingActionButton(
        //             onPressed: () {
        //               Get.toNamed(Routes.KEHAMILANINPUT);
        //             },
        //             backgroundColor: purpleColor,
        //             child: const Icon(Icons.add),
        //           )
        //         : Container();
        //   },
        // ),
        body: buildResult(),
      ),
    );
  }

  hariKehamilan(String hpl) {
    // Tanggal HPL yang diberikan
    DateTime hplDate = DateTime.parse(hpl);
    // Mendapatkan tanggal hari ini
    DateTime now = DateTime.now();
    // Menghitung durasi antara hari sekarang dan HPL
    Duration duration = hplDate.difference(now);
    // Menampilkan urutan mundur berdasarkan hari
    if (duration.inDays > 0) {
      // int months = duration.inDays ~/ 30;
      // int weeks = (duration.inDays % 30) ~/ 7;
      // int days = duration.inDays % 7;
      // int hours = duration.inHours % 24;
      // int minutes = duration.inMinutes % 60;
      // int seconds = duration.inSeconds % 60;

      return ('${duration.inDays} hari lagi');
    } else if (duration.inDays < 0) {
      return ('Telah melewati HPL sebanyak ${duration.inDays.abs()} hari');
    } else {
      return ('Hari ini adalah HPL');
    }
  }

  Widget buildResult() {
    return FutureBuilder(
        future: controller.getAll(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return Container(
            margin:
                const EdgeInsets.only(left: 25, right: 25, bottom: 10, top: 10),
            child: Obx(
              () => (controller.all.isEmpty)
                  ? const Center(
                      child: Text("Tidak ada data"),
                    )
                  : SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const SizedBox(
                            height: 25,
                          ),
                          Center(
                            child: Container(
                              height: 25,
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.blue,
                              ),
                              child: FutureBuilder(
                                future: PrefPasien.readNamaIbu(),
                                builder: (context, snapshot) => Text(
                                  "${snapshot.data}",
                                  style: blackTextStyle.copyWith(
                                    fontSize: 15,
                                    color: whiteColor,
                                    fontWeight: light,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 15,
                          ),
                          ListView.builder(
                            physics: const BouncingScrollPhysics(),
                            scrollDirection: Axis.vertical,
                            shrinkWrap: true,
                            itemCount: controller.all.length,
                            itemBuilder: (context, index) {
                              Kehamilan k = controller.all[index];

                              return ResultListExpenable(
                                widget: ExpansionTile(
                                  textColor: Colors.white,
                                  collapsedTextColor: Colors.white,
                                  leading: Container(
                                    width: 50,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      border: Border.all(width: 2),
                                      shape: BoxShape.circle,
                                      color: Colors.blue,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: <Widget>[
                                        Text('${k.kehamilan}'),
                                      ],
                                    ),
                                  ),
                                  title: Text(
                                    'Usia ${k.usia_ibu} tahun',
                                    style: blackTextStyle.copyWith(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  subtitle: Text(
                                    '${hariKehamilan(k.hpl)}',
                                    style: blackTextStyle.copyWith(
                                      fontSize: 11,
                                      fontWeight: medium,
                                    ),
                                  ),
                                  shape: const Border(
                                    bottom: BorderSide.none,
                                    top: BorderSide.none,
                                  ),
                                  children: [
                                    ResultKehamilan(
                                      hpht: k.hpht.toString(),
                                      hpl: k.hpl.toString(),
                                      riwayat_komplikasi_persalinan: k
                                          .riwayat_komplikasi_persalinan
                                          .toString(),
                                      riwayat_penyakit:
                                          k.riwayat_penyakit.toString(),
                                      riwayat_penyakit_keluarga: k
                                          .riwayat_penyakit_keluarga
                                          .toString(),
                                      riwayat_perilaku_resiko:
                                          k.riwayat_perilaku_resiko.toString(),
                                      bb_sebelum_hamil:
                                          k.bb_sebelum_hamil.toString(),
                                      tb: k.tb.toString(),
                                      imt: k.imt.toString(),
                                      persalinan: k.persalinan.toString(),
                                      kehamilan: k.kehamilan.toString(),
                                      keguguran: k.keguguran.toString(),
                                      anak_hidup: k.anak_hidup.toString(),
                                      jarak_kehamilan:
                                          k.jarak_kehamilan.toString(),
                                      jarak_kehamilan_bulan:
                                          k.jarak_kehamilan_bulan != null
                                              ? k.jarak_kehamilan_bulan
                                                  .toString()
                                              : '0',
                                      riwayat_persalinan:
                                          k.riwayat_persalinan ?? 'Tidak Ada',
                                      onTap: () {
                                        // showOptionDialog(context, k);
                                        Get.toNamed(Routes.KEHAMILANINPUT,
                                            arguments: k);
                                      },
                                      statusAbortus: controller.abortus.value,
                                      abortus: controller.abortus.value == true
                                          ? false
                                          : true,
                                      lahir: controller.lahir.value == true
                                          ? false
                                          : true,
                                      onTap_abortus: () async {
                                        showAlertDialog(
                                            context, 'ABORTUS', k.id!);
                                      },
                                      onTap_lahir: () async {
                                        showAlertDialog(
                                            context, 'LAHIR', k.id!);
                                      },
                                    )
                                  ],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
            ),
          );
        });
  }

  // showOptionDialog(BuildContext context, Kehamilan k) {
  //   Widget optionOne = SimpleDialogOption(
  //     child: const Text('Ubah'),
  //     onPressed: () {
  //       Get.toNamed(Routes.KEHAMILANINPUT, arguments: k);
  //     },
  //   );
  // Widget optionTwo = SimpleDialogOption(
  //   child: const Text('Hapus'),
  //   onPressed: () async {
  //     controller.delete(k.id!);
  //     Navigator.of(context).pop();
  //   },
  // );

  //   SimpleDialog dialog = SimpleDialog(
  //     title: const Text('Pilihan'),
  //     children: <Widget>[
  //       optionOne,
  //       // optionTwo,
  //     ],
  //   );

  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return dialog;
  //     },
  //   );
  // }

  showAlertDialog(BuildContext context, String text, int idKehaimlan) {
    Widget cancelButton = TextButton(
      child: const Text("Batal"),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );
    Widget continueButton = TextButton(
      child: const Text("Iya"),
      onPressed: () async {
        if (text == 'ABORTUS') {
          await controller.updateAbortus(idKehaimlan);
          CustomSnackBar.showToast(context, "Abortus berhasil diubah");
        } else {
          await controller.updateLahir(idKehaimlan);
          CustomSnackBar.showToast(context, "Lahir berhasil diubah");
        }
        Get.back();
      },
    );

    AlertDialog alert = AlertDialog(
      title: const Text("Konfirmasi"),
      content: Text(
          'Anda yakin ingin menuju merubah status kehamilan menjadi $text ?'),
      actions: [
        cancelButton,
        continueButton,
      ],
    );
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }

  showLoaderDialog(BuildContext context, String text) {
    AlertDialog alert = AlertDialog(
      content: Row(
        children: [
          const CircularProgressIndicator(),
          Container(
              margin: const EdgeInsets.only(left: 7),
              child: Text("$text data...")),
        ],
      ),
    );

    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (BuildContext context) {
        return alert;
      },
    );
  }
}
