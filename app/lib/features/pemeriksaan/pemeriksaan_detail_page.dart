import 'dart:math';

import 'package:app/core/shared/pref_pemeriksaan.dart';
import 'package:app/core/util/auth_manager.dart';
import 'package:app/features/pemeriksaan/controllers/pemeriksaan_controller.dart';
import 'package:app/features/pemeriksaan/models/periksa.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/result_item.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PemeriksaanDetailPage extends GetView<PemeriksaanController> {
  const PemeriksaanDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.toNamed(Routes.PEMERIKSAAN);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('PEMERIKSAAN DETAIL'),
        ),
        body: buildResult(),
      ),
    );
  }

  Widget buildResult() {
    final AuthenticationManager authmanager = Get.put(AuthenticationManager());
    return FutureBuilder(
        future: controller.getPeriksaDetailItem(),
        builder: (context, detailSnapshot) {
          if (detailSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }
          return Container(
            margin: const EdgeInsets.all(10),
            child: Obx(
              () => (controller.periksaDetailItem.isEmpty)
                  ? const Center(
                      child: Text("Tidak ada data"),
                    )
                  : ListView.builder(
                      physics: const BouncingScrollPhysics(),
                      scrollDirection: Axis.vertical,
                      shrinkWrap: true,
                      itemCount: controller.periksaDetailItem.length,
                      itemBuilder: (context, index) {
                        Periksa periksa = controller.periksaDetailItem[index];
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              width: MediaQuery.of(context).size.width,
                              child: FutureBuilder(
                                  future: controller.getPasien(),
                                  builder: (context, spPasien) {
                                    if (spPasien.connectionState ==
                                        ConnectionState.waiting) {
                                      return const CircularProgressIndicator();
                                    } else if (spPasien.hasError) {
                                      return Container();
                                    } else if (!spPasien.hasData ||
                                        spPasien.data == null) {
                                      return const Text(
                                          'Tidak ada data'); // Check if data is null or doesn't exist
                                    } else {
                                      return FutureBuilder(
                                          future: controller.getDesa(
                                              spPasien.data![0]['desa_id']),
                                          builder: (context, desa) {
                                            if (desa.connectionState ==
                                                ConnectionState.waiting) {
                                              return const CircularProgressIndicator();
                                            } else if (desa.hasError) {
                                              return Container();
                                            } else if (!desa.hasData ||
                                                desa.data == null) {
                                              return const Text(
                                                  'Tidak ada data'); // Check if data is null or doesn't exist
                                            } else {
                                              return FutureBuilder(
                                                  future:
                                                      controller.getPuskesmas(
                                                          desa.data![0]
                                                              ['puskesmas_id']),
                                                  builder:
                                                      (context, puskesmas) {
                                                    if (puskesmas
                                                            .connectionState ==
                                                        ConnectionState
                                                            .waiting) {
                                                      return const CircularProgressIndicator();
                                                    } else if (puskesmas
                                                        .hasError) {
                                                      return Container();
                                                    } else if (!puskesmas
                                                            .hasData ||
                                                        puskesmas.data ==
                                                            null) {
                                                      return const Text(
                                                          'Tidak ada data'); // Check if data is null or doesn't exist
                                                    } else {
                                                      return FutureBuilder(
                                                          future: controller
                                                              .getKecamatan(desa
                                                                      .data![0][
                                                                  'puskesmas_id']),
                                                          builder: (context,
                                                              kecamatan) {
                                                            if (kecamatan
                                                                    .connectionState ==
                                                                ConnectionState
                                                                    .waiting) {
                                                              return const CircularProgressIndicator();
                                                            } else if (kecamatan
                                                                .hasError) {
                                                              return Container();
                                                            } else if (!kecamatan
                                                                    .hasData ||
                                                                kecamatan
                                                                        .data ==
                                                                    null) {
                                                              return const Text(
                                                                  'Tidak ada data'); // Check if data is null or doesn't exist
                                                            } else {
                                                              return FutureBuilder(
                                                                  future: controller
                                                                      .getKehamilan(
                                                                          periksa
                                                                              .kehamilan_id),
                                                                  builder:
                                                                      (context,
                                                                          kh) {
                                                                    if (kh.connectionState ==
                                                                        ConnectionState
                                                                            .waiting) {
                                                                      return const CircularProgressIndicator();
                                                                    } else if (kh
                                                                        .hasError) {
                                                                      return Container();
                                                                    } else if (!kh
                                                                            .hasData ||
                                                                        kh.data ==
                                                                            null) {
                                                                      return const Text(
                                                                          'Tidak ada data'); // Check if data is null or doesn't exist
                                                                    } else {
                                                                      return FutureBuilder(
                                                                          future: controller.getKader(
                                                                              1),
                                                                          builder:
                                                                              (context, kd) {
                                                                            return FutureBuilder(
                                                                                future: controller.getPeriksaDetail(periksa.id!),
                                                                                builder: (context, snapshot) {
                                                                                  if (snapshot.connectionState == ConnectionState.waiting) {
                                                                                    return const CircularProgressIndicator();
                                                                                  } else if (snapshot.hasError) {
                                                                                    return Container();
                                                                                  } else if (!snapshot.hasData || snapshot.data == null) {
                                                                                    return const Text('Tidak ada data'); // Check if data is null or doesn't exist
                                                                                  } else {
                                                                                    return ResultKehamilanDetail(
                                                                                      namaIbu: spPasien.data![0]['nama'] ?? '',
                                                                                      Desa: desa.data![0]['desa'] ?? '',
                                                                                      kecamatan: kecamatan.data![0]['nama'] ?? '',
                                                                                      alamat: puskesmas.data![0]['alamat'],
                                                                                      puskesmas: puskesmas.data![0]['nama'],
                                                                                      pemeriksa1: 'Kader',
                                                                                      namaPemeriksa1: authmanager.getNama(),
                                                                                      pemeriksa2: snapshot.data != null ? snapshot.data!.diperiksa_oleh : '',
                                                                                      namaPemeriksa2: snapshot.data!.nama_pemeriksa2 ?? '',
                                                                                      keluhanibu: snapshot.data != null ? snapshot.data!.keluhan_ibu : '',
                                                                                      catatanDiagnosa: snapshot.data != null ? snapshot.data!.diagnosa : '',
                                                                                      KunjunganKe: snapshot.data != null ? snapshot.data!.kunjungan : '',
                                                                                      Trimester: snapshot.data != null ? snapshot.data!.trimester.toString() : '',
                                                                                      UsiaKehamilan: snapshot.data != null ? snapshot.data!.usia_kehamilan : 0,
                                                                                      TglANC: snapshot.data != null ? snapshot.data!.tanggal_anc.toString() : '',
                                                                                      TglANCSelanjutnya: snapshot.data != null ? snapshot.data!.tanggal_anc_selanjutnya.toString() : '',
                                                                                      LokasiScreening: 'Posyandu',
                                                                                      TB: kh.data != null ? kh.data!.tb.toString() : '',
                                                                                      BB: snapshot.data != null ? snapshot.data!.bb_sekarang.toString() : '',
                                                                                      StatusGizi: snapshot.data != null ? snapshot.data!.status_gizi ?? 0 : 0,
                                                                                      TDSis: snapshot.data != null ? snapshot.data!.td_sis ?? 0 : 0,
                                                                                      TDDa: snapshot.data != null ? snapshot.data!.td_dias ?? 0 : 0,
                                                                                      Nadi: snapshot.data != null ? snapshot.data!.nadi ?? 0 : 0,
                                                                                      Respiratory: snapshot.data != null ? snapshot.data!.respiratory_rate.toString() : '',
                                                                                      Suhu: snapshot.data != null ? snapshot.data!.suhu_badan ?? 0 : 0,
                                                                                      PemeriksaaFIsik: snapshot.data != null ? snapshot.data!.pemeriksaan_fisik ?? 'Normal' : 0,
                                                                                      TinggiFundusUteri: snapshot.data != null
                                                                                          ? snapshot.data!.tfu != 0
                                                                                              ? snapshot.data!.tfu
                                                                                              : 'Belum diketahui'
                                                                                          : 0,
                                                                                      JumlahJanin: snapshot.data != null ? snapshot.data!.jumlah_janin ?? 'Belum diketahui' : 0,
                                                                                      DetakJantung: 'Belum diketahui',
                                                                                      Presentasi: 'Belum diketahui',
                                                                                      PosisiBagTerbawah: 'Belum diketahui',
                                                                                      TaksiranBeratJanin: snapshot.data != null
                                                                                          ? snapshot.data!.taksiran_berat_janin != 0
                                                                                              ? snapshot.data!.taksiran_berat_janin
                                                                                              : 'Belum diketahui'
                                                                                          : '',
                                                                                      // TaksiranBeratJanin: 'Belum diketahui',
                                                                                      //             snapshot.data != null
                                                                                      // ? snapshot.data!.periksa_hb ??
                                                                                      //     'Tidak diperiksa'
                                                                                      // : '',

                                                                                      HB: snapshot.data != null ? snapshot.data!.periksa_hb ?? 'Tidak diperiksa' : '',
                                                                                      ProteinUrin: snapshot.data != null ? snapshot.data!.periksa_protein_urin ?? 'Tidak diperiksa' : '',
                                                                                      ReduksiGuladarah: snapshot.data != null
                                                                                          ? snapshot.data!.periksa_reduksi_gula_darah != 0
                                                                                              ? snapshot.data!.periksa_reduksi_gula_darah
                                                                                              : 'Tidak diperiksa'
                                                                                          : 0,
                                                                                      HIV: snapshot.data != null ? snapshot.data!.periksa_hiv ?? 'Tidak diperiksa' : '',
                                                                                      HBsAg: snapshot.data != null ? snapshot.data!.periksa_hbsag ?? 'Tidak diperiksa' : '',
                                                                                      TBC: snapshot.data != null ? snapshot.data!.periksa_tbc ?? 'Tidak diperiksa' : '',
                                                                                      USG: snapshot.data != null ? snapshot.data!.usg ?? 'Tidak diperiksa' : '',
                                                                                      Sifilis: snapshot.data != null ? snapshot.data!.periksa_sifilis ?? 'Tidak diperiksa' : '',
                                                                                      Malaria: snapshot.data != null ? snapshot.data!.periksa_malaria ?? 'Tidak diperiksa' : '',
                                                                                      MAP: snapshot.data != null ? snapshot.data!.map.toString() : '',
                                                                                    );
                                                                                  }
                                                                                });
                                                                          });
                                                                    }
                                                                  });
                                                            }
                                                          });
                                                    }
                                                  });
                                            }
                                          });
                                    }
                                  }),
                            )
                          ],
                        );
                      }),
            ),
          );
        });
  }
}
