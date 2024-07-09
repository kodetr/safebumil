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

class PemeriksaanInput3Page extends GetView<PemeriksaanInputController> {
  const PemeriksaanInput3Page({super.key});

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
                    color: greyColor,
                  ),
                  const SizedBox(
                    width: 30,
                  ),
                  const Divider(
                    thickness: 10,
                    color: Colors.red,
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
                    color: purpleColor,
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
                        title: 'Nadi (x/menit) *',
                        controller: controller.nadiController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != '') {
                            PrefPemeriksaan.saveNadi(int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Normal Nadi 60 - 100 x/menit',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Respiratory Rate (x/menit) *',
                        controller: controller.respiratoryRateController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != '') {
                            PrefPemeriksaan.saveRespiratoryRate(
                                int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Normal Respiratory Rate 12 - 20 x/menit',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Suhu Badan (Celcius) *',
                        controller: controller.suhuBadanController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != '') {
                            PrefPemeriksaan.saveSuhuBadan(double.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Normal 36.5-37.5 C (Gunakan tanda . bukan ,)',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Tekanan Darah (Sis) *',
                        controller: controller.tekananDarahSisController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != "") {
                            double hasil = ((2 *
                                        double.parse(controller
                                            .tekananDarahDiasController.text) +
                                    double.parse(value)) /
                                3);

                            controller.mapController.text =
                                hasil.ceilToDouble().toString();
                            PrefPemeriksaan.saveTekananDarahSis(
                                int.parse(value));

                            PrefPemeriksaan.saveMap(hasil.ceilToDouble());
                          } else {
                            controller.mapController.text = "0";
                            PrefPemeriksaan.saveTekananDarahSis(0);
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Normal 100-130',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Tekanan Darah (Dias) *',
                        controller: controller.tekananDarahDiasController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != "") {
                            double hasil = ((2 * double.parse(value) +
                                    double.parse(controller
                                        .tekananDarahSisController.text)) /
                                3);

                            controller.mapController.text =
                                hasil.ceilToDouble().toString();
                            PrefPemeriksaan.saveTekananDarahDias(
                                int.parse(value));

                            PrefPemeriksaan.saveMap(hasil.ceilToDouble());
                          } else {
                            controller.mapController.text = "0";
                            PrefPemeriksaan.saveTekananDarahDias(0);
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Normal 60-99',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'MAP *',
                        controller: controller.mapController,
                        inputType: TextInputType.number,
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      CustomFillButton(
                        title: "Selanjutnya",
                        color: purpleColor,
                        onPressed: () async {
                          if (controller.nadiController.text.isNotEmpty &&
                              controller
                                  .respiratoryRateController.text.isNotEmpty &&
                              controller.suhuBadanController.text.isNotEmpty &&
                              controller
                                  .tekananDarahSisController.text.isNotEmpty &&
                              controller
                                  .tekananDarahDiasController.text.isNotEmpty) {
                            Get.toNamed(Routes.PEMERIKSAANINPUT4);
                          } else {
                            CustomSnackBar.showToast(context,
                                "Inputan Pemeriksaan Vital belum lengkap");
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
                          Get.toNamed(Routes.PEMERIKSAANINPUT2);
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
