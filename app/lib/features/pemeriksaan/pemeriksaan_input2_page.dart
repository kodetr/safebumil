import 'package:app/core/shared/pref_pemeriksaan.dart';
import 'package:app/features/pemeriksaan/controllers/pemeriksaan_input_controller.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/snackbar.dart';
import 'package:app/theme/theme.dart';
import 'package:app/widget/buttons.dart';
import 'package:app/widget/forms.dart';
import 'package:app/widget/timelane.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PemeriksaanInput2Page extends GetView<PemeriksaanInputController> {
  const PemeriksaanInput2Page({super.key});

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
          shrinkWrap: true,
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
                    color: greyColor,
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  Timeline(
                    no: '2',
                    title: 'Antropometri',
                    color: purpleColor,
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
                        title: 'BB Sekarang (kg) *',
                        controller: controller.bBSekarangController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != "") {
                            PrefPemeriksaan.saveBBSekarang(value);
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Status Gizi (cm) *',
                        controller: controller.statusGiziController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != "") {
                            PrefPemeriksaan.saveStatusGizi(double.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Normal jika > 23 Cm',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pemeriksaan Fisik',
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
                              controller.dataPemeriksaanFisik.value.isNotEmpty
                                  ? controller.dataPemeriksaanFisik.value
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
                            'Konjungtiva',
                            'Sklera',
                            'Kulit',
                            'Leher',
                            'Gigi dan Mulit',
                            'THT',
                            'Jantung',
                            'Paru',
                            'Tungkai Atas',
                            'Tungkai Bawah',
                            'Kaki bengkak',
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
                            controller.dataPemeriksaanFisik.value =
                                value.toString();
                            PrefPemeriksaan.saveDataPemeriksaanFisik(
                                value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Obx(() => controller.dataPemeriksaanFisik.value.isNotEmpty
                          ? CustomFormField(
                              title: 'Keterangan',
                              controller: controller
                                  .keteranganPemeriksaanFisikController,
                            )
                          : Container()),
                      const SizedBox(
                        height: 30,
                      ),
                      CustomFillButton(
                        title: "Selanjutnya",
                        color: purpleColor,
                        onPressed: () async {
                          if (controller.bBSekarangController.text.isNotEmpty &&
                              controller.statusGiziController.text.isNotEmpty) {
                            Get.toNamed(Routes.PEMERIKSAANINPUT3);
                          } else {
                            CustomSnackBar.showToast(
                                context, "Inputan Antropometri belum lengkap");
                          }
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomFillButton(
                        title: "Sebelumnya",
                        color: greenColor,
                        onPressed: () async {
                          Get.toNamed(Routes.PEMERIKSAANINPUT1);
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
