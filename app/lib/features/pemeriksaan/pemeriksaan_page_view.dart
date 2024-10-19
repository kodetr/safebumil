import 'package:app/core/shared/pref_pemeriksaan.dart';
import 'package:app/features/pemeriksaan/controllers/pemeriksaan_controller.dart';
import 'package:app/features/pemeriksaan/models/periksa.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/result_item.dart';
import 'package:app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PemeriksaanPageView extends GetView<PemeriksaanController> {
  const PemeriksaanPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.toNamed(Routes.PEMERIKSAAN);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('PEMERIKSAAN VIEW'),
        ),
        body: buildBody(),
      ),
    );
  }

  Widget buildBody() {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Column(
        children: [
          const SizedBox(
            height: 30,
          ),
          Center(
            child: Container(
              height: 25,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Colors.blue,
              ),
              child: FutureBuilder(
                future: controller.getNamaPemeriksa(),
                builder: (context, snapshot) => Text(
                  '${snapshot.data}',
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
            height: 30,
          ),
          FutureBuilder(
              future: controller.getTingkatResiko('rendah'),
              builder: (context, snapshot) {
                return snapshot.data != null
                    ? buildResultKSPRRendah('rendah')
                    : Container();
              }),
          FutureBuilder(
              future: controller.getTingkatResiko('tinggi'),
              builder: (context, snapshot) {
                return snapshot.data != null
                    ? buildResultKSPRTinggi('tinggi')
                    : Container();
              }),
        ],
      ),
    );
  }

  Widget buildResultKSPRRendah(String tingkatResiko) {
    return FutureBuilder(
        future: controller.getAllPeriksaRendah(tingkatResiko),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return Container(
            margin: const EdgeInsets.all(25),
            child: Obx(
              () => (controller.allPeriksaRendah.isEmpty)
                  ? const Center(
                      child: Text("Tidak ada data"),
                    )
                  : SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Rendah
                          //Tinggi
                          //Sangat Tinggi

                          Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            height: 25,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.green[800],
                            ),
                            child: Text(
                              tingkatResiko,
                              style: blackTextStyle.copyWith(
                                fontSize: 15,
                                color: whiteColor,
                                fontWeight: light,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              scrollDirection: Axis.vertical,
                              shrinkWrap: true,
                              itemCount: controller.allPeriksaRendah.length,
                              itemBuilder: (context, index) {
                                Periksa periksa =
                                    controller.allPeriksaRendah[index];

                                return ResultListExpenable(
                                  widget: ExpansionTile(
                                    textColor: Colors.white,
                                    collapsedTextColor: Colors.white,
                                    shape: const Border(
                                      bottom: BorderSide.none,
                                      top: BorderSide.none,
                                    ),
                                    leading: FutureBuilder(
                                        future: controller
                                            .getPeriksaItem(periksa.id!),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const CircularProgressIndicator();
                                          } else if (snapshot.hasError) {
                                            return Container();
                                          } else if (!snapshot.hasData ||
                                              snapshot.data == null) {
                                            return const Text(
                                                'Tidak ada data'); // Check if data is null or doesn't exist
                                          } else {
                                            return Container(
                                              width: 50,
                                              height: 100,
                                              decoration: BoxDecoration(
                                                border: Border.all(width: 2),
                                                shape: BoxShape.circle,
                                                color: snapshot.data != null
                                                    ? snapshot.data![0][
                                                                'resiko_kspr'] ==
                                                            'Rendah'
                                                        ? Colors.green[400]
                                                        : snapshot.data![0][
                                                                    'resiko_kspr'] ==
                                                                'Tinggi'
                                                            ? Colors.yellow[800]
                                                            : snapshot.data![0][
                                                                        'resiko_kspr'] ==
                                                                    'Sangat Tinggi'
                                                                ? Colors
                                                                    .red[400]
                                                                : Colors
                                                                    .grey[400]
                                                    : null,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: <Widget>[
                                                  FutureBuilder(
                                                    future: controller
                                                        .getPeriksaDetail(
                                                            periksa.id!),
                                                    builder: (context,
                                                            snapshot) =>
                                                        Text(
                                                            '${snapshot.data != null ? snapshot.data!.kunjungan : ''}'),
                                                  ),
                                                ],
                                              ),
                                            );
                                          }
                                        }),
                                    title: FutureBuilder(
                                        future: controller
                                            .getPeriksaItem(periksa.id!),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const CircularProgressIndicator();
                                          } else if (snapshot.hasError) {
                                            return Container();
                                          } else if (!snapshot.hasData ||
                                              snapshot.data == null) {
                                            return const Text(
                                                'Tidak ada data'); // Check if data is null or doesn't exist
                                          } else {
                                            return Text(
                                              'KSPR [ ${snapshot.data != null ? snapshot.data![0]['resiko_kspr'] : ''} ]',
                                              style: blackTextStyle.copyWith(
                                                fontSize: 12,
                                                fontWeight: black,
                                              ),
                                            );
                                          }
                                        }),
                                    subtitle: FutureBuilder(
                                        future: controller
                                            .getPeriksaDetail(periksa.id!),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const CircularProgressIndicator();
                                          } else if (snapshot.hasError) {
                                            return Container();
                                          } else if (!snapshot.hasData ||
                                              snapshot.data == null) {
                                            return const Text(
                                                'Tidak ada data'); // Check if data is null or doesn't exist
                                          } else {
                                            return Text(
                                              'ANC Selanjutnya ${snapshot.data != null ? snapshot.data!.tanggal_anc_selanjutnya : ''}',
                                              style: blackTextStyle.copyWith(
                                                fontSize: 11,
                                                fontWeight: light,
                                              ),
                                            );
                                          }
                                        }),
                                    children: [
                                      FutureBuilder(
                                        future: controller
                                            .getPeriksaDetail(periksa.id!),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const CircularProgressIndicator();
                                          } else if (snapshot.hasError) {
                                            return Container();
                                          } else if (!snapshot.hasData ||
                                              snapshot.data == null) {
                                            return const Text(
                                                'Tidak ada data'); // Check if data is null or doesn't exist
                                          } else {
                                            return ResultPeriksa(
                                              usia_kehamilan:
                                                  '${snapshot.data!.usia_kehamilan.toString()} Bulan',
                                              trimester: snapshot
                                                  .data!.trimester
                                                  .toString(),
                                              kunjungan:
                                                  '${snapshot.data!.kunjungan}'
                                                      .toString(),
                                              tanggal_anc: snapshot
                                                  .data!.tanggal_anc
                                                  .toString(),
                                              tanggal_anc_selanjutnya: snapshot
                                                  .data!.tanggal_anc_selanjutnya
                                                  .toString(),
                                              diperiksa_oleh: snapshot
                                                  .data!.diperiksa_oleh
                                                  .toString(),
                                              bb_sekarang: snapshot
                                                  .data!.bb_sekarang
                                                  .toString(),
                                              status_gizi: snapshot
                                                  .data!.status_gizi
                                                  .toString(),
                                              pemeriksaan_fisik: snapshot.data!
                                                      .pemeriksaan_fisik ??
                                                  'Normal',
                                              nadi: snapshot.data!.nadi
                                                  .toString(),
                                              respiratory_rate: snapshot
                                                  .data!.respiratory_rate
                                                  .toString(),
                                              suhu_badan: snapshot
                                                  .data!.suhu_badan
                                                  .toString(),
                                              td_sis: snapshot.data!.td_sis
                                                  .toString(),
                                              td_dias: snapshot.data!.td_dias
                                                  .toString(),
                                              map:
                                                  snapshot.data!.map.toString(),
                                              tfu: snapshot.data!.tfu ??
                                                  'Belum diketahui',
                                              jumlah_janin:
                                                  snapshot.data!.jumlah_janin ??
                                                      'Belum diketahui',
                                              kepala_masuk_pap: snapshot
                                                      .data!.kepala_masuk_pap ??
                                                  'Belum diketahui',
                                              detak_jantung_janin: snapshot
                                                      .data!
                                                      .detak_jantung_janin ??
                                                  'Belum diketahui',
                                              taksiran_berat_janin: snapshot
                                                      .data!
                                                      .taksiran_berat_janin ??
                                                  'Belum diketahui',
                                              komplikasi_kehamilan: snapshot
                                                  .data!.komplikasi_kehamilan
                                                  .toString(),
                                              periksa_hb:
                                                  snapshot.data!.periksa_hb ??
                                                      'Belum diketahui',
                                              periksa_protein_urin: snapshot
                                                      .data!
                                                      .periksa_protein_urin ??
                                                  'Belum diperiksa',
                                              periksa_reduksi_gula_darah: snapshot
                                                      .data!
                                                      .periksa_reduksi_gula_darah ??
                                                  'Tidak diperiksa',
                                              periksa_hiv:
                                                  snapshot.data!.periksa_hiv ??
                                                      'Belum diperiksa',
                                              periksa_sifilis: snapshot
                                                      .data!.periksa_sifilis ??
                                                  'Belum diperiksa',
                                              periksa_hbsag: snapshot
                                                      .data!.periksa_hbsag ??
                                                  'Belum diperiksa',
                                              periksa_malaria: snapshot
                                                      .data!.periksa_malaria ??
                                                  'Belum diperiksa',
                                              periksa_tbc:
                                                  snapshot.data!.periksa_tbc ??
                                                      'Belum diperiksa',
                                              usg: snapshot.data!.usg ??
                                                  'Belum diperiksa',
                                              letak_janin: snapshot
                                                  .data!.letak_janin
                                                  .toString(),
                                              diagnosa: snapshot.data!.diagnosa
                                                  .toString(),
                                              keluhan_ibu: snapshot
                                                  .data!.keluhan_ibu
                                                  .toString(),
                                              title_button:
                                                  'Pemeriksaan Detail',
                                              onTap: () async {
                                                await PrefPemeriksaan
                                                    .saveIDPeriksa(periksa.id!);
                                                Get.toNamed(
                                                    Routes.PEMERIKSAANDETAIL);
                                              },
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              })
                        ],
                      ),
                    ),
            ),
          );
        });
  }

  Widget buildResultKSPRTinggi(String tingkatResiko) {
    return FutureBuilder(
        future: controller.getAllPeriksaTinggi(tingkatResiko),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return Container(
            margin: const EdgeInsets.all(25),
            child: Obx(
              () => (controller.allPeriksaTinggi.isEmpty)
                  ? const Center(
                      child: Text("Tidak ada data"),
                    )
                  : SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          //Rendah
                          //Tinggi
                          //Sangat Tinggi

                          Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            height: 25,
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: Colors.yellow[800],
                            ),
                            child: Text(
                              tingkatResiko,
                              style: blackTextStyle.copyWith(
                                fontSize: 15,
                                color: whiteColor,
                                fontWeight: light,
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          ListView.builder(
                              physics: const BouncingScrollPhysics(),
                              scrollDirection: Axis.vertical,
                              shrinkWrap: true,
                              itemCount: controller.allPeriksaTinggi.length,
                              itemBuilder: (context, index) {
                                Periksa periksa =
                                    controller.allPeriksaTinggi[index];

                                return ResultListExpenable(
                                  widget: ExpansionTile(
                                    textColor: Colors.white,
                                    collapsedTextColor: Colors.white,
                                    shape: const Border(
                                      bottom: BorderSide.none,
                                      top: BorderSide.none,
                                    ),
                                    leading: FutureBuilder(
                                        future: controller
                                            .getPeriksaItem(periksa.id!),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const CircularProgressIndicator();
                                          } else if (snapshot.hasError) {
                                            return Container();
                                          } else if (!snapshot.hasData ||
                                              snapshot.data == null) {
                                            return const Text(
                                                'Tidak ada data'); // Check if data is null or doesn't exist
                                          } else {
                                            return Container(
                                              width: 50,
                                              height: 100,
                                              decoration: BoxDecoration(
                                                border: Border.all(width: 2),
                                                shape: BoxShape.circle,
                                                color: snapshot.data != null
                                                    ? snapshot.data![0][
                                                                'resiko_kspr'] ==
                                                            'Rendah'
                                                        ? Colors.green[400]
                                                        : snapshot.data![0][
                                                                    'resiko_kspr'] ==
                                                                'Tinggi'
                                                            ? Colors.yellow[800]
                                                            : snapshot.data![0][
                                                                        'resiko_kspr'] ==
                                                                    'Sangat Tinggi'
                                                                ? Colors
                                                                    .red[400]
                                                                : Colors
                                                                    .grey[400]
                                                    : null,
                                              ),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                children: <Widget>[
                                                  FutureBuilder(
                                                    future: controller
                                                        .getPeriksaDetail(
                                                            periksa.id!),
                                                    builder: (context,
                                                            snapshot) =>
                                                        Text(
                                                            '${snapshot.data != null ? snapshot.data!.kunjungan : ''}'),
                                                  ),
                                                ],
                                              ),
                                            );
                                          }
                                        }),
                                    title: FutureBuilder(
                                        future: controller
                                            .getPeriksaItem(periksa.id!),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const CircularProgressIndicator();
                                          } else if (snapshot.hasError) {
                                            return Container();
                                          } else if (!snapshot.hasData ||
                                              snapshot.data == null) {
                                            return const Text(
                                                'Tidak ada data'); // Check if data is null or doesn't exist
                                          } else {
                                            return Text(
                                              'KSPR [ ${snapshot.data != null ? snapshot.data![0]['resiko_kspr'] : ''} ]',
                                              style: blackTextStyle.copyWith(
                                                fontSize: 12,
                                                fontWeight: black,
                                              ),
                                            );
                                          }
                                        }),
                                    subtitle: FutureBuilder(
                                        future: controller
                                            .getPeriksaDetail(periksa.id!),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const CircularProgressIndicator();
                                          } else if (snapshot.hasError) {
                                            return Container();
                                          } else if (!snapshot.hasData ||
                                              snapshot.data == null) {
                                            return const Text(
                                                'Tidak ada data'); // Check if data is null or doesn't exist
                                          } else {
                                            return Text(
                                              'ANC Selanjutnya ${snapshot.data != null ? snapshot.data!.tanggal_anc_selanjutnya : ''}',
                                              style: blackTextStyle.copyWith(
                                                fontSize: 11,
                                                fontWeight: light,
                                              ),
                                            );
                                          }
                                        }),
                                    children: [
                                      FutureBuilder(
                                        future: controller
                                            .getPeriksaDetail(periksa.id!),
                                        builder: (context, snapshot) {
                                          if (snapshot.connectionState ==
                                              ConnectionState.waiting) {
                                            return const CircularProgressIndicator();
                                          } else if (snapshot.hasError) {
                                            return Container();
                                          } else if (!snapshot.hasData ||
                                              snapshot.data == null) {
                                            return const Text(
                                                'Tidak ada data'); // Check if data is null or doesn't exist
                                          } else {
                                            return ResultPeriksa(
                                              usia_kehamilan:
                                                  '${snapshot.data!.usia_kehamilan.toString()} Bulan',
                                              trimester: snapshot
                                                  .data!.trimester
                                                  .toString(),
                                              kunjungan:
                                                  '${snapshot.data!.kunjungan}'
                                                      .toString(),
                                              tanggal_anc: snapshot
                                                  .data!.tanggal_anc
                                                  .toString(),
                                              tanggal_anc_selanjutnya: snapshot
                                                  .data!.tanggal_anc_selanjutnya
                                                  .toString(),
                                              diperiksa_oleh: snapshot
                                                  .data!.diperiksa_oleh
                                                  .toString(),
                                              bb_sekarang: snapshot
                                                  .data!.bb_sekarang
                                                  .toString(),
                                              status_gizi: snapshot
                                                  .data!.status_gizi
                                                  .toString(),
                                              pemeriksaan_fisik: snapshot.data!
                                                      .pemeriksaan_fisik ??
                                                  'Normal',
                                              nadi: snapshot.data!.nadi
                                                  .toString(),
                                              respiratory_rate: snapshot
                                                  .data!.respiratory_rate
                                                  .toString(),
                                              suhu_badan: snapshot
                                                  .data!.suhu_badan
                                                  .toString(),
                                              td_sis: snapshot.data!.td_sis
                                                  .toString(),
                                              td_dias: snapshot.data!.td_dias
                                                  .toString(),
                                              map:
                                                  snapshot.data!.map.toString(),
                                              tfu: snapshot.data!.tfu ??
                                                  'Belum diketahui',
                                              jumlah_janin:
                                                  snapshot.data!.jumlah_janin ??
                                                      'Belum diketahui',
                                              kepala_masuk_pap: snapshot
                                                      .data!.kepala_masuk_pap ??
                                                  'Belum diketahui',
                                              detak_jantung_janin: snapshot
                                                      .data!
                                                      .detak_jantung_janin ??
                                                  'Belum diketahui',
                                              taksiran_berat_janin: snapshot
                                                      .data!
                                                      .taksiran_berat_janin ??
                                                  'Belum diketahui',
                                              komplikasi_kehamilan: snapshot
                                                  .data!.komplikasi_kehamilan
                                                  .toString(),
                                              periksa_hb:
                                                  snapshot.data!.periksa_hb ??
                                                      'Belum diketahui',
                                              periksa_protein_urin: snapshot
                                                      .data!
                                                      .periksa_protein_urin ??
                                                  'Belum diperiksa',
                                              periksa_reduksi_gula_darah: snapshot
                                                      .data!
                                                      .periksa_reduksi_gula_darah ??
                                                  'Tidak diperiksa',
                                              periksa_hiv:
                                                  snapshot.data!.periksa_hiv ??
                                                      'Belum diperiksa',
                                              periksa_sifilis: snapshot
                                                      .data!.periksa_sifilis ??
                                                  'Belum diperiksa',
                                              periksa_hbsag: snapshot
                                                      .data!.periksa_hbsag ??
                                                  'Belum diperiksa',
                                              periksa_malaria: snapshot
                                                      .data!.periksa_malaria ??
                                                  'Belum diperiksa',
                                              periksa_tbc:
                                                  snapshot.data!.periksa_tbc ??
                                                      'Belum diperiksa',
                                              usg: snapshot.data!.usg ??
                                                  'Belum diperiksa',
                                              letak_janin: snapshot
                                                  .data!.letak_janin
                                                  .toString(),
                                              diagnosa: snapshot.data!.diagnosa
                                                  .toString(),
                                              keluhan_ibu: snapshot
                                                  .data!.keluhan_ibu
                                                  .toString(),
                                              title_button:
                                                  'Pemeriksaan Detail',
                                              onTap: () async {
                                                await PrefPemeriksaan
                                                    .saveIDPeriksa(periksa.id!);
                                                Get.toNamed(
                                                    Routes.PEMERIKSAANDETAIL);
                                              },
                                            );
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                );
                              })
                        ],
                      ),
                    ),
            ),
          );
        });
  }

  showAlertDialog(BuildContext context, String text) {
    Widget cancelButton = TextButton(
      child: const Text("Batal"),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );
    Widget continueButton = TextButton(
      child: const Text("Iya"),
      onPressed: () {
        if (text == 'ABORTUS') {
          print('abortus');
        } else {
          print('lahir');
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

  // showOptionDialog(
  //     BuildContext context, Periksa periksa, PeriksaDetail periksaDetail) {
  //   Widget optionOne = SimpleDialogOption(
  //     child: const Text('Detail Pemeriksaan'),
  //     onPressed: () {
  //       Get.toNamed(Routes.PEMERIKSAANDETAIL, arguments: periksaDetail);
  //     },
  //   );
  //   Widget optionTwo = SimpleDialogOption(
  //     child: const Text('Hapus'),
  //     onPressed: () {
  //       Navigator.of(context).pop();
  //       controller.delete(periksa.id!);
  //     },
  //   );

  //   SimpleDialog dialog = SimpleDialog(
  //     title: const Text('Pilihan'),
  //     children: <Widget>[
  //       optionOne,
  //       optionTwo,
  //     ],
  //   );

  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return dialog;
  //     },
  //   );
  // }

//   dialogOption(BuildContext context) {
//     return AlertDialog(
//       backgroundColor: Colors.transparent,
//       insetPadding: EdgeInsets.zero,
//       alignment: Alignment.bottomCenter,
//       content: Container(
//         padding: const EdgeInsets.all(30),
//         height: MediaQuery.of(context).size.height,
//         width: MediaQuery.of(context).size.width,
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(40),
//           color: lightBackgroundColor,
//         ),
//         child: SingleChildScrollView(
//           scrollDirection: Axis.vertical,
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             crossAxisAlignment: CrossAxisAlignment.stretch,
//             children: [
//               Text(
//                 'Data Kehamilan',
//                 style: blackTextStyle.copyWith(
//                   fontSize: 16,
//                   fontWeight: semiBold,
//                 ),
//               ),
//               const SizedBox(
//                 height: 20,
//               ),
//               FutureBuilder(
//                   future: controller.getAllKehamilan(),
//                   builder: (context, snapshot) => Obx(
//                         () => (controller.allKehamilan.isEmpty)
//                             ? const Center(
//                                 child: Text("Tidak ada data"),
//                               )
//                             : ListView.builder(
//                                 physics: const NeverScrollableScrollPhysics(),
//                                 scrollDirection: Axis.vertical,
//                                 shrinkWrap: true,
//                                 itemCount: controller.allKehamilan.length,
//                                 itemBuilder: (context, index) {
//                                   Kehamilan k = controller.allKehamilan[index];
//                                   return ResultListKehamilan(
//                                     no: index + 1,
//                                     hariPertamaHaidTerakhir: k.hpht,
//                                     hariPerkiraanLahir: k.hpl,
//                                     usiaIbu: k.usia_ibu,
//                                     imt: k.imt,
//                                     onTap: () {
//                                       Get.toNamed(Routes.PEMERIKSAANINPUT1);
//                                       PrefKehamilan.saveIdKehamilan(k.id!);
//                                     },
//                                   );
//                                 },
//                               ),
//                       )),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
}
