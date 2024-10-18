import 'package:app/core/shared/pref_pemeriksaan.dart';
import 'package:app/features/pasien/models/kader.dart';
import 'package:app/features/pemeriksaan/controllers/pemeriksaan_input_controller.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/snackbar.dart';
import 'package:app/theme/theme.dart';
import 'package:app/widget/buttons.dart';
import 'package:app/widget/forms.dart';
import 'package:app/widget/timelane.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PemeriksaanInput1Page extends GetView<PemeriksaanInputController> {
  const PemeriksaanInput1Page({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadData();
    return Scaffold(
      appBar: AppBar(
        title: const Text('PEMERIKSAAN'),
        leading: IconButton(
          onPressed: () {
            Get.toNamed(Routes.PEMERIKSAAN);
          },
          icon: Icon(
            Icons.arrow_back,
            color: blackColor,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: ListView(
          // physics: NeverScrollableScrollPhysics(),
          children: [
            const SizedBox(
              height: 20,
            ),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Timeline(
                    no: '1',
                    title: 'Dasar',
                    color: purpleColor,
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  Timeline(
                    no: '2',
                    title: 'Antropometri',
                    color: greyColor,
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  Timeline(
                    no: '3',
                    title: 'Vital',
                    color: greyColor,
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  Timeline(
                    no: '4',
                    title: 'Kehamilan',
                    color: greyColor,
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  Timeline(
                    no: '5',
                    title: 'Kesimpulan',
                    color: greyColor,
                  ),
                ],
              ),
            ),
            const SizedBox(
              height: 30,
            ),
            Column(
              children: [
                Container(
                  // height: MediaQuery.of(context).size.height,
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
                        title: 'Nama Ibu *',
                        controller: controller.namaIbuController,
                        readOnly: true,
                        filled: true,
                        onChanged: (value) async {
                          PrefPemeriksaan.saveNamaIbu(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'HPHT *',
                        filled: true,
                        controller: controller.hPHTController,
                        readOnly: true,
                        onChanged: (value) async {
                          PrefPemeriksaan.saveHPHT(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'HPL *',
                        filled: true,
                        controller: controller.hPLController,
                        readOnly: true,
                        onChanged: (value) async {
                          PrefPemeriksaan.saveHPL(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Tanggal ANC *',
                        controller: controller.tanggalANCController,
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

                            controller.tanggalANCController.text = formatDate1;

                            PrefPemeriksaan.saveTanggalANC(formatDate1);

                            controller.usiaKehamilandanTrimester();
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Usia Kehamilan (Minggu) *',
                        controller: controller.usiaKehamilanController,
                        inputType: TextInputType.number,
                        readOnly: true,
                        filled: true,
                        onChanged: (value) async {
                          PrefPemeriksaan.saveUsiaKehamilan(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Trimester *',
                        controller: controller.trimesterController,
                        inputType: TextInputType.number,
                        readOnly: true,
                        filled: true,
                        onChanged: (value) async {
                          PrefPemeriksaan.saveTrimester(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Kunjungan *',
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
                            () => controller.kunjungan.value == ''
                                ? Text(
                                    'Pilih..',
                                    style: blackTextStyle.copyWith(
                                      fontWeight: medium,
                                    ),
                                  )
                                : Text(
                                    controller.kunjungan.value,
                                    style: blackTextStyle.copyWith(
                                      fontWeight: medium,
                                    ),
                                  ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'K1',
                            'K2',
                            'K3',
                            'K4',
                            'K5',
                            'K6',
                            'K7',
                            'K8',
                            'K9',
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
                            controller.kunjungan.value = value.toString();
                            PrefPemeriksaan.saveKunjungan(value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Nama Pemeriksa 1',
                        controller: controller.namaPemeriksa1Controller,
                        readOnly: true,
                        filled: true,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pemeriksa 2',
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
                            () => controller.diperiksaOleh.value == ''
                                ? Text(
                                    'Pilih..',
                                    style: blackTextStyle.copyWith(
                                      fontWeight: medium,
                                    ),
                                  )
                                : Text(
                                    controller.diperiksaOleh.value,
                                    style: blackTextStyle.copyWith(
                                      fontWeight: medium,
                                    ),
                                  ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Bidan',
                            'Perawat',
                            'Dokter Umum',
                            'SpoG',
                            'Lainnya',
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
                            controller.diperiksaOleh.value = value.toString();
                            PrefPemeriksaan.saveDiperiksaOleh(value.toString());
                          },
                        )),
                      ),
                      Obx(() => controller.diperiksaOleh.value == 'Lainnya'
                          ? CustomFormField(
                              title: 'Lainnya',
                              controller: controller.diperiksaOlehController,
                            )
                          : Container()),
                      const SizedBox(
                        height: 16,
                      ),

                      // Text(
                      //   'Nama Pemeriksa *',
                      //   style: blackTextStyle.copyWith(
                      //     fontWeight: medium,
                      //   ),
                      // ),
                      // const SizedBox(
                      //   height: 8,
                      // ),

                      CustomFormField(
                        title: 'Nama Pemeriksa 2',
                        controller: controller.namaPemeriksa2Controller,
                        onChanged: (value) async {
                          PrefPemeriksaan.saveNamaPemeriksa2(value);
                        },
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
                      //     child: FutureBuilder(
                      //         future: controller.getAllKader(),
                      //         builder: (context, snapshot) => DropdownButton(
                      //               // value: controller.allKader,
                      //               hint: Obx(
                      //                 () => controller.kader.value.isEmpty
                      //                     ? Text(
                      //                         'Pilih..',
                      //                         style: blackTextStyle.copyWith(
                      //                           fontWeight: medium,
                      //                         ),
                      //                       )
                      //                     : Text(
                      //                         controller.kader.value,
                      //                         style: blackTextStyle.copyWith(
                      //                           fontWeight: medium,
                      //                         ),
                      //                       ),
                      //               ),
                      //               isDense: true,
                      //               isExpanded: true,
                      //               items:
                      //                   controller.allKader.map((Kader value) {
                      //                 return DropdownMenuItem(
                      //                   value: value,
                      //                   child: Text(
                      //                     '${value.nama}',
                      //                     style: blackTextStyle.copyWith(
                      //                       fontWeight: medium,
                      //                     ),
                      //                   ),
                      //                 );
                      //               }).toList(),
                      //               onChanged: (val) async {
                      //                 Kader k = val!;
                      //                 controller.kader.value = k.nama!;
                      //                 PrefPemeriksaan.saveIDKader(k.id!);
                      //                 PrefPemeriksaan.saveNamaPemeriksa1(
                      //                     k.nama!);
                      //               },
                      //             )),
                      //   ),
                      // ),

                      const SizedBox(
                        height: 30,
                      ),
                      CustomFillButton(
                        title: "Selanjutnya",
                        color: purpleColor,
                        onPressed: () async {
                          if (controller.kunjungan.value.isNotEmpty &&
                                  controller
                                      .tanggalANCController.text.isNotEmpty &&
                                  controller.diperiksaOleh.value.isNotEmpty &&
                                  controller
                                      .namaPemeriksa1Controller.text.isNotEmpty
                              // controller.kader.value.isNotEmpty
                              ) {
                            Get.toNamed(Routes.PEMERIKSAANINPUT2);
                          } else {
                            CustomSnackBar.showToast(
                                context, "Inputan belum lengkap");
                          }
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
