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
                                future: controller
                                    .getKehamilan(periksa.kehamilan_id),
                                builder: (context, kh) => FutureBuilder(
                                  future: controller.getKader(periksa.kader_id),
                                  builder: (context, kd) => FutureBuilder(
                                    future: controller
                                        .getPeriksaDetail(periksa.id!),
                                    builder: (context, snapshot) {
                                      return FutureBuilder(
                                          future: controller
                                              .getDesa(periksa.puskesmas_id!),
                                          builder: (context, desaSnapshot) {
                                            return ResultKehamilanDetail(
                                              diperiksaOleh:
                                                  snapshot.data != null
                                                      ? snapshot
                                                          .data!.diperiksa_oleh
                                                      : '',

                                              namaPemeriksa: kd.data != null
                                                  ? kd.data!.nama.toString()
                                                  : '',
                                              keluhanibu: snapshot.data != null
                                                  ? snapshot.data!.keluhan_ibu
                                                  : '',
                                              catatanDiagnosa:
                                                  snapshot.data != null
                                                      ? snapshot.data!.diagnosa
                                                      : '',
                                              KunjunganKe: snapshot.data != null
                                                  ? snapshot.data!.kunjungan
                                                  : '',
                                              Trimester: snapshot.data != null
                                                  ? snapshot.data!.trimester
                                                      .toString()
                                                  : '',
                                              UsiaKehamilan:
                                                  snapshot.data != null
                                                      ? snapshot
                                                          .data!.usia_kehamilan
                                                      : 0,
                                              TglANC: snapshot.data != null
                                                  ? snapshot.data!.tanggal_anc
                                                      .toString()
                                                  : '',
                                              TglANCSelanjutnya: snapshot
                                                          .data !=
                                                      null
                                                  ? snapshot.data!
                                                      .tanggal_anc_selanjutnya
                                                      .toString()
                                                  : '',
                                              LokasiScreening: 'Posyandu',
                                              TB: kh.data != null
                                                  ? kh.data!.tb.toString()
                                                  : '',
                                              BB: snapshot.data != null
                                                  ? snapshot.data!.bb_sekarang
                                                      .toString()
                                                  : '',
                                              StatusGizi: snapshot.data != null
                                                  ? snapshot
                                                          .data!.status_gizi ??
                                                      0
                                                  : 0,
                                              TDSis: snapshot.data != null
                                                  ? snapshot.data!.td_sis ?? 0
                                                  : 0,
                                              TDDa: snapshot.data != null
                                                  ? snapshot.data!.td_dias ?? 0
                                                  : 0,
                                              Nadi: snapshot.data != null
                                                  ? snapshot.data!.nadi ?? 0
                                                  : 0,
                                              Respiratory: snapshot.data != null
                                                  ? snapshot
                                                      .data!.respiratory_rate
                                                      .toString()
                                                  : '',
                                              Suhu: snapshot.data != null
                                                  ? snapshot.data!.suhu_badan ??
                                                      0
                                                  : 0,
                                              PemeriksaaFIsik: snapshot.data !=
                                                      null
                                                  ? snapshot.data!
                                                          .pemeriksaan_fisik ??
                                                      'Normal'
                                                  : 0,
                                              TinggiFundusUteri:
                                                  snapshot.data != null
                                                      ? snapshot.data!.tfu ??
                                                          'Belum diketahui'
                                                      : 0,
                                              JumlahJanin: snapshot.data != null
                                                  ? snapshot
                                                          .data!.jumlah_janin ??
                                                      'Belum diketahui'
                                                  : 0,
                                              DetakJantung: 'Belum diketahui',
                                              Presentasi: 'Belum diketahui',
                                              PosisiBagTerbawah:
                                                  'Belum diketahui',
                                              TaksiranBeratJanin: snapshot
                                                          .data !=
                                                      null
                                                  ? snapshot.data!
                                                          .taksiran_berat_janin ??
                                                      'Belum diketahui'
                                                  : '',
                                              // TaksiranBeratJanin: 'Belum diketahui',
                                              //             snapshot.data != null
                                              // ? snapshot.data!.periksa_hb ??
                                              //     'Tidak diperiksa'
                                              // : '',

                                              HB: snapshot.data != null
                                                  ? snapshot.data!.periksa_hb ??
                                                      'Tidak diperiksa'
                                                  : '',
                                              ProteinUrin: snapshot.data != null
                                                  ? snapshot.data!
                                                          .periksa_protein_urin ??
                                                      'Tidak diperiksa'
                                                  : '',
                                              ReduksiGuladarah: snapshot.data !=
                                                      null
                                                  ? snapshot.data!
                                                          .periksa_reduksi_gula_darah ??
                                                      'Tidak diperiksa'
                                                  : 0,
                                              HIV: snapshot.data != null
                                                  ? snapshot
                                                          .data!.periksa_hiv ??
                                                      'Tidak diperiksa'
                                                  : '',
                                              HBsAg: snapshot.data != null
                                                  ? snapshot.data!
                                                          .periksa_hbsag ??
                                                      'Tidak diperiksa'
                                                  : '',
                                              TBC: snapshot.data != null
                                                  ? snapshot
                                                          .data!.periksa_tbc ??
                                                      'Tidak diperiksa'
                                                  : '',
                                              USG: snapshot.data != null
                                                  ? snapshot.data!.usg ??
                                                      'Tidak diperiksa'
                                                  : '',
                                              Sifilis: snapshot.data != null
                                                  ? snapshot.data!
                                                          .periksa_sifilis ??
                                                      'Tidak diperiksa'
                                                  : '',
                                              Malaria: snapshot.data != null
                                                  ? snapshot.data!
                                                          .periksa_malaria ??
                                                      'Tidak diperiksa'
                                                  : '',
                                              MAP: snapshot.data != null
                                                  ? snapshot.data!.map
                                                      .toString()
                                                  : '',
                                              Desa: desaSnapshot.data,
                                            );
                                          });
                                    },
                                  ),
                                ),
                              ),
                            )
                          ],
                        );
                      }),
            ),
          );
        });
  }
}
