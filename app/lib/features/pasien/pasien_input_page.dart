import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/features/pasien/controllers/pasien_input_controller.dart';
import 'package:app/features/pasien/models/kecamatan.dart';
import 'package:app/features/pasien/models/puskesmas.dart';
import 'package:app/routes/app_pages.dart';
import 'package:app/theme/snackbar.dart';
import 'package:app/theme/theme.dart';
import 'package:app/widget/buttons.dart';
import 'package:app/widget/forms.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class PasienInputPage extends GetView<PasienInputController> {
  const PasienInputPage({super.key});

  @override
  Widget build(BuildContext context) {
    controller.loadData();
    return WillPopScope(
      onWillPop: () async {
        // Get.toNamed(Routes.PASIEN);
        Get.back();
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(Get.arguments != null ? 'UBAH PASIEN' : 'INPUT PASIEN'),
          leading: IconButton(
            onPressed: () {
              Get.toNamed(Routes.PASIEN);
            },
            icon: Icon(
              Icons.arrow_back,
              color: blackColor,
            ),
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.gps_fixed),
              onPressed: () async {
                showLoaderDialog(context);
                await controller.currentLocation(context);
                Get.back();
              },
            ),
          ],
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
                        title: 'Nama Ibu *',
                        controller: controller.namaIbuControl,
                        onChanged: (value) async {
                          if (Get.arguments != null) {
                            PrefPasien.saveNamaIbu(value);
                          } else {
                            value = "";
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'NIK *',
                        controller: controller.nomorKTPNIKControl,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          if (value != '') {
                            PrefPasien.saveNomorKTPNIK(value);

                            PrefPasien.saveTanggalLahir(
                                controller.getTanggalLahirFromNIK(value));
                            controller.tanggalLahirControl.text =
                                controller.getTanggalLahirFromNIK(value);
                          }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'No. KK',
                        controller: controller.nomorKartuKeluargaControl,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          PrefPasien.saveNomorKartuKeluarga(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'No. BPJS',
                        controller: controller.noBPJSControl,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          PrefPasien.saveNoBPJS(value);
                        },
                      ),
                      const SizedBox(
                        height: 3,
                      ),
                      RichText(
                        text: TextSpan(
                          text: 'Kosongkan jika tidak menggunakan BPJS',
                          style: TextStyle(fontSize: 14.0, color: greyColor),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'No HP / Wa Pasien',
                        controller: controller.noHPNoWaControl,
                        inputType: TextInputType.phone,
                        onChanged: (value) async {
                          PrefPasien.saveNoHPNoWa(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Usia Menikah Pertama',
                        controller: controller.usiapertamaMenikahControl,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          PrefPasien.saveUsiaPertamaMenikah(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Pernikahan ke-',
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
                              controller.pernikahanke.value.isNotEmpty
                                  ? controller.pernikahanke.value
                                  : 'Pilih..',
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: ['1', '2', '3', '4', '5'].map((value) {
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
                            controller.pernikahanke.value = value.toString();
                            PrefPasien.savePernikahanKe(
                                int.parse(value.toString()));
                          },
                        )),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Tanggal Lahir *',
                        controller: controller.tanggalLahirControl,
                        readOnly: true,
                        filled: true,
                        onTap: () async {
                          // DateTime? pickerDate = await showDatePicker(
                          //   context: context,
                          //   initialDate: DateTime.now(),
                          //   firstDate: DateTime(2000),
                          //   lastDate: DateTime(2101),
                          // );

                          // if (pickerDate != null) {
                          //   String formatDate1 =
                          //       DateFormat('yyyy-MM-dd').format(pickerDate);

                          //   controller.tanggalLahirControl.text = formatDate1;

                          //   PrefPasien.saveTanggalLahir(formatDate1);
                          // }
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Nama Suami / Pendamping *',
                        controller: controller.namaSuamiControl,
                        onChanged: (value) async {
                          PrefPasien.saveNamaSuami(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'No HP / WA Suami / Pendamping *',
                        controller: controller.noHPWASuamiControl,
                        inputType: TextInputType.phone,
                        onChanged: (value) async {
                          PrefPasien.saveNoHPWASuami(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Golongan Darah *',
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
                              controller.gologanDarah.value,
                              style: blackTextStyle.copyWith(
                                fontWeight: medium,
                              ),
                            ),
                          ),
                          isDense: true,
                          isExpanded: true,
                          items: [
                            'Tidak Diketahui',
                            'A',
                            'B',
                            'AB',
                            'O',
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
                            controller.gologanDarah.value = value.toString();
                            PrefPasien.saveGolonganDarah(value.toString());
                          },
                        )),
                      ),
                      Obx(() => controller.gologanDarah.value !=
                              'Tidak Diketahui'
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const SizedBox(
                                  height: 16,
                                ),
                                Text(
                                  'Rhesus *',
                                  style: blackTextStyle.copyWith(
                                    fontWeight: medium,
                                  ),
                                ),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 100,
                                      height: 50,
                                      child: ListTile(
                                        title: Text(
                                          '+',
                                          style: blackTextStyle.copyWith(
                                            fontWeight: regular,
                                          ),
                                        ),
                                        leading: Obx(
                                          () => Radio(
                                            activeColor: purpleColor,
                                            value: controller.rhesus[0],
                                            groupValue: controller
                                                .selectRadioRhesus.value,
                                            onChanged: (value) {
                                              controller
                                                  .onClickRadioRhesus(value);
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      width: 100,
                                      height: 50,
                                      child: ListTile(
                                        title: Text(
                                          '-',
                                          style: blackTextStyle.copyWith(
                                            fontWeight: regular,
                                          ),
                                        ),
                                        leading: Obx(
                                          () => Radio(
                                            activeColor: purpleColor,
                                            value: controller.rhesus[1],
                                            groupValue: controller
                                                .selectRadioRhesus.value,
                                            onChanged: (value) {
                                              controller
                                                  .onClickRadioRhesus(value);
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            )
                          : Container()),
                      const SizedBox(
                        height: 16,
                      ),
                      const Divider(
                        // height: 3,
                        thickness: 2,
                        color: Colors.grey,
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Puskesmas',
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
                          child: FutureBuilder(
                              future: controller.getAllPuskesmas(),
                              builder: (context, snapshot) =>
                                  DropdownButton<Puskesmas>(
                                    hint: Obx(
                                      () => controller.puskesmas.value.isEmpty
                                          ? Text(
                                              'Pilih..',
                                              style: blackTextStyle.copyWith(
                                                fontWeight: medium,
                                              ),
                                            )
                                          : Text(
                                              controller.puskesmas.value,
                                              style: blackTextStyle.copyWith(
                                                fontWeight: medium,
                                              ),
                                            ),
                                    ),
                                    isDense: true,
                                    isExpanded: true,
                                    items: controller.allPuskesmas.map((value) {
                                      return DropdownMenuItem<Puskesmas>(
                                        value: value,
                                        child: Text(
                                          '${value.nama}',
                                          style: blackTextStyle.copyWith(
                                              fontWeight: medium),
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (value) async {
                                      Puskesmas pus = value!;

                                      controller.puskesmas.value = pus.nama!;

                                      PrefPasien.savePuskesmas(pus.nama!);
                                      PrefPasien.saveIdPuskesmas(pus.id!);

                                      await controller.getAllDesa();
                                    },
                                  )),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      Text(
                        'Desa',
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
                          child: Obx(
                            () => DropdownButton(
                              hint: controller.desa.value.isEmpty
                                  ? Text(
                                      'Pilih..',
                                      style: blackTextStyle.copyWith(
                                        fontWeight: medium,
                                      ),
                                    )
                                  : Text(
                                      controller.desa.value,
                                      style: blackTextStyle.copyWith(
                                        fontWeight: medium,
                                      ),
                                    ),
                              isDense: true,
                              isExpanded: true,
                              items: controller.allDesa.map((value) {
                                return DropdownMenuItem(
                                  value: value.desa,
                                  child: Text(
                                    '${value.desa}',
                                    style: blackTextStyle.copyWith(
                                        fontWeight: medium),
                                  ),
                                );
                              }).toList(),
                              onChanged: (value) async {
                                controller.setSelectedDesa(value.toString());
                                PrefPasien.saveDesa(value.toString());

                                controller.getItemDesa();
                              },
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Lat',
                        filled: true,
                        controller: controller.latControl,
                        inputType: TextInputType.number,
                        readOnly: true,
                        onChanged: (value) async {
                          // PrefPasien.saveLat(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Long',
                        filled: true,
                        controller: controller.longControl,
                        readOnly: true,
                        inputType: TextInputType.number,
                        onChanged: (value) async {
                          PrefPasien.saveLong(value);
                        },
                      ),
                      const SizedBox(
                        height: 16,
                      ),
                      CustomFormField(
                        title: 'Alamat',
                        controller: controller.alamatControl,
                        onChanged: (value) async {
                          PrefPasien.saveAlamat(value);
                        },
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Obx(
                        () => CustomFillButton(
                          color: purpleColor,
                          title: controller.isLoading.isFalse
                              ? Get.arguments != null
                                  ? "Ubah"
                                  : "Simpan"
                              : "Tunggu...",
                          onPressed: () async {
                            CustomSnackBar.showConfirmationDialog(context,
                                'Yakin ingin ${Get.arguments != null ? "Ubah" : "Simpan"}!',
                                () async {
                              Get.back();

                              if (controller.isLoading.isFalse) {
                                controller.save(context);
                              }
                            });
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

  showLoaderDialog(BuildContext context) {
    AlertDialog alert = AlertDialog(
      content: Row(
        children: [
          const CircularProgressIndicator(),
          Container(
              margin: const EdgeInsets.only(left: 7),
              child: const Text("Cari Lokasi ...")),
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
}
