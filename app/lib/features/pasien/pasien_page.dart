import 'package:app/core/shared/pref_kehamilan.dart';
import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/features/auth/services/sync_all.dart';
import 'package:app/features/kehamilan/models/kehamilan.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/snackbar.dart';
import 'package:app/widget/forms.dart';
import 'package:app/widget/pasien_service_item.dart';
import 'package:app/features/pasien/models/pasien.dart';
import 'package:app/features/pasien/controllers/pasien_controller.dart';
import 'package:app/theme/result_item.dart';
import 'package:app/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PasienPage extends GetView<PasienController> {
  const PasienPage({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.toNamed(Routes.HOME);
        // Get.back();
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: const Text('PASIEN'),
          actions: [
            IconButton(
              icon: const Icon(Icons.cloud_sync),
              onPressed: () {
                CustomSnackBar.showConfirmationDialog(
                  context,
                  'Sync semua data?',
                  () async {
                    // List<Pasien> pasien =
                    //     await controller.pasienSQLiteToServer();
                    Get.back();
                    // CustomSnackBar.showLoaderDialog(context, 'Sync');

                    await controller.savePasienToServer(context);

                    // await sa
                    //     .savePasienToSQLite(await sa.fetchPasienFromServer());
                    CustomSnackBar.showToast(context, "Sync data berhasil");
                  },
                );
              },
            ),
            IconButton(
              icon: const Icon(Icons.delete),
              onPressed: () {
                CustomSnackBar.showConfirmationDialog(
                  context,
                  'Yakin ingin hapus semua data?',
                  () async {
                    Get.back();

                    await controller.deleteAll();
                    //  controller.isLoading.value = false;
                    CustomSnackBar.showToast(
                        context, "Semua data lokal pasien berhasil dihapus");
                  },
                );
              },
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.toNamed(Routes.PASIENINPUT);
          },
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          child: const Icon(Icons.add),
        ),
        body: ListView(
          shrinkWrap: true,
          physics: const BouncingScrollPhysics(), // animasi scrol
          padding: const EdgeInsets.symmetric(
            vertical: 8.0,
            horizontal: 24,
          ),
          children: [
            const SizedBox(
              height: 30,
            ),
            Text(
              'Search',
              style: blackTextStyle.copyWith(
                fontSize: 16,
                fontWeight: semiBold,
              ),
            ),
            const SizedBox(
              height: 14,
            ),
            CustomFormField(
              controller: controller.searchControl,
              title: 'Cari Nama / No Ponsel ...',
              isShowTitle: false,
              onChanged: (value) async {
                controller.searchItems(controller.searchControl.text);
              },
            ),
            buildResult(),
            const SizedBox(
              height: 274,
            ),
          ],
        ),
      ),
    );
  }

  Widget buildResult() {
    return Container(
      margin: const EdgeInsets.only(
        top: 40,
      ),
      child: FutureBuilder(
          future: controller.searchItems(''),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Data Pasien',
                  style: blackTextStyle.copyWith(
                    fontSize: 16,
                    fontWeight: semiBold,
                  ),
                ),
                const SizedBox(
                  height: 14,
                ),
                Obx(
                  () => (controller.searchResults.isEmpty)
                      ? const Center(
                          child: Text("Tidak ada data"),
                        )
                      : GridView.builder(
                          physics:
                              const NeverScrollableScrollPhysics(), //  biar bisa scrole di luar pengaturan ini
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                  mainAxisSpacing: 17,
                                  crossAxisSpacing: 17,
                                  crossAxisCount: 2,
                                  childAspectRatio: 1 / 1.2),
                          scrollDirection: Axis.vertical,
                          shrinkWrap: true,
                          reverse: false,
                          itemCount: controller.searchResults.length,
                          itemBuilder: (context, index) {
                            Pasien pasien = controller.searchResults[index];

                            return ResultItemFormPemantauan(
                              widgetImage: pasien.image != null
                                  ? MemoryImage(pasien.image!)
                                  : const AssetImage(
                                          'assets/images/profile.png')
                                      as ImageProvider,
                              name: '${pasien.nama}',
                              // phone: '${pasien.noHPNoWa}',
                              onTap: () {
                                PrefPasien.saveIDPasien(pasien.id!);

                                showDialog(
                                  context: context,
                                  builder: (context) {
                                    return dialogOption(
                                      context,
                                      pasien,
                                    );
                                  },
                                );
                              },
                            );
                          },
                        ),
                ),
              ],
            );
          }),
    );
  }

  dialogOption(BuildContext context, Pasien pasien) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        padding: const EdgeInsets.all(30),
        height: 230,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(40),
          color: lightBackgroundColor,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  'Menu',
                  style: blackTextStyle.copyWith(
                    fontSize: 16,
                    fontWeight: semiBold,
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    controller.updateImage(pasien.id!);
                    Get.back();
                  },
                  icon: const Icon(Icons.image, size: 20),
                ),
                IconButton(
                  onPressed: () {
                    Get.toNamed(Routes.PASIENINPUT, arguments: pasien);
                  },
                  icon: const Icon(Icons.edit, size: 20),
                ),
                IconButton(
                  onPressed: () {
                    Get.back();
                    showAlertDialog(context, pasien.id!);
                  },
                  icon: const Icon(Icons.delete, size: 20),
                ),
              ],
            ),
            const SizedBox(
              height: 13,
            ),
            Wrap(
              spacing: 20,
              runSpacing: 25,
              children: [
                PasienServiceItem(
                  icon: Icons.pregnant_woman,
                  title: 'Kehamilan',
                  onTap: () async {
                    Get.toNamed(Routes.KEHAMILAN);
                    await PrefPasien.saveIDPasien(pasien.id!);
                    await PrefPasien.saveNamaIbu(pasien.nama!);
                  },
                ),
                PasienServiceItem(
                  icon: Icons.medical_services,
                  title: 'Pemeriksaan',
                  onTap: () async {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (context) {
                        return dialogOptionDataKehamilan(context, pasien.nama!);
                      },
                    );
                  },
                ),
                // PasienServiceItem(
                //   icon: Icons.child_care,
                //   title: 'Persalinan',
                //   onTap: () async {
                //     CustomSnackBar.showToast(
                //         context, "Masih dalam pengembangan");
                //     Get.back();
                //     // Get.toNamed(Routes.PERSALINAN);
                //     // await PrefPasien.saveIDPasien(pasien.nomorRekamMedis!);
                //   },
                // ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  showLoaderDialog(BuildContext context) {
    AlertDialog alert = AlertDialog(
      content: Row(
        children: [
          const CircularProgressIndicator(),
          Container(
              margin: const EdgeInsets.only(left: 7),
              child: const Text("Sync data...")),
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

  showAlertDialog(BuildContext context, int idPasien) {
    Widget cancelButton = TextButton(
      child: const Text("Batal"),
      onPressed: () {
        Navigator.of(context).pop();
      },
    );
    Widget continueButton = TextButton(
      child: const Text("Iya"),
      onPressed: () {
        controller.delete(idPasien);
        controller.deleteKehamilanIDpasien(idPasien);
        Get.back();
      },
    );

    AlertDialog alert = AlertDialog(
      title: const Text("Pilihan"),
      content: const Text("Yakin ingin hapus?"),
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

  dialogOptionDataKehamilan(BuildContext context, String namaIbu) {
    return AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      alignment: Alignment.bottomCenter,
      content: Container(
        padding: const EdgeInsets.all(20),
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
                'Data Kehamilan',
                style: blackTextStyle.copyWith(
                  fontSize: 16,
                  fontWeight: semiBold,
                ),
              ),
              const SizedBox(
                height: 25,
              ),
              Center(
                child: Container(
                  height: 25,
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: Colors.blue,
                  ),
                  child: Text(
                    namaIbu,
                    style: blackTextStyle.copyWith(
                        fontSize: 15, fontWeight: light, color: whiteColor),
                  ),
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              FutureBuilder(
                  future: controller.getAllKehamilan(),
                  builder: (context, snapshot) => Obx(
                        () => (controller.allKehamilan.isEmpty)
                            ? const Center(
                                child: Text("Tidak ada data"),
                              )
                            : ListView.builder(
                                physics: const NeverScrollableScrollPhysics(),
                                scrollDirection: Axis.vertical,
                                shrinkWrap: true,
                                reverse: false,
                                itemCount: controller.allKehamilan.length,
                                itemBuilder: (context, index) {
                                  Kehamilan k = controller.allKehamilan[index];
                                  // return ResultListKehamilan(
                                  //   no: index + 1,
                                  //   hariPertamaHaidTerakhir: k.hpht,
                                  //   hariPerkiraanLahir: k.hpl,
                                  //   usiaIbu: k.usia_ibu,
                                  //   imt: k.imt,
                                  //   onTap: () {
                                  //     Get.toNamed(Routes.PEMERIKSAAN);
                                  //     PrefKehamilan.saveIdKehamilan(k.id!);
                                  //   },
                                  // );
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
                                          fontWeight: black,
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
                                          title_button: 'Pilih',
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
                                          riwayat_perilaku_resiko: k
                                              .riwayat_perilaku_resiko
                                              .toString(),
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
                                              k.riwayat_persalinan ??
                                                  'Tidak Ada',
                                          onTap: () {
                                            Get.toNamed(Routes.PEMERIKSAAN);
                                            PrefKehamilan.saveIdKehamilan(
                                                k.id!);
                                          },
                                        )
                                      ],
                                    ),
                                  );
                                },
                              ),
                      )),
            ],
          ),
        ),
      ),
    );
  }
}
