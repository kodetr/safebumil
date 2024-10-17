import 'package:app/theme/theme.dart';
import 'package:app/widget/buttons.dart';
import 'package:flutter/material.dart';

class ResultItem extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String phone;
  final VoidCallback? onTap;

  const ResultItem({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.phone,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        height: 172,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 2,
            color: whiteColor,
          ),
        ),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(
                    imageUrl,
                  ),
                ),
              ),
            ),
            const SizedBox(
              height: 13,
            ),
            Text(
              name,
              style: blackTextStyle.copyWith(
                fontSize: 16,
                fontWeight: medium,
              ),
            ),
            const SizedBox(
              height: 2,
            ),
            Text(
              phone,
              style: greyTextStyle.copyWith(fontSize: 12),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultItemFormPemantauan extends StatelessWidget {
  final ImageProvider widgetImage;
  final String name;
  // final String phone;
  final VoidCallback? onTap;

  const ResultItemFormPemantauan({
    super.key,
    required this.widgetImage,
    required this.name,
    // required this.phone,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Center(
        child: Container(
          width: MediaQuery.of(context).size.width,
          height: MediaQuery.of(context).size.height,
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: whiteColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              width: 2,
              color: whiteColor,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                height: 5,
              ),
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(image: widgetImage)),
              ),
              const SizedBox(
                height: 15,
              ),
              Text(
                name,
                textAlign: TextAlign.center,
                style: blackTextStyle.copyWith(
                  fontSize: 15,
                  fontWeight: medium,
                ),
              ),

              const SizedBox(
                height: 2,
              ),
              // Text(
              //   phone,
              //   style: greyTextStyle.copyWith(fontSize: 12),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultListExpenable extends StatelessWidget {
  final Widget? widget;

  const ResultListExpenable({
    super.key,
    this.widget,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(
        bottom: 10,
        top: 10,
      ),
      decoration: BoxDecoration(
        color: whiteColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          width: 2,
          color: whiteColor,
        ),
      ),
      child: widget,
    );
  }
}

class ResultKehamilan extends StatelessWidget {
  final String? hpht;
  final String? hpl;
  final String? riwayat_komplikasi_persalinan;
  final String? riwayat_penyakit;
  final String? riwayat_penyakit_keluarga;
  final String? riwayat_perilaku_resiko;
  final String? bb_sebelum_hamil;
  final String? tb;
  final String? imt;
  final String? riwayat_persalinan;
  final String? persalinan;
  final String? kehamilan;
  final String? keguguran;
  final String? anak_hidup;
  final String? jarak_kehamilan;
  final String? jarak_kehamilan_bulan;
  // final String? pernah_gagal_melahirkan;
  final String? title_button;
  final bool? lahir;
  final bool? abortus;
  final bool? statusAbortus;
  final VoidCallback? onTap;
  final VoidCallback? onTap_abortus;
  final VoidCallback? onTap_lahir;

  const ResultKehamilan({
    super.key,
    this.hpht,
    this.hpl,
    this.riwayat_komplikasi_persalinan,
    this.riwayat_penyakit,
    this.riwayat_penyakit_keluarga,
    this.riwayat_perilaku_resiko,
    this.bb_sebelum_hamil,
    this.tb,
    this.imt,
    this.riwayat_persalinan,
    this.persalinan,
    this.kehamilan,
    this.keguguran,
    this.anak_hidup,
    this.jarak_kehamilan,
    this.jarak_kehamilan_bulan,
    // this.pernah_gagal_melahirkan,
    this.title_button = 'Ubah Data',
    this.lahir = false,
    this.abortus = false,
    this.statusAbortus,
    this.onTap,
    this.onTap_abortus,
    this.onTap_lahir,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'HPHT :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$hpht',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'HPL :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$hpl',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riwayar Persalinan :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                Text(
                  '$riwayat_persalinan',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riwayat Komplikasi Persalinan :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$riwayat_komplikasi_persalinan',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riwayat Penyakit :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$riwayat_penyakit',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riwayat Penyakit Keluarga :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$riwayat_penyakit_keluarga',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Riwayat Perilaku Resiko :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$riwayat_perilaku_resiko',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'BB Sebelum Hamil :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$bb_sebelum_hamil',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'TB :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$tb',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'IMT :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$imt',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Persalinan :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$persalinan',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Kehamilan :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$kehamilan',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Keguguran :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$keguguran',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Anak Hidup :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$anak_hidup',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Jarak Kehamilan (Bulan) :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$jarak_kehamilan_bulan',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Jarak Kehamilan (Tahun) :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  '$jarak_kehamilan',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Status :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  statusAbortus == true ? 'Abortus' : 'Tidak Abortus',
                  style: greyTextStyle.copyWith(
                    fontSize: 13,
                    color: statusAbortus == true ? Colors.red : Colors.grey,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            // const SizedBox(
            //   height: 5,
            // ),
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Text(
            //       'Pernah Gagal Melahirkan :',
            //       style: blackTextStyle.copyWith(
            //         fontSize: 13,
            //         fontWeight: black,
            //       ),
            //     ),
            //     const SizedBox(
            //       width: 20,
            //     ),
            //     Text(
            //       '$pernah_gagal_melahirkan',
            //       style: greyTextStyle.copyWith(fontSize: 13),
            //     ),
            //   ],
            // ),
            const SizedBox(
              height: 30,
            ),
            CustomFillButton(
              color: Colors.green[400],
              title: '$title_button',
              onPressed: onTap,
            ),
            const SizedBox(
              height: 5,
            ),
            abortus == true
                ? CustomFillButton(
                    color: Colors.red[400],
                    title: 'Abortus',
                    onPressed: onTap_abortus,
                  )
                : Container(),
            abortus == true
                ? const SizedBox(
                    height: 5,
                  )
                : Container(),
            lahir == true
                ? CustomFillButton(
                    color: Colors.amber[400],
                    title: 'Lahir',
                    onPressed: onTap_lahir,
                  )
                : Container(),
          ],
        ),
      ),
    );
  }
}

class ResultPeriksa extends StatelessWidget {
  final String? usia_kehamilan;
  final String? trimester;
  final String? kunjungan;
  final String? tanggal_anc;
  final String? tanggal_anc_selanjutnya;
  final String? diperiksa_oleh;
  final String? bb_sekarang;
  final String? status_gizi;
  final String? pemeriksaan_fisik;
  final String? nadi;
  final String? respiratory_rate;
  final String? suhu_badan;
  final String? td_sis;
  final String? td_dias;
  final String? map;
  final String? tfu;
  final String? jumlah_janin;
  final String? kepala_masuk_pap;
  final String? detak_jantung_janin;
  final String? taksiran_berat_janin;
  final String? komplikasi_kehamilan;
  final String? periksa_hb;
  final String? periksa_protein_urin;
  final String? periksa_reduksi_gula_darah;
  final String? periksa_hiv;
  final String? periksa_sifilis;
  final String? periksa_hbsag;
  final String? periksa_malaria;
  final String? periksa_tbc;
  final String? usg;
  final String? letak_janin;
  final String? diagnosa;
  final String? keluhan_ibu;
  // final String? faktor_resiko_pre_eklampsia;
  // final String? faktor_resiko_kehamilan;
  final String? title_button;
  final VoidCallback? onTap;
  final bool? viewBtnUbah;
  final VoidCallback? onTapUbah;

  const ResultPeriksa({
    super.key,
    this.usia_kehamilan,
    this.trimester,
    this.kunjungan,
    this.tanggal_anc,
    this.tanggal_anc_selanjutnya,
    this.diperiksa_oleh,
    this.bb_sekarang,
    this.status_gizi,
    this.pemeriksaan_fisik,
    this.nadi,
    this.respiratory_rate,
    this.suhu_badan,
    this.td_sis,
    this.td_dias,
    this.map,
    this.tfu,
    this.jumlah_janin,
    this.kepala_masuk_pap,
    this.detak_jantung_janin,
    this.taksiran_berat_janin,
    this.komplikasi_kehamilan,
    this.periksa_hb,
    this.periksa_protein_urin,
    this.periksa_reduksi_gula_darah,
    this.periksa_hiv,
    this.periksa_sifilis,
    this.periksa_hbsag,
    this.periksa_malaria,
    this.periksa_tbc,
    this.usg,
    this.letak_janin,
    this.diagnosa,
    this.keluhan_ibu,
    // this.faktor_resiko_pre_eklampsia,
    // this.faktor_resiko_kehamilan,
    this.title_button = 'Ubah Data',
    this.onTap,
    this.viewBtnUbah = false,
    this.onTapUbah,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Usia Kehamilan :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$usia_kehamilan',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Trimester :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$trimester',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Kunjungan :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$kunjungan',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Tanggal ANC :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$tanggal_anc',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Tanggal ANC Selanjutnya :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$tanggal_anc_selanjutnya',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Diperiksa Oleh :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$diperiksa_oleh',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'BB Sekarang :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$bb_sekarang Kg',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Status Gizi :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$status_gizi Cm',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Pemeriksaan Fisik :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$pemeriksaan_fisik',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Nadi :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$nadi x/menit',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Respiratory Rate :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$respiratory_rate x/menit',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Suhu Badan :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$suhu_badan Celcius',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Tekanan Darah (Sis) :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$td_sis',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Tekanan Darah (Dias) :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$td_dias',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'MAP :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$map',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Tinggi Fundus Uteri :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$tfu',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Jumlah Janin :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$jumlah_janin',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Kepala Masuk PAP :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$kepala_masuk_pap',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Detak Jantung Janin :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$detak_jantung_janin',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Taksiran Berat Janin :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$taksiran_berat_janin',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.start,
            //   children: [
            //     Text(
            //       'Komplikasi Kehamilan :',
            //       style: blackTextStyle.copyWith(
            //         fontSize: 13,
            //         fontWeight: black,
            //       ),
            //     ),
            //     const Spacer(),
            //     Text(
            //       '$komplikasi_kehamilan',
            //       style: greyTextStyle.copyWith(fontSize: 13),
            //     ),
            //   ],
            // ),
            // const SizedBox(
            //   height: 5,
            // ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Periksa HB :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$periksa_hb',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Periksa Protein Urin :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$periksa_protein_urin',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Periksa Reduksi Gula Darah :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$periksa_reduksi_gula_darah',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Periksa HIV :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$periksa_hiv',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Periksa Sifilis :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$periksa_sifilis',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Periksa HBsAg :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$periksa_hbsag',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Periksa Malaria :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$periksa_malaria',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'periksa_tbc :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$periksa_tbc',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'USG :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$usg',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            // const SizedBox(
            //   height: 5,
            // ),
            // Row(
            //   mainAxisAlignment: MainAxisAlignment.start,
            //   children: [
            //     Text(
            //       'Letak Janin :',
            //       style: blackTextStyle.copyWith(
            //         fontSize: 13,
            //         fontWeight: black,
            //       ),
            //     ),
            //     const SizedBox(
            //       width: 10,
            //     ),
            //     Text(
            //       '$letak_janin',
            //       style: greyTextStyle.copyWith(fontSize: 13),
            //     ),
            //   ],
            // ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Diagnosa :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$diagnosa',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  'Keluhan Ibu :',
                  style: blackTextStyle.copyWith(
                    fontSize: 13,
                    fontWeight: black,
                  ),
                ),
                const Spacer(),
                Text(
                  '$keluhan_ibu',
                  style: greyTextStyle.copyWith(fontSize: 13),
                ),
              ],
            ),

            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Text(
            //       'Faktor Resiko Pre Eklampsia :',
            //       style: blackTextStyle.copyWith(
            //         fontSize: 13,
            //         fontWeight: black,
            //       ),
            //     ),
            //     const SizedBox(
            //       height: 5,
            //     ),
            //     Text(
            //       '$faktor_resiko_pre_eklampsia',
            //       style: greyTextStyle.copyWith(fontSize: 13),
            //     ),
            //   ],
            // ),
            // const SizedBox(
            //   height: 5,
            // ),
            // Column(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Text(
            //       'Faktor Resiko Kehamilan :',
            //       style: blackTextStyle.copyWith(
            //         fontSize: 13,
            //         fontWeight: black,
            //       ),
            //     ),
            //     const SizedBox(
            //       height: 5,
            //     ),
            //     Text(
            //       '$faktor_resiko_kehamilan',
            //       style: greyTextStyle.copyWith(fontSize: 13),
            //     ),
            //   ],
            // ),
            // const SizedBox(
            //   height: 5,
            // ),
            const SizedBox(
              height: 30,
            ),
            CustomFillButton(
              color: Colors.blue,
              title: '$title_button',
              onPressed: onTap,
            ),
            const SizedBox(
              height: 15,
            ),
            viewBtnUbah == true
                ? CustomFillButton(
                    color: Colors.green[400],
                    title: 'Ubah Data',
                    onPressed: onTapUbah,
                  )
                : Container(),
            const SizedBox(
              height: 5,
            ),
          ],
        ),
      ),
    );
  }
}

class ResultListKehamilan extends StatelessWidget {
  final int? no;
  final int? usiaIbu;
  final String? hariPertamaHaidTerakhir;
  final String? hariPerkiraanLahir;
  final double? imt;
  final VoidCallback? onTap;

  const ResultListKehamilan({
    super.key,
    this.no,
    this.usiaIbu,
    this.hariPertamaHaidTerakhir,
    this.hariPerkiraanLahir,
    this.imt,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        margin: const EdgeInsets.only(
          bottom: 20,
          top: 10,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 2,
            color: whiteColor,
          ),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: MediaQuery.of(context).size.width / 2,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(15),
                  color: getRandomColor(),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const SizedBox(
                      height: 13,
                    ),
                    const Spacer(),
                    Text(
                      '$no',
                      style: whiteTextStyle.copyWith(
                        fontSize: 30,
                        fontWeight: black,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'USIA IBU',
                      style: whiteTextStyle.copyWith(
                        fontSize: 12,
                        fontWeight: black,
                      ),
                    ),
                    Text(
                      '$usiaIbu',
                      style: whiteTextStyle.copyWith(
                        fontSize: 13,
                        fontWeight: black,
                      ),
                    ),
                    Text(
                      'Tahun',
                      style: whiteTextStyle.copyWith(
                        fontSize: 8,
                        fontWeight: black,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
              const SizedBox(
                width: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'HPHT',
                    style: blackTextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: medium,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    '$hariPertamaHaidTerakhir',
                    style: greyTextStyle.copyWith(fontSize: 15),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'HPL',
                    style: blackTextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: medium,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    '$hariPerkiraanLahir',
                    style: greyTextStyle.copyWith(fontSize: 15),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'IMT',
                    style: blackTextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: medium,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    '$imt',
                    style: greyTextStyle.copyWith(fontSize: 15),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultKehamilanDetail extends StatelessWidget {
  var namaIbu;
  var kecamatan;
  var alamat;
  var puskesmas;
  var pemeriksa1;
  var namaPemeriksa1;
  var pemeriksa2;
  var namaPemeriksa2;
  var keluhanibu;
  var catatanDiagnosa;
  var KunjunganKe;
  var UsiaKehamilan;
  var Trimester;
  var TglANC;
  var TglANCSelanjutnya;
  var LokasiScreening;
  var TB;
  var BB;
  var StatusGizi;
  var TDSis;
  var TDDa;
  var Nadi;
  var Respiratory;
  var Suhu;
  var PemeriksaaFIsik;
  var TinggiFundusUteri;
  var JumlahJanin;
  final DetakJantung;
  var Presentasi;
  var PosisiBagTerbawah;
  var TaksiranBeratJanin;
  var HB;
  var ProteinUrin;
  var ReduksiGuladarah;
  var HIV;
  var HBsAg;
  var TBC;
  var USG;
  var Sifilis;
  var Malaria;
  var MAP;
  var Desa;

  ResultKehamilanDetail({
    super.key,
    this.namaIbu = '',
    this.kecamatan = '',
    this.alamat = '',
    this.puskesmas = '',
    this.pemeriksa1 = '',
    this.namaPemeriksa1 = '',
    this.pemeriksa2 = '',
    this.namaPemeriksa2 = '',
    this.keluhanibu = '',
    this.catatanDiagnosa = '',
    this.KunjunganKe = '',
    this.UsiaKehamilan = 0,
    this.Trimester = '',
    this.TglANC = '',
    this.TglANCSelanjutnya = '',
    this.LokasiScreening = '',
    this.TB = 0,
    this.BB = 0,
    this.StatusGizi = 0,
    this.TDSis = 0,
    this.TDDa = 0,
    this.Nadi = 0,
    this.Respiratory = '',
    this.Suhu = 0,
    this.PemeriksaaFIsik = '',
    this.TinggiFundusUteri = '',
    this.JumlahJanin = 0,
    this.DetakJantung = '',
    this.Presentasi = '',
    this.PosisiBagTerbawah = '',
    this.TaksiranBeratJanin = '',
    this.HB = '',
    this.ProteinUrin = '',
    this.ReduksiGuladarah = '',
    this.HIV = '',
    this.HBsAg = '',
    this.TBC = '',
    this.USG = '',
    this.Sifilis = '',
    this.Malaria = '',
    this.MAP = '',
    this.Desa = '',
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 155,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            height: 130,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.green[100]),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Detai kehamilan ibu : $namaIbu',
                    style: blackTextStyle.copyWith(
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    'Desa : $Desa',
                    style: blackTextStyle.copyWith(
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    'Kecamatan : $kecamatan',
                    style: blackTextStyle.copyWith(
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    'Alamat : $alamat',
                    style: blackTextStyle.copyWith(
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    'Puskesmas : $puskesmas',
                    style: blackTextStyle.copyWith(
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            width: 155,
            margin: const EdgeInsets.only(
              bottom: 20,
              top: 10,
            ),
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 14,
            ),
            decoration: BoxDecoration(
              color: whiteColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                width: 2,
                color: whiteColor,
              ),
            ),
            child: SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'NAKES',
                    style: blackTextStyle.copyWith(
                      fontSize: 15,
                      fontWeight: extraBold,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const Divider(color: Colors.grey),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        'Pemeriksa 1',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$pemeriksa1',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        'Nama Pemeriksa 1',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$namaPemeriksa1',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        'Pemeriksa 2',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$pemeriksa2',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        'Nama Pemeriksa 2',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$namaPemeriksa2',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Keluhan ibu',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$keluhanibu',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Catatan Diagnosa :',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '$catatanDiagnosa',
                        style: greyTextStyle.copyWith(fontSize: 13),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    'DATA ANC',
                    style: blackTextStyle.copyWith(
                      fontSize: 15,
                      fontWeight: extraBold,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const Divider(color: Colors.grey),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        'Kunjungan Ke',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$KunjunganKe',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Usia Kehamilan',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$UsiaKehamilan Minggu',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Trimester',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$Trimester',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Tgl ANC',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$TglANC',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Tgl ANC Selanjutnya',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$TglANCSelanjutnya',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Lokasi Screening',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$LokasiScreening',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    'PEMERIKSAAN ANTROPOMETRI & FISIK',
                    style: blackTextStyle.copyWith(
                      fontSize: 15,
                      fontWeight: extraBold,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const Divider(color: Colors.grey),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        'TB',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$TB Cm',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'BB',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$BB Kg',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    child: Row(
                      children: [
                        Text(
                          'MAP',
                          style: blackTextStyle.copyWith(
                              fontSize: 13, fontWeight: black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$MAP',
                            style: greyTextStyle.copyWith(
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'Status Gizi',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$StatusGizi',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'TD (Sis)',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$TDSis',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'TD (Da)',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$TDDa',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Respiratory',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$Respiratory x/menit',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'Suhu',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$Suhu C',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'Pemeriksaan Fisik',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$PemeriksaaFIsik',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Nadi',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$Nadi x/menit',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    'PEMERIKSAAN KEHAMILAN',
                    style: blackTextStyle.copyWith(
                      fontSize: 15,
                      fontWeight: extraBold,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const Divider(color: Colors.grey),
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    children: [
                      Text(
                        'Tinggi Fundus Uteri',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$TinggiFundusUteri',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Jumlah Janin',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$JumlahJanin',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Detak Jantung',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$DetakJantung',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Presentasi',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$Presentasi',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Posisi Bag. Terbawah',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$PosisiBagTerbawah',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'Taksiran Berat Janin',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$TaksiranBeratJanin',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    'PEMERIKSAAN LAB',
                    style: blackTextStyle.copyWith(
                      fontSize: 15,
                      fontWeight: extraBold,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const Divider(color: Colors.grey),
                  const SizedBox(
                    height: 10,
                  ),
                  Container(
                    // color: HB! < 11 ? Colors.red : Colors.white,
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'HB',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              // color: HB! < 11 ? Colors.black : null),
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$HB',
                            style: greyTextStyle.copyWith(
                                fontSize: 13,
                                // color: HB! < 11 ? Colors.black : Colors.grey),
                                color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'Protein Urin',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$ProteinUrin',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'Reduksi Guladarah',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$ReduksiGuladarah',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'HIV',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$HIV',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'HBsAg',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$HBsAg',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'TBC',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$TBC',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Row(
                    children: [
                      Text(
                        'USG',
                        style: blackTextStyle.copyWith(
                          fontSize: 13,
                          fontWeight: black,
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(left: 10),
                        child: Text(
                          '$USG',
                          style: greyTextStyle.copyWith(fontSize: 13),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'Sifilis',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$Sifilis',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Container(
                    color: Colors.white,
                    child: Row(
                      children: [
                        Text(
                          'Malaria',
                          style: blackTextStyle.copyWith(
                              fontSize: 13,
                              fontWeight: black,
                              color: Colors.black),
                        ),
                        const Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(left: 10),
                          child: Text(
                            '$Malaria',
                            style: greyTextStyle.copyWith(
                                fontSize: 13, color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ResultPemeriksaan extends StatelessWidget {
  final String? kunjungan;
  final String? tingkatResiko;
  final String? resikoKSPR;
  final String? TanggalANC;
  final String? TanggalSelanjutnya;
  final VoidCallback? onTap;

  const ResultPemeriksaan({
    super.key,
    this.kunjungan,
    this.tingkatResiko,
    this.resikoKSPR,
    this.TanggalANC,
    this.TanggalSelanjutnya,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        margin: const EdgeInsets.only(
          bottom: 20,
          top: 10,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 2,
            color: whiteColor,
          ),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                  width: 80,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(15),
                    color: getRandomColor(),
                  ),
                  child: Center(
                    child: Text(
                      '$kunjungan',
                      style: whiteTextStyle.copyWith(
                        fontSize: 25,
                        fontWeight: black,
                      ),
                    ),
                  )),
              const SizedBox(
                width: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tingkat KSPR',
                    style: blackTextStyle.copyWith(
                      fontSize: 14,
                      fontWeight: black,
                    ),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    '$resikoKSPR',
                    style: greyTextStyle.copyWith(fontSize: 13),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'ANC',
                    style: blackTextStyle.copyWith(
                      fontSize: 14,
                      fontWeight: black,
                    ),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    '$TanggalANC',
                    style: greyTextStyle.copyWith(fontSize: 13),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'ANC Selanjutnya',
                    style: blackTextStyle.copyWith(
                      fontSize: 14,
                      fontWeight: black,
                    ),
                  ),
                  const SizedBox(
                    height: 3,
                  ),
                  Text(
                    '$TanggalSelanjutnya',
                    style: greyTextStyle.copyWith(fontSize: 13),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ResultListPemeriksaan extends StatelessWidget {
  final int? no;
  final String? hariPertamaHaidTerakhir;
  final String? hariPerkiraanLahir;
  final VoidCallback? onTap;

  const ResultListPemeriksaan({
    super.key,
    this.no,
    this.hariPertamaHaidTerakhir,
    this.hariPerkiraanLahir,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 155,
        margin: const EdgeInsets.only(
          bottom: 20,
          top: 10,
        ),
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: whiteColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            width: 2,
            color: whiteColor,
          ),
        ),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 80,
                height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(15),
                  color: getRandomColor(),
                ),
                child: Center(
                    child: Text(
                  '$no',
                  style: whiteTextStyle.copyWith(
                    fontSize: 35,
                    fontWeight: black,
                  ),
                )),
              ),
              const SizedBox(
                width: 20,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'HPHT',
                    style: blackTextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: medium,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    '$hariPertamaHaidTerakhir',
                    style: greyTextStyle.copyWith(fontSize: 12),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    'HPL',
                    style: blackTextStyle.copyWith(
                      fontSize: 16,
                      fontWeight: medium,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    '$hariPerkiraanLahir',
                    style: greyTextStyle.copyWith(fontSize: 12),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
