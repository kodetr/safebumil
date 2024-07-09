import 'package:app/core/shared/pref_pemeriksaan.dart';
import 'package:app/features/info/controllers/info_controller.dart';
import 'package:app/theme/extention.dart';
import 'package:app/theme/light_color.dart';
import 'package:app/theme/snackbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../routes/app_pages.dart';
import '../../theme/text_styles.dart';
import '../../widget/buttons.dart';
import '../pasien/models/pasien.dart';

class InfoPage extends GetView<InfoController> {
  const InfoPage({super.key});

  Future<void> _openMap(String lat, String lng) async {
    Uri googleMapsUrl = Uri.parse("comgooglemaps://?center=$lat,$lng");
    Uri appleMapsUrl = Uri.parse("https://maps.apple.com/?q=$lat,$lng");

    if (await canLaunchUrl(googleMapsUrl)) {
      await launchUrl(googleMapsUrl);
    }
    if (await canLaunchUrl(appleMapsUrl)) {
      await launchUrl(appleMapsUrl);
    } else {
      throw "Couldn't launch URL";
    }
  }

  void _openWhatsApp(String nophone) async {
    Uri url = Uri.parse("https://wa.me/$nophone");
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    } else {
      throw 'Could not launch $url';
    }
  }

  @override
  Widget build(BuildContext context) {
    var resikoKspr = Get.arguments;
    return WillPopScope(
      onWillPop: () async {
        Get.offAllNamed(Routes.HOME);
        return false;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('$resikoKspr'),
        ),
        body: ListView(
          children: [
            FutureBuilder(
                future: controller.getPasienByResiko(resikoKspr!.toString()),
                builder: (context, snapshot) {
                  return Column(
                    children: [
                      Obx(
                        () => (controller.resikoResults.isEmpty)
                            ? const Center(
                                child: Text("Tidak ada data"),
                              )
                            : ListView.separated(
                                physics: const NeverScrollableScrollPhysics(),
                                scrollDirection: Axis.vertical,
                                shrinkWrap: true,
                                reverse: false,
                                padding: const EdgeInsets.all(10.0),
                                separatorBuilder: (context, index) {
                                  return const Divider(height: 1.0);
                                },
                                itemCount: controller.resikoResults.length,
                                itemBuilder: (context, index) {
                                  Pasien pasien =
                                      controller.resikoResults[index];

                                  return ListTile(
                                    tileColor: Colors.white,
                                    contentPadding: const EdgeInsets.symmetric(
                                        vertical: 0.0, horizontal: 5.0),
                                    leading: ClipRRect(
                                      borderRadius: const BorderRadius.all(
                                          Radius.circular(13)),
                                      child: Container(
                                        height: 55,
                                        width: 55,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(25),
                                          color: Colors.white, //randomColor(),
                                        ),
                                        child: Image.asset(
                                          'assets/images/profile.png',
                                          height: 50,
                                          width: 50,
                                          fit: BoxFit.contain,
                                        ),
                                      ),
                                    ),
                                    title: Text(pasien.nama!,
                                        style: TextStyles.title.bold),
                                    subtitle: Text(pasien.nik!),
                                    trailing: const Icon(
                                      Icons.keyboard_arrow_right,
                                      size: 30,
                                      color: LightColor.black,
                                    ),
                                    onTap: () {
                                      showDialog(
                                          context: context,
                                          builder: (context) {
                                            return AlertDialog(
                                              title: Text(pasien.nama!),
                                              content: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                mainAxisAlignment:
                                                    MainAxisAlignment.start,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  FutureBuilder(
                                                    future: controller.loadDesa(
                                                        pasien.desa_id!),
                                                    builder: (context,
                                                            snapshot) =>
                                                        Text(snapshot.hasData
                                                            ? snapshot.data!
                                                                .elementAt(0)
                                                            : ''),
                                                  ),
                                                  // Text(pasien.desa_id!),
                                                  const SizedBox(
                                                    height: 15,
                                                  ),
                                                  CustomFillButton(
                                                      color: LightColor.red,
                                                      title: 'View Data',
                                                      onPressed: () async {
                                                        if (await controller
                                                                .readIdPeriksaDetail(
                                                                    pasien.id!,
                                                                    resikoKspr) >
                                                            0) {
                                                          await PrefPemeriksaan
                                                              .saveIDPeriksa(await controller
                                                                  .readIdPeriksaDetail(
                                                                      pasien
                                                                          .id!,
                                                                      resikoKspr));
                                                          Get.toNamed(Routes
                                                              .PEMERIKSAANDETAIL);

                                                          print(await controller
                                                              .readIdPeriksaDetail(
                                                                  pasien.id!,
                                                                  resikoKspr));
                                                        } else {
                                                          CustomSnackBar
                                                              .showToast(
                                                            context,
                                                            'Data pemeriksaan belum ada',
                                                          );
                                                        }
                                                      }),
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  CustomFillButton(
                                                    color: LightColor.green,
                                                    title: 'Whatsapp',
                                                    onPressed: () async {
                                                      _openWhatsApp(
                                                          pasien.no_hp ?? '');
                                                    },
                                                  ),
                                                  const SizedBox(
                                                    height: 10,
                                                  ),
                                                  CustomFillButton(
                                                    color:
                                                        LightColor.blueBorder,
                                                    title: 'Google Map',
                                                    onPressed: () async {
                                                      _openMap(
                                                          pasien.lat.toString(),
                                                          pasien.long
                                                              .toString());
                                                    },
                                                  )
                                                ],
                                              ),
                                            );
                                          });
                                    },
                                  );
                                },
                              ),
                      ),
                    ],
                  );
                }),
          ],
        ),
      ),
    );
  }
}
