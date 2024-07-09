import 'package:app/core/shared/pref_kehamilan.dart';
import 'package:app/features/kehamilan/controllers/kehamilan_input_controller.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/snackbar.dart';
import 'package:app/theme/theme.dart';
import 'package:app/widget/buttons.dart';
import 'package:app/widget/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:multi_select_flutter/multi_select_flutter.dart';

class KehamilanInputPage extends GetView<KehamilanInputController> {
  const KehamilanInputPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadData();

    return WillPopScope(
      onWillPop: () async {
        Get.toNamed(Routes.KEHAMILAN);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Get.arguments != null
              ? const Text('UBAH KEHAMILAN')
              : const Text('INPUT KEHAMILAN'),
          leading: IconButton(
            onPressed: () {
              Get.toNamed(Routes.KEHAMILAN);
            },
            icon: Icon(
              Icons.arrow_back,
              color: blackColor,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Column(
              children: [
                const SizedBox(
                  height: 20,
                ),
                Container(
                  padding: const EdgeInsets.all(22),
                  margin: const EdgeInsets.only(bottom: 30),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: whiteColor,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomFormField(
                        title: 'Hari Pertama Haid Terakhir (HPHT)',
                        controller:
                            controller.hariPertamaHaidTerakhirController,
                        readOnly: true,
                        onTap: () async {
                          DateTime? pickerDate = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime(2101),
                          );

                          if (pickerDate != null) {
                            String formatDate1 =
                                DateFormat('yyyy-MM-dd').format(pickerDate);

                            controller.hariPertamaHaidTerakhirController.text =
                                formatDate1;

                            // String formatDate2 =
                            //     DateFormat('yyyy-MM-dd').format(pickerDate);
                            DateTime lmpDate = DateTime.parse(formatDate1);
                            DateTime edd =
                                lmpDate.add(const Duration(days: 280));
                            String formattedEDD =
                                "${edd.year}-${edd.month.toString().padLeft(2, '0')}-${edd.day.toString().padLeft(2, '0')}";

                            DateTime date = DateTime.parse(formattedEDD);
                            String formatDate3 =
                                DateFormat('yyyy-MM-dd').format(date);

                            controller.hariPerkiraanLahirController.text =
                                formatDate3;

                            PrefKehamilan.saveHariPertamaHaidTerakhir(
                                formatDate1);
                            PrefKehamilan.saveHariPerkiraanLahir(formatDate3);
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        filled: true,
                        title: 'Hari Perkiraan Lahir (HPL)',
                        controller: controller.hariPerkiraanLahirController,
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Riwayat Komplikasi Persalinan',
                        style: blackTextStyle.copyWith(
                          fontWeight: medium,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      MultiSelectDialogField(
                        items: controller.riwayatKomplikasi
                            .map((data) => MultiSelectItem<String>(data, data))
                            .toList(),

                        title: const Text("Riwayat Komplikasi Persalinan"),

                        // selectedColor: Colors.blue,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(14),
                          ),
                          border: Border.all(
                            // color: Colors.blue,
                            width: 0.5,
                          ),
                        ),
                        // buttonIcon: Icon(
                        //   Icons.pets,
                        //   color: Colors.blue,
                        // ),
                        buttonText: const Text(
                          "Pilih..",
                          style: TextStyle(
                            // color: Colors.blue[800],
                            fontSize: 16,
                          ),
                        ),
                        initialValue: controller.selectedRiwayatKomplikasi,
                        onConfirm: (results) {
                          // controller.selectedRiwayatKomplikasi = results;
                          // controller.selectedRiwayatKomplikasi.addAll(results);
                          controller.selectedRiwayatKomplikasi.value = results;

                          controller.riwayatKomplikasiPersalinanlainnya.value =
                              results.firstWhere(
                                  (element) => element == 'Lainnya',
                                  orElse: () => '');
                        },
                      ),
                      Obx(
                        () => controller
                                    .riwayatKomplikasiPersalinanlainnya.value ==
                                'Lainnya'
                            ? CustomFormField(
                                controller: controller
                                    .riwayatKomplikasiPersalinanLainnyaController,
                                title: 'Lainnya',
                              )
                            : Container(),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Riwayat Persalinan *',
                        style: blackTextStyle.copyWith(
                          fontWeight: medium,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      InputDecorator(
                        decoration: const InputDecoration(
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.all(
                              Radius.circular(15),
                            ),
                          ),
                        ),
                        child: DropdownButtonHideUnderline(
                            child: DropdownButton(
                          hint: Obx(
                            () => Text(
                              controller.riwayatPersalinan.value.isNotEmpty
                                  ? controller.riwayatPersalinan.value
                                  : 'Normal',
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Normal',
                            'Abortus',
                            'Riwayat SC',
                            'Vakum / Forceps',
                            'Drif',
                          ].map((value) {
                            return DropdownMenuItem(
                              value: value,
                              child: Text(
                                value,
                                style:
                                    blackTextStyle.copyWith(fontWeight: medium),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) async {
                            controller.riwayatPersalinan.value =
                                value.toString();
                            PrefKehamilan.saveRiwayatPersalinan(
                                value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Riwayat Penyakit',
                        style: blackTextStyle.copyWith(
                          fontWeight: medium,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      MultiSelectDialogField(
                        items: controller.riwayatPerilaku
                            .map((data) => MultiSelectItem<String>(data, data))
                            .toList(),

                        title: const Text("Riwayat Penyakit"),
                        // selectedColor: Colors.blue,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(14),
                          ),
                          border: Border.all(
                            // color: Colors.blue,
                            width: 0.5,
                          ),
                        ),
                        // buttonIcon: Icon(
                        //   Icons.pets,
                        //   color: Colors.blue,
                        // ),
                        buttonText: const Text(
                          "Pilih..",
                          style: TextStyle(
                            // color: Colors.blue[800],
                            fontSize: 16,
                          ),
                        ),
                        initialValue: controller.selectedRiwayatPenyakit,
                        onConfirm: (results) {
                          controller.selectedRiwayatPenyakit.value = results;

                          controller.riwayatPenyakitlainnya.value = results
                              .firstWhere((element) => element == 'Lainnya',
                                  orElse: () => '');
                        },
                      ),
                      Obx(
                        () =>
                            controller.riwayatPenyakitlainnya.value == 'Lainnya'
                                ? CustomFormField(
                                    controller: controller
                                        .riwayatPenyakitLainnyaController,
                                    title: 'Lainnya',
                                  )
                                : Container(),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Riwayat Penyakit Keluarga',
                        style: blackTextStyle.copyWith(
                          fontWeight: medium,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      // InputDecorator(
                      //   decoration: const InputDecoration(
                      //     border: OutlineInputBorder(
                      //       borderRadius: BorderRadius.all(
                      //         Radius.circular(15),
                      //       ),
                      //     ),
                      //   ),
                      //   child: DropdownButtonHideUnderline(
                      //       child: DropdownButton(
                      //     hint: Obx(
                      //       () => controller.riwayatPenyakitKeluarga == ''
                      //           ? Text(
                      //               'Pilih..',
                      //               style: blackTextStyle.copyWith(
                      //                 fontWeight: medium,
                      //               ),
                      //             )
                      //           : Text(
                      //               controller.riwayatPenyakitKeluarga.value,
                      //               style: blackTextStyle.copyWith(
                      //                 fontWeight: medium,
                      //               ),
                      //             ),
                      //     ),
                      //     isDense: true,
                      //     isExpanded: true,
                      //     items: [
                      //       'Tidak ada',
                      //       'Hipertensi',
                      //       'Jantung',
                      //       'Tyroid',
                      //       'Alergi',
                      //       'Autoimun',
                      //       'Diabetes',
                      //       'Asma',
                      //       'TB',
                      //       'Jiwa',
                      //       'Sifilis',
                      //       'Hepatitis',
                      //       'Hepatitis B',
                      //       'HIV',
                      //       'IMS',
                      //       'Lainnya',
                      //     ].map((value) {
                      //       return DropdownMenuItem(
                      //         value: value,
                      //         child: Text(
                      //           value,
                      //           style:
                      //               blackTextStyle.copyWith(fontWeight: medium),
                      //         ),
                      //       );
                      //     }).toList(),
                      //     onChanged: (value) async {
                      //       controller.riwayatPenyakitKeluarga.value =
                      //           value.toString();
                      //       PrefKehamilan.saveRiwayatPenyakitKeluarga(
                      //           controller.riwayatPenyakitKeluarga.value);
                      //     },
                      //   )),
                      // ),
                      // Obx(() =>
                      //     controller.riwayatPenyakitKeluarga.value == 'Lainnya'
                      //         ? CustomFormField(
                      //             title: '',
                      //             controller: controller
                      //                 .riwayatPenyakitKeluargaController,
                      //           )
                      //         : Container()),
                      // const SizedBox(
                      //   height: 16,
                      // ),
                      MultiSelectDialogField(
                        items: controller.riwayatPerilaku
                            .map((data) => MultiSelectItem<String>(data, data))
                            .toList(),
                        title: const Text("Riwayat Penyakit Keluarga"),
                        // selectedColor: Colors.blue,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(14),
                          ),
                          border: Border.all(
                            // color: Colors.blue,
                            width: 0.5,
                          ),
                        ),
                        // buttonIcon: Icon(
                        //   Icons.pets,
                        //   color: Colors.blue,
                        // ),
                        buttonText: const Text(
                          "Pilih..",
                          style: TextStyle(
                            // color: Colors.blue[800],
                            fontSize: 16,
                          ),
                        ),
                        initialValue:
                            controller.selectedRiwayatPenyakitKeluarga,
                        onConfirm: (results) {
                          controller.selectedRiwayatPenyakitKeluarga.value =
                              results;
                          controller.riwayatPenyakitKeluargalainnya.value =
                              results.firstWhere(
                                  (element) => element == 'Lainnya',
                                  orElse: () => '');
                          // controller.selectedRiwayatPenyakitKeluarga
                          //     .addAll(results);
                        },
                      ),
                      Obx(
                        () => controller.riwayatPenyakitKeluargalainnya.value ==
                                'Lainnya'
                            ? CustomFormField(
                                controller: controller
                                    .riwayatPenyakitKeluargaLainnyaController,
                                title: 'Lainnya',
                              )
                            : Container(),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Riwayat Perilaku Beresiko',
                        style: blackTextStyle.copyWith(
                          fontWeight: medium,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      // InputDecorator(
                      //   decoration: const InputDecoration(
                      //     border: OutlineInputBorder(
                      //       borderRadius: BorderRadius.all(
                      //         Radius.circular(15),
                      //       ),
                      //     ),
                      //   ),
                      //   child: DropdownButtonHideUnderline(
                      //       child: DropdownButton(
                      //     hint: Obx(
                      //       () => controller.riwayatPrilakuBeresiko.value == ''
                      //           ? Text(
                      //               'Pilih..',
                      //               style: blackTextStyle.copyWith(
                      //                 fontWeight: medium,
                      //               ),
                      //             )
                      //           : Text(
                      //               controller.riwayatPrilakuBeresiko.value,
                      //               style: blackTextStyle.copyWith(
                      //                 fontWeight: medium,
                      //               ),
                      //             ),
                      //     ),
                      //     isDense: true,
                      //     isExpanded: true,
                      //     items: [
                      //       'Tidak ada',
                      //       'Merokok',
                      //       'Alkohol',
                      //       'Pola Makan Berisiko',
                      //       'Penyelahgunaan Narkoba',
                      //       'Aktivitas Fisik Kurang',
                      //       'Perokok Pasif',
                      //       'Lainnya',
                      //     ].map((value) {
                      //       return DropdownMenuItem(
                      //         value: value,
                      //         child: Text(
                      //           value,
                      //           style:
                      //               blackTextStyle.copyWith(fontWeight: medium),
                      //         ),
                      //       );
                      //     }).toList(),
                      //     onChanged: (value) async {
                      //       controller.riwayatPrilakuBeresiko.value =
                      //           value.toString();
                      //       PrefKehamilan.saveRiwayatPerilakuBerisiko(
                      //           controller.riwayatPrilakuBeresiko.value);
                      //     },
                      //   )),
                      // ),
                      // Obx(() =>
                      //     controller.riwayatPrilakuBeresiko.value == 'Lainnya'
                      //         ? CustomFormField(
                      //             title: '',
                      //             controller: controller
                      //                 .riwayatPrilakuBeresikoController,
                      //           )
                      //         : Container()),
                      MultiSelectDialogField(
                        items: controller.riwayatPerilakuBeresiko
                            .map((data) => MultiSelectItem<String>(data, data))
                            .toList(),
                        title: const Text("Riwayat Perilaku Beresiko"),
                        // selectedColor: Colors.blue,
                        decoration: BoxDecoration(
                          color: Colors.grey.withOpacity(0.1),
                          borderRadius: const BorderRadius.all(
                            Radius.circular(14),
                          ),
                          border: Border.all(
                            // color: Colors.blue,
                            width: 0.5,
                          ),
                        ),
                        // buttonIcon: Icon(
                        //   Icons.pets,
                        //   color: Colors.blue,
                        // ),
                        buttonText: const Text(
                          "Pilih..",
                          style: TextStyle(
                            // color: Colors.blue[800],
                            fontSize: 16,
                          ),
                        ),
                        initialValue:
                            controller.selectedRiwayatPerilakuBeresiko,
                        onConfirm: (results) {
                          controller.selectedRiwayatPerilakuBeresiko.value =
                              results;
                          controller.riwayatPerilakuBeresikolainnya.value =
                              results.firstWhere(
                                  (element) => element == 'Lainnya',
                                  orElse: () => '');
                          // controller.selectedRiwayatPerilakuBeresiko
                          // .addAll(results);
                        },
                      ),
                      Obx(
                        () => controller.riwayatPerilakuBeresikolainnya.value ==
                                'Lainnya'
                            ? CustomFormField(
                                controller: controller
                                    .riwayatPerilakuBeresikoLainnyaController,
                                title: 'Lainnya',
                              )
                            : Container(),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'BB Sebelum Hamil (kg)',
                        controller: controller.bbSebelumHamilController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != "") {
                            double bb = double.parse(value);
                            double tb =
                                double.parse(controller.tBController.text);
                            double imt = bb / ((tb / 100) * (tb / 100));
                            controller.iMTController.text =
                                imt.ceilToDouble().toString();

                            PrefKehamilan.saveBBSebelumHamil(value);
                            PrefKehamilan.saveIMT(imt.ceilToDouble());
                          } else {
                            controller.iMTController.text = "0";
                            PrefKehamilan.saveIMT(0);
                            PrefKehamilan.saveBBSebelumHamil('0');
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'TB (cm)',
                        controller: controller.tBController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != "") {
                            int bb = int.parse(
                                controller.bbSebelumHamilController.text);
                            double tb = double.parse(value);
                            double imt = bb / ((tb / 100) * (tb / 100));
                            controller.iMTController.text =
                                imt.ceilToDouble().toString();

                            PrefKehamilan.saveTB(value);
                            PrefKehamilan.saveIMT(imt.ceilToDouble());
                          } else {
                            controller.iMTController.text = "0";
                            PrefKehamilan.saveIMT(0);
                            PrefKehamilan.saveTB('0');
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'IMT',
                        filled: true,
                        controller: controller.iMTController,
                        inputType: TextInputType.number,
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                            text: 'Normal 18,5 - 24,9 Kg/M',
                            style: TextStyle(fontSize: 14.0, color: greyColor),
                            children: const [
                              TextSpan(
                                text: '2',
                                style: TextStyle(
                                  fontSize: 11.0,
                                  textBaseline: TextBaseline.alphabetic,
                                ),
                              ),
                            ]),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Kehamilan (G)',
                        inputType: TextInputType.number,
                        controller: controller.kehamilanController,
                        onChanged: (value) {
                          if (value != "") {
                            PrefKehamilan.saveKehamilan(int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Persalinan (P)',
                        inputType: TextInputType.number,
                        controller: controller.persalinanController,
                        onChanged: (value) {
                          if (value != "") {
                            PrefKehamilan.savePersalinan(int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Keguguran (A)',
                        inputType: TextInputType.number,
                        controller: controller.keguguranController,
                        onChanged: (value) {
                          if (value != "") {
                            PrefKehamilan.saveKeguguran(int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Anak Hidup (H)',
                        inputType: TextInputType.number,
                        controller: controller.anakHidupController,
                        onChanged: (value) {
                          if (value != "") {
                            PrefKehamilan.saveAnakHidup(int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Jarak Kehamilan (Tahun)',
                        inputType: TextInputType.number,
                        controller: controller.jarakKehamilanTahunController,
                        onChanged: (value) {
                          if (value != "") {
                            PrefKehamilan.saveJarakKehamilanTahun(
                                int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Jarak Kehamilan (Bulan)',
                        inputType: TextInputType.number,
                        controller: controller.jarakKehamilanBulanController,
                        onChanged: (value) {
                          if (value != "") {
                            PrefKehamilan.saveJarakKehamilanBulan(
                                int.parse(value));
                          }
                        },
                      ),

                      // const SizedBox(
                      //   height: 3,
                      // ),
                      // RichText(
                      //   text: TextSpan(
                      //     text: 'Dalam bulan',
                      //     style: TextStyle(fontSize: 14.0, color: greyColor),
                      //   ),
                      // ),
                      const SizedBox(
                        height: 30,
                      ),
                      Obx(
                        () => CustomFillButton(
                          color: purpleColor,
                          title: controller.isLoading.isFalse
                              ? "Simpan"
                              : Get.arguments != null
                                  ? 'Ubah Data'
                                  : "Tunggu...",
                          onPressed: () async {
                            CustomSnackBar.showConfirmationDialog(context,
                                'Yakin ingin ${Get.arguments != null ? "Ubah" : "Simpan"}!',
                                () async {
                              Get.back();

                              if (controller.isLoading.isFalse) {
                                // controller.add(context);
                                controller.save(context);
                              }
                            });

                            // for (var element
                            //     in controller.selectedRiwayatKomplikasi) {
                            //   print(element.name);
                            // }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
