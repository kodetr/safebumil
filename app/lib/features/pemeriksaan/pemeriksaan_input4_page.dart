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
import 'package:multi_select_flutter/multi_select_flutter.dart';

class PemeriksaanInput4Page extends GetView<PemeriksaanInputController> {
  const PemeriksaanInput4Page({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadData();
    return Scaffold(
      appBar: AppBar(
        title: Get.arguments != null
            ? const Text('UBAH PEMERIKSAAN')
            : const Text('PEMERIKSAAN'),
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
                    onTap: () {
                      Get.toNamed(Routes.PEMERIKSAANINPUT1);
                    },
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
                    color: purpleColor,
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
                        title: 'Tinggi Fundus Uteri (cm) *',
                        controller: controller.tinggiFundusUteriController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != '') {
                            PrefPemeriksaan.saveTinggiFundusUteri(
                                int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Normal 63 +-2',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Kepala Masuk PAP *',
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
                              controller.kepalaMasukPAP.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Belum diketahui',
                            'Ya',
                            'Tidak',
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
                            controller.kepalaMasukPAP.value = value.toString();
                            PrefPemeriksaan.saveKepalaMasukPAP(
                                value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Jumlah Janin *',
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
                              controller.jumlahJanin.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Belum diketahui',
                            'Tunggal',
                            'Ganda',
                            '>2',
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
                            controller.jumlahJanin.value = value.toString();
                            PrefPemeriksaan.saveJumlahJanin(value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Takrisan Berat Janin (Gram) *',
                        controller: controller.taksiranBeratJaninController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != '') {
                            PrefPemeriksaan.saveTaksiranBeratJanin(
                                int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Kosongkan jika belum diketahui',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Letak Janin *',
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
                              controller.letakJanin.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Belum diketahui',
                            'Kepala',
                            'Sungsang',
                            'Lintang',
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
                            controller.letakJanin.value = value.toString();
                            PrefPemeriksaan.saveLetakJanin(value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Detak Jantung Janin *',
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
                              controller.detakJantungJanin.value.isNotEmpty
                                  ? controller.detakJantungJanin.value
                                  : 'Belum diketahui',
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Belum diketahui',
                            'Ya',
                            'Tidak',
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
                            controller.detakJantungJanin.value =
                                value.toString();
                            PrefPemeriksaan.saveDetakJantungJanin(
                                value.toString());
                          },
                        )),
                      ),
                      Obx(() => controller.detakJantungJanin.value == 'Ya'
                          ? CustomFormField(
                              title: 'Detak Jantung',
                              controller:
                                  controller.detakJantungJaninController,
                            )
                          : Container()),
                      Obx(() => controller.detakJantungJanin.value == 'Ya'
                          ? RichText(
                              text: TextSpan(
                                text: 'Jantung normal 120 - 160',
                                style:
                                    TextStyle(fontSize: 14.0, color: greyColor),
                              ),
                            )
                          : Container()),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Komplikasi Kehamilan *',
                        style: blackTextStyle.copyWith(
                          fontWeight: medium,
                        ),
                      ),
                      const SizedBox(
                        height: 8,
                      ),
                      MultiSelectDialogField(
                        items: controller.komplikasiKehamilan
                            .map((data) => MultiSelectItem<String>(data, data))
                            .toList(),

                        title: const Text("Komplikasi Kehamilan *"),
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
                        initialValue: controller.selectedKomplikasiKehamilan,
                        onConfirm: (results) {
                          controller.selectedKomplikasiKehamilan.value =
                              results;
                          controller.komplikasiKehamilanlainnya.value = results
                              .firstWhere((element) => element == 'Lainnya',
                                  orElse: () => '');
                          // controller.selectedKomplikasiKehamilan
                          //     .addAll(results);
                        },
                      ),
                      Obx(
                        () => controller.komplikasiKehamilanlainnya.value ==
                                'Lainnya'
                            ? CustomFormField(
                                controller: controller
                                    .komplikasiKehamilanLainnyaController,
                                title: 'Lainnya',
                              )
                            : Container(),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'HB',
                        controller: controller.dilakukanPemeriksaanHBController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != '') {
                            PrefPemeriksaan.saveDilakukanPemeriksaanHB(
                                int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Normal : >= 11 Gr/Dl',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Reduksi Gula Darah (mg/dL)',
                        controller: controller
                            .dilakukanPemeriksaanReduksiGulaDarahController,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != '') {
                            PrefPemeriksaan
                                .saveDilakukanPemeriksaanReduksiGulaDarah(
                                    int.parse(value));
                          }
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Kosongkan jika belum diperiksa',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pemeriksaan Protein Urin',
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
                              controller.proteinUrin.value.isNotEmpty
                                  ? controller.proteinUrin.value
                                  : 'Tidak diperiksa',
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Tidak diperiksa',
                            'Normal',
                            'Positif 1',
                            'Positif 2',
                            'Positif 3',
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
                            controller.proteinUrin.value = value.toString();
                            PrefPemeriksaan.saveDilakukanPemeriksaanProteinUrin(
                                value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pemeriksaan HIV',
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
                              controller.hiv.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Tidak diperiksa',
                            'Positif',
                            'Negatif',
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
                            controller.hiv.value = value.toString();
                            PrefPemeriksaan.saveDilakukanPemeriksaanHIV(
                                value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pemeriksaan Sifilis',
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
                              controller.sifilis.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Tidak diperiksa',
                            'Positif',
                            'Negatif',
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
                            controller.sifilis.value = value.toString();
                            PrefPemeriksaan.saveDilakukanPemeriksaanSifilis(
                                value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pemeriksaan HBsAg',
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
                              controller.hbsag.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Tidak diperiksa',
                            'Positif',
                            'Negatif',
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
                            controller.hbsag.value = value.toString();
                            PrefPemeriksaan.saveDilakukanPeeriksaanHBsAg(
                                value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pemeriksaan Malaria',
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
                              controller.malaria.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Tidak diperiksa',
                            'Positif',
                            'Negatif',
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
                            controller.malaria.value = value.toString();
                            PrefPemeriksaan.saveDilakukanPemeriksaanMalaria(
                                value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pemeriksaan TBC',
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
                              controller.tbc.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Tidak diperiksa',
                            'Positif',
                            'Negatif',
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
                            controller.tbc.value = value.toString();
                            PrefPemeriksaan.saveDilakukanPemeriksaanTBC(
                                value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pemeriksaan USG',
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
                              controller.usg.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Tidak diperiksa',
                            'Positif',
                            'Negatif',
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
                            controller.usg.value = value.toString();
                            PrefPemeriksaan.saveUSG(value.toString());
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Diagnosa *',
                        controller: controller.diagnosaController,
                        onChanged: (value) async {
                          PrefPemeriksaan.saveDiagnosa(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Keluhan Ibu',
                        controller: controller.keluhanIbuController,
                        onChanged: (value) async {
                          PrefPemeriksaan.saveKeluhanIbu(value);
                        },
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      CustomFillButton(
                        title: "Selanjutnya",
                        color: purpleColor,
                        onPressed: () async {
                          if (controller.tinggiFundusUteriController.text
                                  .isNotEmpty &&
                              controller.taksiranBeratJaninController.text
                                  .isNotEmpty &&
                              controller.diagnosaController.text.isNotEmpty &&
                              controller
                                  .selectedKomplikasiKehamilan.isNotEmpty &&
                              controller
                                  .dilakukanPemeriksaanReduksiGulaDarahController
                                  .text
                                  .isNotEmpty) {
                            Get.toNamed(Routes.PEMERIKSAANINPUT5);
                          } else {
                            CustomSnackBar.showToast(context,
                                "Inputan Pemeriksaan Kehamilan belum lengkap");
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
                          Get.toNamed(Routes.PEMERIKSAANINPUT3);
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
