import 'package:app/core/shared/pref_pemeriksaan.dart';
import 'package:app/features/pemeriksaan/controllers/pemeriksaan_input_controller.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/theme.dart';
import 'package:app/widget/buttons.dart';
import 'package:app/widget/forms.dart';
import 'package:app/widget/timelane.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PemeriksaanInput5Page extends GetView<PemeriksaanInputController> {
  const PemeriksaanInput5Page({super.key});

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
                    color: purpleColor,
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
                        title: 'Tanggal ANC Selanjutnya',
                        controller: controller.tanggalANCSelanjutnyaController,
                        readOnly: true,
                        filled: true,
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

                            controller.tanggalANCSelanjutnyaController.text =
                                formatDate1;

                            PrefPemeriksaan.saveTanggalANCSelanjutnya(
                                formatDate1);
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'MAP',
                        controller: controller.mapController,
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Diagnosa',
                        controller: controller.diagnosaController,
                        readOnly: true,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Faktor Risiko Pre Eklampsia',
                        style: blackTextStyle.copyWith(
                          fontWeight: black,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(() => CheckboxListTile(
                            activeColor: Colors.red,
                            title: const Text(
                                'Kehamilan dengan teknologi reproduksi berbantu'),
                            value: controller.isChecked1.value,
                            onChanged: (newValue) {
                              controller.isChecked1.value = newValue!;
                            },
                          )),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Usia >35 tahun'),
                          value: controller.isChecked2.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Nulipara'),
                          value: controller.isChecked3.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text(
                              'Riwayat preklamsia pada ibu atau saudara perempuan'),
                          value: controller.isChecked4.value,
                          onChanged: (newValue) {
                            controller.isChecked4.value = newValue!;
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Obesitas sebelum hamil'),
                          value: controller.isChecked5.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text(
                              'Multipara dengan riwayat preeklamsia sebelumnya'),
                          value: controller.isChecked6.value,
                          onChanged: (newValue) {
                            controller.isChecked6.value = newValue!;
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Kehamilan multiple'),
                          value: controller.isChecked7.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Diabetes dalam kehamilan'),
                          value: controller.isChecked8.value,
                          onChanged: (newValue) {
                            controller.isChecked8.value = newValue!;
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Hipertensi kronik'),
                          value: controller.isChecked9.value,
                          onChanged: (newValue) {
                            controller.isChecked9.value = newValue!;
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Faktor Risiko Kehamilan',
                        style: blackTextStyle.copyWith(
                          fontWeight: black,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text(
                              'KEK (Kekurangan Energi Kronis) / LILA kurang dari 23,5 cm'),
                          value: controller.isChecked10.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Suhu diluar batas normal'),
                          value: controller.isChecked11.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Tekanan Darah Sistolik > 140'),
                          value: controller.isChecked12.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Tekanan Darah Diastolik < 70'),
                          value: controller.isChecked13.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Status Gizi Buruk'),
                          value: controller.isChecked14.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text(
                              'Detak Jantung Janin diluar batas normal'),
                          value: controller.isChecked15.value,
                          onChanged: (newValue) {
                            controller.isChecked15.value = newValue!;
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Anemia'),
                          value: controller.isChecked16.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title:
                              const Text('Protein urine diluar batas normal'),
                          value: controller.isChecked17.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Gula darah diluar batas normal'),
                          value: controller.isChecked18.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('HIV+'),
                          value: controller.isChecked19.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Sifilis+'),
                          value: controller.isChecked20.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          title: const Text('HepB+'),
                          activeColor: Colors.red,
                          value: controller.isChecked21.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Serologi+'),
                          value: controller.isChecked22.value,
                          onChanged: (newValue) {
                            controller.isChecked22.value = newValue!;
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Penyakit malaria pada ibu hamil'),
                          value: controller.isChecked23.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Tubercolosis'),
                          value: controller.isChecked24.value,
                          onChanged: (newValue) {},
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Obx(
                        () => CheckboxListTile(
                          activeColor: Colors.red,
                          title: const Text('Sesak, batuk berulang'),
                          value: controller.isChecked25.value,
                          onChanged: (newValue) {
                            controller.isChecked25.value = newValue!;
                          },
                        ),
                      ),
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
                            // CustomSnackBar.showConfirmationDialog(
                            //     context, 'Yakin ingin Simpan!', () async {
                            if (controller.isLoading.isFalse) {
                              // await controller.add(context);
                              await controller.save(context);
                            }

                            // Get.back();
                            // });
                          },
                        ),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      CustomFillButton(
                        title: "Sebelumnya",
                        color: greenColor,
                        onPressed: () async {
                          Get.toNamed(Routes.PEMERIKSAANINPUT4);
                        },
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      RichText(
                        text: TextSpan(
                          text:
                              'Sebelum klik Simpan, Pastikan semua data pemeriksaan telah benar',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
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
