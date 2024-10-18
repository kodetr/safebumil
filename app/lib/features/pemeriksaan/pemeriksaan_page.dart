import 'package:app/core/shared/pref_pemeriksaan.dart';
import 'package:app/features/pemeriksaan/controllers/pemeriksaan_controller.dart';
import 'package:app/features/pemeriksaan/models/periksa.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/result_item.dart';
import 'package:app/theme/snackbar.dart';
import 'package:app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PemeriksaanPage extends GetView<PemeriksaanController> {
  const PemeriksaanPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.getAllPeriksa();
    controller.getAbortusDanLahir();
    return WillPopScope(
      onWillPop: () async {
        Get.toNamed(Routes.PASIEN);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(title: const Text('PEMERIKSAAN'), actions: [
          IconButton(
            icon: const Icon(Icons.remove_red_eye),
            onPressed: () {
              Get.toNamed(Routes.PEMERIKSAANVIEW);
            },
          ),
          IconButton(
            icon: const Icon(Icons.cloud_download),
            onPressed: () async {
              CustomSnackBar.showLoaderDialog(context, 'Load');
              await controller.savePeriksaToSQLite(
                  context, await controller.fetchPeriksaFromServer());
              await controller.savePeriksaDetailToSQLite(
                  context, await controller.fetchDetailFromServer(context));

              controller.isLoading.value = false;
              Get.back();
            },
          ),
          IconButton(
            icon: const Icon(Icons.cloud_sync),
            onPressed: () async {
              CustomSnackBar.showLoaderDialog(context, 'Sync');

              await controller.savePeriksaToServer(context);

              // CustomSnackBar.showToast(context, "Sync data berhasil");
              controller.isLoading.value = false;
              Get.back();
            },
          ),
        ]),
        floatingActionButton: Obx(
          () => Visibility(
            visible: controller.abortusDanLahir.value == true ? false : true,
            child: FloatingActionButton(
              onPressed: () {
                Get.toNamed(Routes.PEMERIKSAANINPUT1);
              },
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
              child: const Icon(Icons.add),
            ),
          ),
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
            height: 20,
          ),
          buildResult(),
        ],
      ),
    );
  }

  Widget buildResult() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      child: Obx(
        () => (controller.allPeriksa.isEmpty)
            ? const Center(
                child: Text("Tidak ada data"),
              )
            : ListView.builder(
                physics: const BouncingScrollPhysics(),
                scrollDirection: Axis.vertical,
                shrinkWrap: true,
                itemCount: controller.allPeriksa.length,
                itemBuilder: (context, index) {
                  Periksa periksa = controller.allPeriksa[index];

                  return ResultListExpenable(
                    widget: ExpansionTile(
                      textColor: Colors.white,
                      collapsedTextColor: Colors.white,
                      shape: const Border(
                        bottom: BorderSide.none,
                        top: BorderSide.none,
                      ),
                      leading: FutureBuilder(
                        future: controller.getPeriksaItem(periksa.id!),
                        builder: (context, snapshot) => Container(
                          width: 50,
                          height: 100,
                          decoration: BoxDecoration(
                            border: Border.all(width: 2),
                            shape: BoxShape.circle,
                            color: snapshot.data != null
                                ? snapshot.data!.resiko_kspr == 'Rendah'
                                    ? Colors.green[400]
                                    : snapshot.data!.resiko_kspr == 'Tinggi'
                                        ? Colors.yellow[800]
                                        : snapshot.data!.resiko_kspr ==
                                                'Sangat Tinggi'
                                            ? Colors.red[400]
                                            : Colors.grey[400]
                                : null,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              FutureBuilder(
                                future:
                                    controller.getPeriksaDetail(periksa.id!),
                                builder: (context, snapshot) => Text(
                                    '${snapshot.data != null ? snapshot.data!.kunjungan : ''}'),
                              ),
                            ],
                          ),
                        ),
                      ),
                      title: FutureBuilder(
                        future: controller.getPeriksaItem(periksa.id!),
                        builder: (context, snapshot) => Text(
                          'KSPR [ ${snapshot.data != null ? snapshot.data!.resiko_kspr : ''} ]',
                          style: blackTextStyle.copyWith(
                            fontSize: 12,
                            fontWeight: black,
                          ),
                        ),
                      ),
                      subtitle: FutureBuilder(
                        future: controller.getPeriksaDetail(periksa.id!),
                        builder: (context, snapshot) => Text(
                          'ANC Selanjutnya ${snapshot.data != null ? snapshot.data!.tanggal_anc_selanjutnya : ''}',
                          style: blackTextStyle.copyWith(
                            fontSize: 11,
                            fontWeight: light,
                          ),
                        ),
                      ),
                      children: [
                        FutureBuilder(
                          future: controller.getPeriksaDetail(periksa.id!),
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
                                usia_kehamilan: snapshot.data != null
                                    ? '${snapshot.data!.usia_kehamilan.toString()} Bulan'
                                    : '',
                                trimester: snapshot.data != null
                                    ? snapshot.data!.trimester.toString()
                                    : '',
                                kunjungan: snapshot.data != null
                                    ? '${snapshot.data!.kunjungan}'.toString()
                                    : '',
                                tanggal_anc: snapshot.data != null
                                    ? snapshot.data!.tanggal_anc.toString()
                                    : '',
                                tanggal_anc_selanjutnya: snapshot.data != null
                                    ? snapshot.data!.tanggal_anc_selanjutnya
                                        .toString()
                                    : '',
                                diperiksa_oleh: snapshot.data != null
                                    ? snapshot.data!.diperiksa_oleh.toString()
                                    : '',
                                bb_sekarang: snapshot.data != null
                                    ? snapshot.data!.bb_sekarang.toString()
                                    : '',
                                status_gizi: snapshot.data != null
                                    ? snapshot.data!.status_gizi.toString()
                                    : '',
                                pemeriksaan_fisik: snapshot.data != null
                                    ? snapshot.data!.pemeriksaan_fisik ??
                                        'Normal'
                                    : '',
                                nadi: snapshot.data != null
                                    ? snapshot.data!.nadi.toString()
                                    : '',
                                respiratory_rate: snapshot.data != null
                                    ? snapshot.data!.respiratory_rate.toString()
                                    : '',
                                suhu_badan: snapshot.data != null
                                    ? snapshot.data!.suhu_badan.toString()
                                    : '',
                                td_sis: snapshot.data != null
                                    ? snapshot.data!.td_sis.toString()
                                    : '',
                                td_dias: snapshot.data != null
                                    ? snapshot.data!.td_dias.toString()
                                    : '',
                                map: snapshot.data != null
                                    ? snapshot.data!.map.toString()
                                    : '',
                                tfu: snapshot.data != null
                                    ? '${snapshot.data!.tfu}' ??
                                        'Belum diketahui'
                                    : '',
                                jumlah_janin: snapshot.data != null
                                    ? '${snapshot.data!.jumlah_janin}' ??
                                        'Belum diketahui'
                                    : '',
                                kepala_masuk_pap: snapshot.data != null
                                    ? snapshot.data!.kepala_masuk_pap ??
                                        'Belum diketahui'
                                    : '',
                                detak_jantung_janin: snapshot.data != null
                                    ? snapshot.data!.detak_jantung_janin ??
                                        'Belum diketahui'
                                    : '',
                                taksiran_berat_janin: snapshot.data != null
                                    ? snapshot.data!.taksiran_berat_janin != 0
                                        ? snapshot.data!.taksiran_berat_janin
                                        : 'Belum diketahui'
                                    : '',
                                komplikasi_kehamilan: snapshot.data != null
                                    ? snapshot.data!.komplikasi_kehamilan ??
                                        'Tidak ada'
                                    : '',
                                periksa_hb: snapshot.data != null
                                    ? '${snapshot.data!.periksa_hb}' ??
                                        'Tidak diperiksa'
                                    : '',
                                periksa_protein_urin: snapshot.data != null
                                    ? snapshot.data!.periksa_protein_urin ??
                                        'Tidak diperiksa'
                                    : '',
                                periksa_reduksi_gula_darah: snapshot.data !=
                                        null
                                    ? snapshot.data!
                                                .periksa_reduksi_gula_darah !=
                                            0
                                        ? snapshot
                                            .data!.periksa_reduksi_gula_darah
                                        : 'Tidak diperiksa'
                                    : '',
                                periksa_hiv: snapshot.data != null
                                    ? snapshot.data!.periksa_hiv ??
                                        'Tidak diperiksa'
                                    : '',
                                periksa_sifilis: snapshot.data != null
                                    ? snapshot.data!.periksa_sifilis ??
                                        'Tidak diperiksa'
                                    : '',
                                periksa_hbsag: snapshot.data != null
                                    ? snapshot.data!.periksa_hbsag ??
                                        'Tidak diperiksa'
                                    : '',
                                periksa_malaria: snapshot.data != null
                                    ? snapshot.data!.periksa_malaria ??
                                        'Tidak diperiksa'
                                    : '',
                                periksa_tbc: snapshot.data != null
                                    ? snapshot.data!.periksa_tbc ??
                                        'Tidak diperiksa'
                                    : '',
                                usg: snapshot.data != null
                                    ? snapshot.data!.usg ?? 'Tidak diperiksa'
                                    : '',
                                letak_janin: snapshot.data != null
                                    ? '${snapshot.data!.letak_janin}' ??
                                        'Tidak diperiksa'
                                    : '',
                                diagnosa: snapshot.data != null
                                    ? snapshot.data!.diagnosa.toString()
                                    : '',
                                keluhan_ibu: snapshot.data != null
                                    ? snapshot.data!.keluhan_ibu.toString()
                                    : '',
                                title_button: 'Pemeriksaan Detail',
                                onTap: () async {
                                  await PrefPemeriksaan.saveIDPeriksa(
                                      periksa.id!);
                                  Get.toNamed(Routes.PEMERIKSAANDETAIL);
                                },
                                viewBtnUbah: true,
                                onTapUbah: () {
                                  Get.toNamed(Routes.PEMERIKSAANINPUT1,
                                      arguments: snapshot.data!);
                                },
                              );
                            }
                          },
                        ),
                      ],
                    ),
                  );
                }),
      ),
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
