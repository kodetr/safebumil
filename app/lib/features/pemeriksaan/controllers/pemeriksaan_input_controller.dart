import 'dart:convert';

import 'package:app/core/helper/sql_helper.dart';
import 'package:app/core/shared/pref_kehamilan.dart';
import 'package:app/core/shared/pref_pasien.dart';
import 'package:app/core/shared/pref_pemeriksaan.dart';
import 'package:app/core/util/auth_manager.dart';
import 'package:app/core/util/cache_manager.dart';
import 'package:app/features/pasien/models/kader.dart';
import 'package:app/features/pemeriksaan/controllers/pemeriksaan_controller.dart';
import 'package:app/features/pemeriksaan/models/periksa_details.dart';
import 'package:app/theme/snackbar.dart';
import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:sqflite/sqflite.dart';
import 'package:intl/intl.dart';

class PemeriksaanInputController extends GetxController with CacheManager {
  final AuthenticationManager _authmanager = Get.put(AuthenticationManager());

  SQLHelper database = SQLHelper.instance;
  final PemeriksaanController pemeriksaanC = Get.find();

  RxBool isLoading = false.obs;
  RxList<Kader> allKader = <Kader>[].obs;
  Kader selectedIdPemeriksa = Kader();
  final namaIbuController = TextEditingController();
  final hPHTController = TextEditingController();
  final hPLController = TextEditingController();
  final usiaKehamilanController = TextEditingController();
  final trimesterController = TextEditingController();
  final kunjungan = ''.obs;
  final tanggalANCController = TextEditingController();
  final tanggalANCSelanjutnyaController = TextEditingController();
  final diperiksaOleh = ''.obs;
  final diperiksaOlehController = TextEditingController();
  // final namaPemeriksaController = TextEditingController();
  final bBSekarangController = TextEditingController();
  final statusGiziController = TextEditingController();
  final dataPemeriksaanFisik = ''.obs;
  final keteranganPemeriksaanFisikController = TextEditingController();
  final nadiController = TextEditingController();
  final respiratoryRateController = TextEditingController();
  final suhuBadanController = TextEditingController();
  final tekananDarahSisController = TextEditingController();
  final tekananDarahDiasController = TextEditingController();
  final mapController = TextEditingController();
  final tinggiFundusUteriController = TextEditingController();
  final taksiranBeratJaninController = TextEditingController();
  final dilakukanPemeriksaanHBController = TextEditingController();
  final dilakukanPemeriksaanReduksiGulaDarahController =
      TextEditingController();
  final detakJantungJaninController = TextEditingController();

  final diagnosaController = TextEditingController();
  final keluhanIbuController = TextEditingController();
  final namaPemeriksa1Controller = TextEditingController();
  final namaPemeriksa2Controller = TextEditingController();

  final komplikasiKehamilanLainnyaController = TextEditingController();
  RxString komplikasiKehamilanlainnya = ''.obs;

  final kader = ''.obs;
  RxInt usiaIbu = 0.obs;
  RxDouble imt = 0.0.obs;

  RxList selectedKomplikasiKehamilan = [].obs;
  RxString jumlahJanin = ''.obs;
  RxString kepalaMasukPAP = ''.obs;
  RxString letakJanin = ''.obs;
  RxString detakJantungJanin = ''.obs;
  RxString proteinUrin = ''.obs;
  RxString hiv = ''.obs;
  RxString sifilis = ''.obs;
  RxString hbsag = ''.obs;
  RxString malaria = ''.obs;
  RxString tbc = ''.obs;
  RxString usg = ''.obs;
  final IDPERIKSA = 0.obs;

  RxList komplikasiKehamilan = [
    'HDK',
    'Abortus',
    'Infeksi',
    'KPD',
    'Antepartum Bleeding',
    'Pre Eklampsia',
    'Hiperemesis Gravidarum',
    'Obesitas',
    'KEK',
    'Lainnya',
  ].obs;

  RxList faktorResikoPreEklampsia = [].obs;
  // TODO: Faktor Risiko Pre Eklampsia
  // kehamilan dengan teknologi reproduksi berbantu
  RxBool isChecked1 = false.obs; // centang manual

  // usia >35 tahun
  RxBool isChecked2 = false.obs;
  // nulipara
  RxBool isChecked3 = false.obs;
  // riwayat preklamsia pada ibu atau saudara perempuan
  RxBool isChecked4 = false.obs;
  // obesitas sebelum hamil
  RxBool isChecked5 = false.obs;
  // multipara dengan riwayat preeklamsia sebelumnya
  RxBool isChecked6 = false.obs;
  // kehamilan multiple
  RxBool isChecked7 = false.obs;
  // diabetes dalam kehamilan
  RxBool isChecked8 = false.obs;
  // hipertensi kronik
  RxBool isChecked9 = false.obs;

  RxList faktorResikoKehamilan = [].obs;
// TODO: Faktor Risiko Pre Eklampsia
//  KEK (Kekurangan Energi Kronis) / LILA kurang dari 23,5cm
  RxBool isChecked10 = false.obs;
//  Suhu diluar batas normal
  RxBool isChecked11 = false.obs;
// Tekanan Darah Sistolik > 140
  RxBool isChecked12 = false.obs;
//  Tekanan Darah Diastolik < 70
  RxBool isChecked13 = false.obs;
//  Status gizi buruk
  RxBool isChecked14 = false.obs;
//  Detak jantung jantung janin diluar batas normal
  RxBool isChecked15 = false.obs;
//  anemia
  RxBool isChecked16 = false.obs;
//  protein urine diluar batas normal
  RxBool isChecked17 = false.obs;
//  Gula Darah diluar batas normal
  RxBool isChecked18 = false.obs;
//  HIV+
  RxBool isChecked19 = false.obs;
// Sifilis+
  RxBool isChecked20 = false.obs;
//HepB+
  RxBool isChecked21 = false.obs;
// serologi+
  RxBool isChecked22 = false.obs;
// penyakit malaria pada ibu hamil
  RxBool isChecked23 = false.obs;
// tubercolosis
  RxBool isChecked24 = false.obs;
// sesak, batuk berulang
  RxBool isChecked25 = false.obs;

  @override
  void onInit() {
    loadData();
    super.onInit();
  }

  Future<void> loadData() async {
    PrefPemeriksaan.saveNamaPemeriksa1('${_authmanager.getNama()}');
    // var idIbu = await PrefFormulirPemantauan.readIDIbu();
    // var namaIbu = await PrefFormulirPemantauan.readNamaIbu();
    // var hPHT = await PrefFormulirPemantauan.readHPHT();
    // var hPL = await PrefFormulirPemantauan.readHPL();
    var usiaKehamilan = await PrefPemeriksaan.readUsiaKehamilan();
    var trimester = await PrefPemeriksaan.readTrimester();
    // var kun = await PrefPemeriksaan.readKunjungan();
    // var tanggalANC = await PrefPemeriksaan.readTanggalANC();
    // var tanggalANCSelanjutnya =
    //     await PrefPemeriksaan.readTanggalANCSelanjutnya();
    var dipOleh = await PrefPemeriksaan.readDiperiksaOleh();
    var namaPemeriksa1 = await PrefPemeriksaan.readNamaPemeriksa1();
    var namaPemeriksa2 = await PrefPemeriksaan.readNamaPemeriksa2();
    var bBSekarang = await PrefPemeriksaan.readBBSekarang();
    var statusGizi = await PrefPemeriksaan.readStatusGizi();
    var dPemeriksaanFisik = await PrefPemeriksaan.readDataPemeriksaanFisik();
    var dKesimpulanFisik =
        await PrefPemeriksaan.readKesimpulanDataPemeriksaanFisik();
    var nadi = await PrefPemeriksaan.readNadi();
    var respiratoryRate = await PrefPemeriksaan.readRespiratoryRate();
    var suhuBadan = await PrefPemeriksaan.readSuhuBadan();
    var tekananDarahSis = await PrefPemeriksaan.readTekananDarahSis();
    var tekananDarahDias = await PrefPemeriksaan.readTekananDarahDias();
    var map = await PrefPemeriksaan.readMap();
    var tinggiFundusUteri = await PrefPemeriksaan.readTinggiFundusUteri();
    var jJanin = await PrefPemeriksaan.readJumlahJanin();
    var kmp = await PrefPemeriksaan.readKepalaMasukPAP();
    var lj = await PrefPemeriksaan.readLetakJanin();
    var djj = await PrefPemeriksaan.readDetakJantungJanin();
    // var kKehamilanSaatIni =
    //     await PrefPemeriksaan.readKomplikasiKehamilanSaatIni();
    var dilakukanPemeriksaanHB =
        await PrefPemeriksaan.readDilakukanPemeriksaanHB();
    var dilakukanPemeriksaanProteinUrin =
        await PrefPemeriksaan.readDilakukanPemeriksaanProteinUrin();
    var dilakukanPemeriksaanReduksiGulaDarah =
        await PrefPemeriksaan.readDilakukanPemeriksaanReduksiGulaDarah();
    var dilakukanPemeriksaanHIV =
        await PrefPemeriksaan.readDilakukanPemeriksaanHIV();
    var dilakukanPemeriksaanSifilis =
        await PrefPemeriksaan.readDilakukanPemeriksaanSifilis();
    var dilakukanPeeriksaanHBsAg =
        await PrefPemeriksaan.readDilakukanPeeriksaanHBsAg();
    var dilakukanPemeriksaanMalaria =
        await PrefPemeriksaan.readDilakukanPemeriksaanMalaria();
    var dilakukanPemeriksaanTBC =
        await PrefPemeriksaan.readDilakukanPemeriksaanTBC();
    var uSG = await PrefPemeriksaan.readUSG();
    var diagnosa = await PrefPemeriksaan.readDiagnosa();
    var keluhanIbu = await PrefPemeriksaan.readKeluhanIbu();
    var taksiranBeratJanin = await PrefPemeriksaan.readTaksiranBeratJanin();

    // idPasienController.text = PrefFormulirPemantauan.readIDPasien().toString();
    // namaIbuController.text = PrefFormulirPemantauan.readNamaIbu().toString();
    // hPHTController.text = kehamilan.hariPertamaHaidTerakhir!;
    // hPLController.text = kehamilan.hariPerkiraanLahir!;

    usiaKehamilanController.text = usiaKehamilan.toString();
    trimesterController.text = trimester;

    // tanggalANCController.text = tanggalANC;
    // tanggalANCSelanjutnyaController.text = tanggalANCSelanjutnya;
    if (diperiksaOleh.value == 'Lainnya') {
      diperiksaOlehController.text = dipOleh;
    } else {
      diperiksaOleh.value = dipOleh;
    }
    // kader.value = namaPemeriksa;
    namaPemeriksa1Controller.text = namaPemeriksa1;

    namaPemeriksa2Controller.text = namaPemeriksa2;
    bBSekarangController.text = bBSekarang.toString();
    statusGiziController.text = statusGizi.toString();
    dataPemeriksaanFisik.value = dPemeriksaanFisik;
    keteranganPemeriksaanFisikController.text = dKesimpulanFisik;
    nadiController.text = nadi.toString();
    respiratoryRateController.text = respiratoryRate.toString();
    suhuBadanController.text = suhuBadan.toString();
    tekananDarahSisController.text = tekananDarahSis.toString();
    tekananDarahDiasController.text = tekananDarahDias.toString();
    mapController.text = map.toString();
    tinggiFundusUteriController.text = tinggiFundusUteri.toString();
    taksiranBeratJaninController.text = taksiranBeratJanin.toString();
    jumlahJanin.value = jJanin.toString();
    kepalaMasukPAP.value = kmp.toString();
    letakJanin.value = lj.toString();
    detakJantungJanin.value = djj.toString();
    proteinUrin.value = dilakukanPemeriksaanProteinUrin.toString();
    hiv.value = dilakukanPemeriksaanHIV.toString();
    sifilis.value = dilakukanPemeriksaanSifilis.toString();
    hbsag.value = dilakukanPeeriksaanHBsAg.toString();
    malaria.value = dilakukanPemeriksaanMalaria.toString();
    tbc.value = dilakukanPemeriksaanTBC.toString();
    usg.value = uSG.toString();

    dilakukanPemeriksaanHBController.text = dilakukanPemeriksaanHB.toString();
    dilakukanPemeriksaanReduksiGulaDarahController.text =
        dilakukanPemeriksaanReduksiGulaDarah.toString();
    keluhanIbuController.text = keluhanIbu;
    diagnosaController.text = diagnosa;
    // kunjungan.value = kun;

    await getDataPasiendanKehamilan();
    await usiaKehamilandanTrimester();
    loadKunjunganANCSelanjutnya();

    // saveInputPemeriksaan();

    await faktorResikoPreEklampsiaCheck();
    await faktorResikoKehamilanCheck();

    // otomatis isi kunjungan tanpa perlu isi
    // List data = await kunjunganMax(await PrefPasien.readIDPasien());
    // for (var element in data) {
    //   if (element['max_kunjungan'] != null) {
    //     int sub = int.parse(element['max_kunjungan'].substring(1));
    //     kunjungan.value = 'K${sub + 1}'.toString();
    //     PrefPemeriksaan.saveKunjungan(kunjungan.value);
    //   } else {
    //     kunjungan.value = 'K1';
    //     PrefPemeriksaan.saveKunjungan('1');
    //   }
    // }

    if (Get.arguments != null) {
      PeriksaDetail pd = Get.arguments;
      await PrefPemeriksaan.saveTAG(0);

      Database db = await database.db;
      List<Map<String, dynamic>> dataPeriksa = await db.query(
        "tbl_periksa",
        where: 'id=?',
        whereArgs: [pd.periksa_id],
      );

      for (var el in dataPeriksa) {
        tanggalANCController.text = el['tanggal_anc'].toString();
        // PrefPemeriksaan.saveTanggalANC(el['tanggal_anc'].toString());
        tanggalANCSelanjutnyaController.text =
            el['tanggal_anc_selanjutnya'].toString();
        // PrefPemeriksaan.saveTanggalANCSelanjutnya(
        //     el['tanggal_anc_selanjutnya'].toString());
      }

      await PrefPemeriksaan.saveIDPeriksa(int.parse(pd.periksa_id.toString()));

      // PrefPemeriksaan.saveDiperiksaOleh();
      // PrefPemeriksaan.saveNamaPemeriksa(diperiksaOleh.value);
      await PrefPemeriksaan.saveBBSekarang(pd.bb_sekarang.toString());
      await PrefPemeriksaan.saveStatusGizi(
          double.parse(pd.status_gizi.toString()));
      PrefPemeriksaan.saveDataPemeriksaanFisik(pd.pemeriksaan_fisik ?? '');
      PrefPemeriksaan.saveNadi(double.parse(pd.nadi.toString()).toInt());
      PrefPemeriksaan.saveRespiratoryRate(
          double.parse(pd.respiratory_rate.toString()).toInt());
      PrefPemeriksaan.saveSuhuBadan(double.parse(pd.suhu_badan.toString()));
      PrefPemeriksaan.saveTekananDarahSis(
          double.parse(pd.td_sis.toString()).toInt());
      PrefPemeriksaan.saveTekananDarahDias(
          double.parse(pd.td_dias.toString()).toInt());
      PrefPemeriksaan.saveMap(double.parse(pd.map.toString()));
      PrefPemeriksaan.saveTinggiFundusUteri(
          double.parse(pd.tfu.toString()).toInt());

      if (pd.kepala_masuk_pap.toString() == '+') {
        PrefPemeriksaan.saveKepalaMasukPAP('Ya');
      } else if (pd.kepala_masuk_pap.toString() == '-') {
        PrefPemeriksaan.saveKepalaMasukPAP('Tidak');
      } else {
        PrefPemeriksaan.saveKepalaMasukPAP('Belum diketahui');
      }

      if (jumlahJanin.value == '1') {
        PrefPemeriksaan.saveJumlahJanin('Tunggal');
      } else if (jumlahJanin.value == '2') {
        PrefPemeriksaan.saveJumlahJanin('Ganda');
      } else if (jumlahJanin.value == '3') {
        PrefPemeriksaan.saveJumlahJanin('>2');
      } else {
        PrefPemeriksaan.saveJumlahJanin('Belum diketahui');
      }

      PrefPemeriksaan.saveTaksiranBeratJanin(double.parse(
              pd.taksiran_berat_janin == null
                  ? '0'
                  : pd.taksiran_berat_janin.toString())
          .toInt());
      if (pd.letak_janin == 'null') {
        PrefPemeriksaan.saveLetakJanin('Belum diketahui');
      } else {
        PrefPemeriksaan.saveLetakJanin(pd.letak_janin.toString());
      }

      if (pd.detak_jantung_janin.toString() == '+') {
        PrefPemeriksaan.saveDetakJantungJanin('Ya');
      } else if (pd.detak_jantung_janin.toString() == '-') {
        PrefPemeriksaan.saveDetakJantungJanin('Tidak');
      } else {
        PrefPemeriksaan.saveDetakJantungJanin('Belum diketahui');
      }

// TODO BELUM BISA
      // PrefPemeriksaan.saveKomplikasiKehamilanSaatIni(
      //     jsonEncode(pd.komplikasi_kehamilan));

      PrefPemeriksaan.saveDilakukanPemeriksaanHB(
          int.parse(pd.periksa_hb.toString()));
      PrefPemeriksaan.saveDilakukanPemeriksaanReduksiGulaDarah(int.parse(
          pd.periksa_reduksi_gula_darah == null
              ? '0'
              : pd.periksa_reduksi_gula_darah.toString()));

      proteinUrin.value = pd.periksa_protein_urin == null
          ? 'Tidak diperiksa'
          : pd.periksa_protein_urin == '+'
              ? 'Positif'
              : 'Negatif';

      if (pd.periksa_protein_urin.toString() == '+') {
        PrefPemeriksaan.saveDilakukanPemeriksaanProteinUrin('Positif');
      } else if (pd.periksa_protein_urin.toString() == '-') {
        PrefPemeriksaan.saveDilakukanPemeriksaanProteinUrin('Positif');
      } else {
        PrefPemeriksaan.saveDilakukanPemeriksaanProteinUrin('Tidak diperiksa');
      }

      if (pd.periksa_hiv.toString() == '+') {
        PrefPemeriksaan.saveDilakukanPemeriksaanHIV('Positif');
      } else if (pd.periksa_hiv.toString() == '-') {
        PrefPemeriksaan.saveDilakukanPemeriksaanHIV('Positif');
      } else {
        PrefPemeriksaan.saveDilakukanPemeriksaanHIV('Tidak diperiksa');
      }

      if (pd.periksa_sifilis.toString() == '+') {
        PrefPemeriksaan.saveDilakukanPemeriksaanSifilis('Positif');
      } else if (pd.periksa_sifilis.toString() == '-') {
        PrefPemeriksaan.saveDilakukanPemeriksaanSifilis('Positif');
      } else {
        PrefPemeriksaan.saveDilakukanPemeriksaanSifilis('Tidak diperiksa');
      }

      if (pd.periksa_hbsag.toString() == '+') {
        PrefPemeriksaan.saveDilakukanPeeriksaanHBsAg('Positif');
      } else if (pd.periksa_hbsag.toString() == '-') {
        PrefPemeriksaan.saveDilakukanPeeriksaanHBsAg('Positif');
      } else {
        PrefPemeriksaan.saveDilakukanPeeriksaanHBsAg('Tidak diperiksa');
      }

      if (pd.periksa_malaria.toString() == '+') {
        PrefPemeriksaan.saveDilakukanPemeriksaanMalaria('Positif');
      } else if (pd.periksa_malaria.toString() == '-') {
        PrefPemeriksaan.saveDilakukanPemeriksaanMalaria('Positif');
      } else {
        PrefPemeriksaan.saveDilakukanPemeriksaanMalaria('Tidak diperiksa');
      }

      if (pd.periksa_tbc.toString() == '+') {
        PrefPemeriksaan.saveDilakukanPemeriksaanTBC('Positif');
      } else if (pd.periksa_tbc.toString() == '-') {
        PrefPemeriksaan.saveDilakukanPemeriksaanTBC('Positif');
      } else {
        PrefPemeriksaan.saveDilakukanPemeriksaanTBC('Tidak diperiksa');
      }

      if (pd.usg.toString() == '+') {
        PrefPemeriksaan.saveUSG('Positif');
      } else if (pd.usg.toString() == '-') {
        PrefPemeriksaan.saveUSG('Positif');
      } else {
        PrefPemeriksaan.saveUSG('Tidak diperiksa');
      }

      PrefPemeriksaan.saveDiagnosa(pd.diagnosa.toString());
      PrefPemeriksaan.saveKeluhanIbu(pd.keluhan_ibu);
      // PrefPemeriksaan.saveFaktorRisikoPreeklampsia('');
      // PrefPemeriksaan.saveFaktorRisikoKehamilan('');
      // PrefPemeriksaan.saveKunjunganUlang('');

      // -----------------------------------------------------------------------------

      IDPERIKSA.value = await PrefPemeriksaan.readIDPeriksa();
      bBSekarangController.text = PrefPemeriksaan.readBBSekarang().toString();
      statusGiziController.text = PrefPemeriksaan.readStatusGizi().toString();
      kunjungan.value = pd.kunjungan;
      dataPemeriksaanFisik.value =
          PrefPemeriksaan.readDataPemeriksaanFisik().toString();

      nadiController.text = PrefPemeriksaan.readNadi().toString();
      respiratoryRateController.text =
          PrefPemeriksaan.readRespiratoryRate().toString();
      suhuBadanController.text = PrefPemeriksaan.readSuhuBadan().toString();
      tekananDarahSisController.text =
          PrefPemeriksaan.readTekananDarahSis().toString();
      tekananDarahDiasController.text =
          PrefPemeriksaan.readTekananDarahDias().toString();
      mapController.text = PrefPemeriksaan.readMap().toString();
      tinggiFundusUteriController.text =
          PrefPemeriksaan.readTinggiFundusUteri().toString();
      kepalaMasukPAP.value = PrefPemeriksaan.readKepalaMasukPAP().toString();
      jumlahJanin.value = PrefPemeriksaan.readJumlahJanin().toString();
      taksiranBeratJaninController.text =
          PrefPemeriksaan.readTaksiranBeratJanin().toString();
      letakJanin.value = PrefPemeriksaan.readLetakJanin().toString();
      detakJantungJanin.value =
          PrefPemeriksaan.readDetakJantungJanin().toString();
      // selectedKomplikasiKehamilan.value =
      //     PrefPemeriksaan.readKomplikasiKehamilanSaatIni();

      hbsag.value = PrefPemeriksaan.readDilakukanPemeriksaanHB().toString();
      dilakukanPemeriksaanReduksiGulaDarahController.text =
          PrefPemeriksaan.readDilakukanPemeriksaanReduksiGulaDarah().toString();
      proteinUrin.value =
          PrefPemeriksaan.readDilakukanPemeriksaanProteinUrin().toString();
      hiv.value = PrefPemeriksaan.readDilakukanPemeriksaanHIV().toString();
      sifilis.value =
          PrefPemeriksaan.readDilakukanPemeriksaanSifilis().toString();
      hbsag.value = PrefPemeriksaan.readDilakukanPeeriksaanHBsAg().toString();
      malaria.value =
          PrefPemeriksaan.readDilakukanPemeriksaanMalaria().toString();
      tbc.value = PrefPemeriksaan.readDilakukanPemeriksaanTBC().toString();
      usg.value = PrefPemeriksaan.readUSG().toString();

      diagnosaController.text = PrefPemeriksaan.readDiagnosa().toString();
      keluhanIbuController.text = PrefPemeriksaan.readKeluhanIbu().toString();
    }
  }

  save(BuildContext context) async {
    if (await PrefPemeriksaan.readTAG() == 0) {
      // update
      updateData(context);
      PrefPemeriksaan.saveTAG(1);
    } else {
      // simpan
      addData(context);
    }
  }

  Future<void> addData(BuildContext context) async {
    // String ifurin;
    // String ifhiv;
    // String ifsifilis;
    // String ifhbsag;
    // String ifmalaria;
    // String iftbc;
    // String ifuSG;
    int jmJanin = 0;

    // if (proteinUrin.value == 'Positif') {
    //   ifurin = '+';
    // } else if (proteinUrin.value == 'Negatif') {
    //   ifurin = '-';
    // }

    // if (hiv.value == 'Positif') {
    //   ifhiv = '+';
    // } else if (hiv.value == 'Negatif') {
    //   ifhiv = '-';
    // }

    // if (sifilis.value == 'Positif') {
    //   ifsifilis = '+';
    // } else if (sifilis.value == 'Negatif') {
    //   ifsifilis = '-';
    // }
    // if (hbsag.value == 'Positif') {
    //   ifhbsag = '+';
    // } else if (hbsag.value == 'Negatif') {
    //   ifhbsag = '-';
    // }

    // if (malaria.value == 'Positif') {
    //   ifmalaria = '+';
    // } else if (malaria.value == 'Negatif') {
    //   ifmalaria = '-';
    // }

    // if (tbc.value == 'Positif') {
    //   iftbc = '+';
    // } else if (tbc.value == 'Negatif') {
    //   iftbc = '-';
    // }

    // if (usg.value == 'Positif') {
    //   ifuSG = '+';
    // } else if (usg.value == 'Negatif') {
    //   ifuSG = '-';
    // }

    if (jumlahJanin.value == 'Tunggal') {
      jmJanin = 1;
    } else if (jumlahJanin.value == 'Ganda') {
      jmJanin = 2;
    } else if (jumlahJanin.value == '>2') {
      jmJanin = 3;
    } else {
      jmJanin = 0;
    }

    isLoading.value = true;

    Database db = await database.db;
    //  int usia,
    //     int jumlah_anak,
    //     int tinggi_badan,
    //     String detak_jantung_janin,
    //     int keguguran,
    //     int jumlah_janin,
    //     int jarak_kehamilan,
    //     String pernah_operasi_sesar

    int usiaIbu = 0;
    int jumlahAnak = 0;
    int tinggiBadan = 0;
    String detakJantung = '';
    int kg = 0;
    int jarakKehamilan = 0;
    String pernahOperasiSesar = '';

    if (detakJantungJanin.value == 'Ya') {
      detakJantung = '+';
    } else if (detakJantungJanin.value == 'Tidak') {
      detakJantung = '-';
    } else {
      detakJantung = '';
    }

    List<Map<String, dynamic>> data = await db.query("tbl_kehamilan",
        where: 'id=?', whereArgs: [await PrefKehamilan.readIdKehamilan()]);
    if (data.isNotEmpty) {
      for (var element in data) {
        usiaIbu = element['usia_ibu'];
        jumlahAnak = element['kehamilan'];
        tinggiBadan = element['tb'];
        kg = element['keguguran'];
        jarakKehamilan = element['jarak_kehamilan'];

        if (element['pernah_operasi_sesar'] == 'Belum pernah') {
          pernahOperasiSesar = '-';
        } else {
          pernahOperasiSesar = '+';
        }
      }
    }
    await db.transaction((txn) async {
      txn.insert(
        'tbl_periksa',
        {
          "kehamilan_id": await PrefKehamilan.readIdKehamilan(),
          "tingkat_resiko": resikoKehamilan(),
          "resiko_kspr": getResiko(
            usiaIbu,
            jumlahAnak,
            tinggiBadan,
            detakJantung,
            kg,
            jmJanin,
            jarakKehamilan,
            pernahOperasiSesar,
          ),
          "tanggal_anc": await PrefPemeriksaan.readTanggalANC(),
          "tanggal_anc_selanjutnya":
              await PrefPemeriksaan.readTanggalANCSelanjutnya(),
          "kader_id": await PrefPemeriksaan.readIDKader(),
          "puskesmas_id": 0,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      var lastId = Sqflite.firstIntValue(
          await txn.rawQuery('SELECT last_insert_rowid()'));

      // print(usiaKehamilanController.text);
      // print(trimesterController.text);
      // print(kunjungan.value);
      // print(tanggalANCController.text);
      // print(diperiksaOleh.value);
      // print(tanggalANCSelanjutnyaController.text);
      // print(bBSekarangController.text);
      // print(statusGiziController.text);
      // print(dataPemeriksaanFisik.value);
      // print(nadiController.text);
      // print(respiratoryRateController.text);
      // print(suhuBadanController.text);
      // print(tekananDarahSisController.text);
      // print(tekananDarahDiasController.text);
      // print(mapController.text);
      // print(tinggiFundusUteriController.text);
      // print(jumlahJanin.value);
      // print(kepalaMasukPAP.value); //tidak bisa muncul 18
      // print(detakJantungJanin.value);
      // print(dilakukanPemeriksaanHBController.text);
      // print(ifurin); // kosong 21
      // print(ifsifilis);
      // print(ifhbsag); // kosong 23
      // print(ifmalaria); // 24
      // print(ifuSG); // 25
      // print(letakJanin.value);
      // print(dilakukanPemeriksaanReduksiGulaDarahController.text);
      // print(diagnosaController.text);
      // print(keluhanIbuController.text);

      db.insert(
        'tbl_periksa_detail',
        {
          "periksa_id": lastId.toString(),
          "usia_kehamilan": usiaKehamilanController.text,
          "trimester": trimesterController.text,
          "kunjungan": kunjungan.value.toString(),
          "tanggal_anc": tanggalANCController.text,
          "tanggal_anc_selanjutnya": tanggalANCSelanjutnyaController.text,
          "diperiksa_oleh": diperiksaOleh.value == 'Lainnya'
              ? diperiksaOlehController.text
              : diperiksaOleh.value,
          "nama_pemeriksa1": namaPemeriksa1Controller.text,
          "nama_pemeriksa2": namaPemeriksa2Controller.text,
          "bb_sekarang": bBSekarangController.text,
          "status_gizi": statusGiziController.text,
          "pemeriksaan_fisik": dataPemeriksaanFisik.value,
          "keterangan_pemeriksaan_fisik":
              keteranganPemeriksaanFisikController.text,
          "nadi": nadiController.text,
          "respiratory_rate": respiratoryRateController.text,
          "suhu_badan": suhuBadanController.text,
          "td_sis": tekananDarahSisController.text,
          "td_dias": tekananDarahDiasController.text,
          "map": mapController.text,
          "tfu": tinggiFundusUteriController.text,
          "jumlah_janin": jumlahJanin.value,
          "kepala_masuk_pap": kepalaMasukPAP.value == 'Belum diketahui'
              ? null
              : kepalaMasukPAP.value == 'Ya'
                  ? '+'
                  : '-',
          "detak_jantung_janin": detakJantungJanin.value == 'Belum diketahui'
              ? null
              : detakJantungJanin.value == 'Ya'
                  ? detakJantungJaninController.text
                  : '-',
          "taksiran_berat_janin": taksiranBeratJaninController.text,
          "komplikasi_kehamilan": jsonEncode(selectedKomplikasiKehamilan),
          "komplikasi_kehamilan_lainnya":
              komplikasiKehamilanLainnyaController.text,
          "periksa_hb": dilakukanPemeriksaanHBController.text,
          "periksa_protein_urin": proteinUrin.value == 'Tidak diperiksa'
              ? null
              : kepalaMasukPAP.value == 'Positif'
                  ? '+'
                  : '-',
          "periksa_reduksi_gula_darah":
              dilakukanPemeriksaanReduksiGulaDarahController.text,
          "periksa_hiv": hiv.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "periksa_sifilis": sifilis.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "periksa_hbsag": hbsag.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "periksa_malaria": malaria.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "periksa_tbc": tbc.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "usg": usg.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "letak_janin":
              letakJanin.value == 'Belum diketahui' ? 'null' : letakJanin.value,
          "diagnosa": diagnosaController.text,
          "keluhan_ibu": keluhanIbuController.text,
          "faktor_resiko_pre_eklampsia": jsonEncode(faktorResikoPreEklampsia),
          "faktor_resiko_kehamilan": jsonEncode(faktorResikoKehamilan),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });

    isLoading.value = false;
    CustomSnackBar.showToast(context, "Berhasil disimpan");

    clear();
    await pemeriksaanC.getAllPeriksa();
    Get.back();
  }

  Future<void> updateData(BuildContext context) async {
    int jmJanin = 0;

    if (jumlahJanin.value == 'Tunggal') {
      jmJanin = 1;
    } else if (jumlahJanin.value == 'Ganda') {
      jmJanin = 2;
    } else if (jumlahJanin.value == '>2') {
      jmJanin = 3;
    } else {
      jmJanin = 0;
    }

    isLoading.value = true;

    Database db = await database.db;

    int usiaIbu = 0;
    int jumlahAnak = 0;
    int tinggiBadan = 0;
    String detakJantung = '';
    int kg = 0;
    int jarakKehamilan = 0;
    String pernahOperasiSesar = '';

    if (detakJantungJanin.value == 'Ya') {
      detakJantung = '+';
    } else if (detakJantungJanin.value == 'Tidak') {
      detakJantung = '-';
    } else {
      detakJantung = '';
    }

    List<Map<String, dynamic>> data = await db.query("tbl_kehamilan",
        where: 'id=?', whereArgs: [await PrefKehamilan.readIdKehamilan()]);
    if (data.isNotEmpty) {
      for (var element in data) {
        usiaIbu = element['usia_ibu'];
        jumlahAnak = element['kehamilan'];
        tinggiBadan = element['tb'];
        kg = element['keguguran'];
        jarakKehamilan = element['jarak_kehamilan'];

        if (element['pernah_operasi_sesar'] == 'Belum pernah') {
          pernahOperasiSesar = '-';
        } else {
          pernahOperasiSesar = '+';
        }
      }
    }
    await db.transaction((txn) async {
      txn.update(
        'tbl_periksa',
        {
          "kehamilan_id": await PrefKehamilan.readIdKehamilan(),
          "tingkat_resiko": resikoKehamilan(),
          "resiko_kspr": getResiko(
            usiaIbu,
            jumlahAnak,
            tinggiBadan,
            detakJantung,
            kg,
            jmJanin,
            jarakKehamilan,
            pernahOperasiSesar,
          ),
          "tanggal_anc": await PrefPemeriksaan.readTanggalANC(),
          "tanggal_anc_selanjutnya":
              await PrefPemeriksaan.readTanggalANCSelanjutnya(),
          "kader_id": await PrefPemeriksaan.readIDKader(),
          "puskesmas_id": 0,
        },
        where: 'id = ?',
        whereArgs: [IDPERIKSA.value],
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      db.update(
        'tbl_periksa_detail',
        {
          "periksa_id": IDPERIKSA.value,
          "usia_kehamilan": usiaKehamilanController.text,
          "trimester": trimesterController.text,
          "kunjungan": kunjungan.value.toString(),
          "tanggal_anc": tanggalANCController.text,
          "tanggal_anc_selanjutnya": tanggalANCSelanjutnyaController.text,
          "diperiksa_oleh": diperiksaOleh.value == 'Lainnya'
              ? diperiksaOlehController.text
              : diperiksaOleh.value,
          "bb_sekarang": bBSekarangController.text,
          "status_gizi": statusGiziController.text,
          "pemeriksaan_fisik": dataPemeriksaanFisik.value,
          "keterangan_pemeriksaan_fisik":
              keteranganPemeriksaanFisikController.text,
          "nadi": nadiController.text,
          "respiratory_rate": respiratoryRateController.text,
          "suhu_badan": suhuBadanController.text,
          "td_sis": tekananDarahSisController.text,
          "td_dias": tekananDarahDiasController.text,
          "map": mapController.text,
          "tfu": tinggiFundusUteriController.text,
          "jumlah_janin": jumlahJanin.value,
          "kepala_masuk_pap": kepalaMasukPAP.value == 'Belum diketahui'
              ? null
              : kepalaMasukPAP.value == 'Ya'
                  ? '+'
                  : '-',
          "detak_jantung_janin": detakJantungJanin.value == 'Belum diketahui'
              ? null
              : kepalaMasukPAP.value == 'Ya'
                  ? detakJantungJaninController.text
                  : '-',
          "taksiran_berat_janin": taksiranBeratJaninController.text,
          "komplikasi_kehamilan": jsonEncode(selectedKomplikasiKehamilan),
          "komplikasi_kehamilan_lainnya":
              komplikasiKehamilanLainnyaController.text,
          "periksa_hb": dilakukanPemeriksaanHBController.text,
          "periksa_protein_urin": proteinUrin.value == 'Tidak diperiksa'
              ? null
              : kepalaMasukPAP.value == 'Positif'
                  ? '+'
                  : '-',
          "periksa_reduksi_gula_darah":
              dilakukanPemeriksaanReduksiGulaDarahController.text,
          "periksa_hiv": hiv.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "periksa_sifilis": sifilis.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "periksa_hbsag": hbsag.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "periksa_malaria": malaria.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "periksa_tbc": tbc.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "usg": usg.value == 'Positif'
              ? '+'
              : hiv.value == 'Negatif'
                  ? '-'
                  : null,
          "letak_janin":
              letakJanin.value == 'Belum diketahui' ? 'null' : letakJanin.value,
          "diagnosa": diagnosaController.text,
          "keluhan_ibu": keluhanIbuController.text,
          "faktor_resiko_pre_eklampsia": jsonEncode(faktorResikoPreEklampsia),
          "faktor_resiko_kehamilan": jsonEncode(faktorResikoKehamilan),
        },
        where: 'periksa_id = ?',
        whereArgs: [IDPERIKSA.value],
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    });

    isLoading.value = false;
    CustomSnackBar.showToast(context, "Berhasil diubah");

    clear();
    await pemeriksaanC.getAllPeriksa();
    Get.back();
  }

  String resikoKehamilan() {
    if (int.parse(dilakukanPemeriksaanHBController.text) < 11) {
      return 'tinggi';
    }
    if (proteinUrin.value == 'Positif') {
      return 'tinggi';
    }
    if (hiv.value == 'Positif') {
      return 'tinggi';
    }
    if (sifilis.value == 'Positif') {
      return 'tinggi';
    }
    if (hbsag.value == 'Positif') {
      return 'tinggi';
    }
    if (malaria.value == 'Positif') {
      return 'tinggi';
    }
    if (tbc.value == 'Positif') {
      return 'tinggi';
    }
    return 'rendah';
  }

  Future<void> getDataPasiendanKehamilan() async {
    // Kehamilan kehamilan = Get.arguments;
    Database db = await database.db;

    List<Map<String, dynamic>> resultPasien = await db.query(
      'tbl_pasien',
      where: 'id=?',
      whereArgs: [await PrefPasien.readIDPasien()],
    );

    List<Map<String, dynamic>> resultKehamilan = await db.query(
      'tbl_kehamilan',
      where: 'id=?',
      whereArgs: [await PrefKehamilan.readIdKehamilan()],
    );

    for (var element in resultPasien) {
      PrefPemeriksaan.saveIDPasien(element['id']);
      namaIbuController.text = element['nama'];
    }

    for (var element in resultKehamilan) {
      hPHTController.text = element['hpht'];
      hPLController.text = element['hpl'];
      usiaIbu.value = element['usia_ibu'];
      imt.value = element['imt'];
    }
  }

  Future<void> usiaKehamilandanTrimester() async {
    if (hPHTController.text.isNotEmpty) {
      try {
        String dateFormat = 'yyyy-MM-dd';
        // Format tanggal
        DateFormat format = DateFormat(dateFormat);
        // Konversi string ke objek DateTime
        DateTime tglHPHT = format.parse(hPHTController.text);
        DateTime tglANC = format.parse(tanggalANCController.text);
        // Hitung selisih dalam hari
        int selisih = tglANC.difference(tglHPHT).inDays.abs();
        // Menghitung usia kehamilan dalam minggu dan hari
        int minggu = selisih ~/ 7;
        usiaKehamilanController.text = minggu.toString();
        // print("Usia kehamilan: $minggu minggu $hari hari");

        // Hari ini  - HPHT -> baru -> tanggal ANC
        if (minggu >= 0 && minggu <= 12) {
          trimesterController.text = 'Trimester 1';
        } else if (minggu >= 13 && minggu <= 27) {
          trimesterController.text = 'Trimester 2';
        } else if (minggu >= 28 && minggu <= 42) {
          trimesterController.text = 'Trimester 3';
        }
      } catch (e) {
        print("Format tanggal tidak valid.");
      }
    }
  }

  void loadKunjunganANCSelanjutnya() {
    if (tanggalANCController.text.isNotEmpty) {
      // Tanggal awal kunjungan ANC

      // DateTime tanggalAwal =
      //     DateFormat('yyyy-MM-dd').parse(tanggalANCController.text);

      // Hitung usia kehamilan dalam minggu
      // int usiaKehamilan = 32; // Ganti dengan usia kehamilan yang sesuai

      // // Tentukan interval kunjungan berdasarkan usia kehamilan
      // int intervalMinggu = 0;
      // if (usiaKehamilan <= 32) {
      //   intervalMinggu = 4; // Kunjungan 1 bulan kemudian
      // } else if (usiaKehamilan > 32 && usiaKehamilan <= 36) {
      //   intervalMinggu = 2; // Kunjungan ulang 2 minggu kemudian
      // } else {
      //   intervalMinggu = 1; // Kunjungan ulang 1 minggu kemudian
      // }

      // // Hitung tanggal ANC selanjutnya
      // DateTime tanggalSelanjutnya =
      //     tanggalAwal.add(Duration(days: intervalMinggu * 7));

      // // Format tanggal dalam bentuk yang lebih mudah dibaca
      // final DateFormat formatter = DateFormat('yyyy-MM-dd');
      // String formattedTanggalSelanjutnya = formatter.format(tanggalSelanjutnya);

      // tanggalANCSelanjutnyaController.text = formattedTanggalSelanjutnya;

      // Contoh penggunaan fungsi
      DateTime currentVisitDate = DateTime.now();
      int gestationalAgeInWeeks = int.parse(usiaKehamilanController
          .text); // Gantilah dengan usia kehamilan yang sesuai
      int sis = int.parse(tekananDarahSisController
          .text); // Gantilah dengan tekanan darah sistolik yang sesuai
      int dias = int.parse(tekananDarahDiasController
          .text); // Gantilah dengan tekanan darah diastolik yang sesuai

      DateTime nextVisitDate = calculateNextANCVisit(
          currentVisitDate, gestationalAgeInWeeks, sis, dias);

      final DateFormat formatter = DateFormat('yyyy-MM-dd');
      String formattedTanggalSelanjutnya = formatter.format(nextVisitDate);
      tanggalANCSelanjutnyaController.text = formattedTanggalSelanjutnya;
    }
  }

  Future<void> getAllKader() async {
    Database db = await database.db;
    List<Map<String, dynamic>> data = await db.query(
      "tbl_kader",
      // where: 'nama=?', whereArgs: [namaPemeriksa1Controller.text]
    );

    if (data.isNotEmpty) {
      allKader(Kader.toJsonList(data));
      allKader.refresh();
    } else {
      allKader.clear();
      allKader.refresh();
    }
  }

  DateTime calculateNextANCVisit(
      DateTime currentVisitDate, int gestationalAgeInWeeks, int sis, int dias) {
    DateTime nextVisitDate;

    if (sis >= 140 && dias >= 90) {
      // Jika tekanan darah tinggi, kunjungan ulang dalam 3 hari
      nextVisitDate = currentVisitDate.add(const Duration(days: 3));
    } else {
      // Kunjungan ulang mengikuti aturan berdasarkan usia kehamilan
      if (gestationalAgeInWeeks >= 1 && gestationalAgeInWeeks <= 32) {
        // Untuk kehamilan 1-32 minggu, setiap 4 minggu sekali
        nextVisitDate = currentVisitDate.add(const Duration(days: 28));
      } else if (gestationalAgeInWeeks > 28 && gestationalAgeInWeeks <= 32) {
        // Untuk kehamilan di atas 28 hingga 32 minggu, tetap setiap 4 minggu sekali
        nextVisitDate = currentVisitDate.add(const Duration(days: 28));
      } else {
        // Jika tidak ada kondisi khusus, gunakan aturan default
        // Misalnya, kunjungan setiap 4 minggu pada trimester pertama dan kedua.
        // Lalu pada trimester ketiga, tetap setiap 4 minggu sekali.
        nextVisitDate = currentVisitDate.add(const Duration(days: 28));
      }
    }
    return nextVisitDate;
  }

  Future<void> faktorResikoPreEklampsiaCheck() async {
    // serologi
    if (isChecked1.value) {
      // manual
      faktorResikoPreEklampsia.add('Faktor Risiko Pre Eklampsia');
    }

    if (usiaIbu.value > 55) {
      faktorResikoPreEklampsia.add('Usia > 35 tahun');
      isChecked2.value = true;
    } else {
      isChecked2.value = false;
    }

    if (await PrefPemeriksaan.readUsiaKehamilan() == 1) {
      isChecked3.value = true;
      faktorResikoPreEklampsia.add('Nulipara');
    } else {
      isChecked3.value = false;
    }

    if (isChecked4.value) {
      // manual
      faktorResikoPreEklampsia
          .add('Riwayat preklamsia pada ibu atau saudara perempuan');
    }
    if (imt > 25) {
      isChecked5.value = true;
      faktorResikoPreEklampsia.add('Obesitas sebelum hamil');
    } else {
      isChecked5.value = false;
    }

    if (isChecked6.value) {
      // manual
      faktorResikoPreEklampsia
          .add('Multipara dengan riwayat preeklamsia sebelumnya');
    }

    if (await PrefPemeriksaan.readJumlahJanin() == 'Ganda' ||
        await PrefPemeriksaan.readJumlahJanin() == '>2') {
      isChecked7.value = true;
      faktorResikoPreEklampsia.add('Kehamilan multiple');
    } else {
      isChecked7.value = false;
    }

    if (isChecked8.value) {
      // manual
      faktorResikoPreEklampsia.add('Diabetes dalam kehamilan');
    }
    if (isChecked9.value) {
      // manual
      faktorResikoPreEklampsia.add('Hipertensi kronik');
    }
  }

  Future<void> faktorResikoKehamilanCheck() async {
    //faktor resiko pre eklampsia
    if (await PrefPemeriksaan.readUsiaKehamilan() > 35) {
      isChecked2.value = true;
      faktorResikoKehamilan
          .add('KEK (Kekurangan Energi Kronis) / LILA kurang dari 23,5 cm');
    } else {
      isChecked2.value = false;
    }

    if (await PrefPemeriksaan.readSuhuBadan() > 36) {
      isChecked11.value = true;
      faktorResikoKehamilan.add('Suhu diluar batas normal');
    } else {
      isChecked11.value = false;
    }
    if (await PrefPemeriksaan.readTekananDarahSis() > 140) {
      isChecked12.value = true;
      faktorResikoKehamilan.add('Tekanan Darah Sistolik > 140');
    } else {
      isChecked12.value = false;
    }
    if (await PrefPemeriksaan.readTekananDarahDias() < 70) {
      isChecked13.value = true;
      faktorResikoKehamilan.add('Tekanan Darah Diastolik < 70');
    } else {
      isChecked13.value = false;
    }

    if (await PrefPemeriksaan.readStatusGizi() < 23) {
      isChecked14.value = true;
      faktorResikoKehamilan.add('Status Gizi Buruk');
    } else {
      isChecked14.value = false;
    }

    // detek jantung janin diluar batas normal
    if (isChecked15.value) {
      faktorResikoKehamilan.add('Detak Jantung Janin diluar batas normal');
    }

    if (await PrefPemeriksaan.readDilakukanPemeriksaanHB() < 11) {
      isChecked16.value = true;
      faktorResikoKehamilan.add('Anemia');
    } else {
      isChecked16.value = false;
    }

    if (await PrefPemeriksaan.readDilakukanPemeriksaanProteinUrin() ==
        'Positif') {
      isChecked17.value = true;
      faktorResikoKehamilan.add('Protein urine diluar batas normal');
    } else {
      isChecked17.value = false;
    }

    if (await PrefPemeriksaan.readDilakukanPemeriksaanReduksiGulaDarah() >
        140) {
      isChecked18.value = true;
      faktorResikoKehamilan.add('Gula darah diluar batas normal');
    } else {
      isChecked18.value = false;
    }

    if (await PrefPemeriksaan.readDilakukanPemeriksaanHIV() == 'Positif') {
      isChecked19.value = true;
      faktorResikoKehamilan.add('HIV+');
    } else {
      isChecked19.value = false;
    }

    if (await PrefPemeriksaan.readDilakukanPemeriksaanSifilis() == 'Positif') {
      isChecked20.value = true;
      faktorResikoKehamilan.add('Sifilis+');
    } else {
      isChecked20.value = false;
    }

    if (await PrefPemeriksaan.readDilakukanPeeriksaanHBsAg() == 'Positif') {
      isChecked21.value = true;
      faktorResikoKehamilan.add('HepB+');
    } else {
      isChecked21.value = false;
    }

    // serologi
    if (isChecked22.value) {
      faktorResikoKehamilan.add('Serologi+');
    }

    if (await PrefPemeriksaan.readDilakukanPemeriksaanMalaria() == 'Positif') {
      isChecked23.value = true;
      faktorResikoKehamilan.add('Penyakit malaria pada ibu hamil');
    } else {
      isChecked23.value = false;
    }

    if (await PrefPemeriksaan.readDilakukanPemeriksaanTBC() == 'Positif') {
      isChecked24.value = true;
      faktorResikoKehamilan.add('Tubercolosis');
    } else {
      isChecked24.value = false;
    }

    // sesak
    if (isChecked25.value) {
      faktorResikoKehamilan.add('Sesak, batuk berulang');
    }
  }

  resikoUsia(int usia) {
    if (usia <= 16) return 4;
    if (usia >= 35) return 4;
    return 0;
  }

  resikoJarakKehamilan(int jarak) //tahun
  {
    if (jarak >= 10) return 4; //terlalu lama
    if (jarak < 2) return 4; //terlalu cepat
    return 0;
  }

  resikoJumlahAnak(int anak) {
    if (anak >= 4) return 4;
    return 0;
  }

  resikoTinggiBadan(int tb) {
    if (tb <= 145) return 4;
    return 0;
  }

  resikoDetakJantungJanin(String dt) {
    if (dt == "-") return 4;
    return 0;
  }

  resikoKeguguran(int value) {
    if (value > 0) return 4;
    return 0;
  }

  resikoJumlahJanin(int value) {
    if (value > 1) return 4;
    return 0;
  }

  resikoPernahOperasiSesar(String value) {
    if (value == "+") return 8;
    return 0;
  }

  getResiko(
      int usia,
      int jumlahAnak,
      int tinggiBadan,
      String detakJantungJanin,
      int keguguran,
      int jumlahJanin,
      int jarakKehamilan,
      String pernahOperasiSesar) {
    int skor = resikoUsia(usia) +
        resikoJumlahAnak(jumlahAnak) +
        resikoTinggiBadan(tinggiBadan) +
        resikoDetakJantungJanin(detakJantungJanin) +
        resikoKeguguran(keguguran) +
        resikoJumlahJanin(jumlahJanin) +
        resikoJarakKehamilan(jarakKehamilan) +
        resikoPernahOperasiSesar(pernahOperasiSesar) +
        2;
    if (skor == 2) return 'Rendah';
    if (skor >= 6 && skor <= 10) return 'Tinggi';
    if (skor >= 12) return 'Sangat Tinggi';
    return 'Tinggi';
  }

  saveInputPemeriksaan() {
    PrefPemeriksaan.saveIDPemantauan(0);
    PrefPemeriksaan.saveIDPasien(0);
    PrefPemeriksaan.saveNamaIbu('');
    PrefPemeriksaan.saveHPHT(hPHTController.text);
    PrefPemeriksaan.saveHPL(hPLController.text);
    PrefPemeriksaan.saveUsiaKehamilan(int.parse(usiaKehamilanController.text));
    PrefPemeriksaan.saveTrimester(trimesterController.text);
    PrefPemeriksaan.saveKunjungan(kunjungan.value);
    // PrefPemeriksaan.saveTanggalANC(tanggalANCController.text);
    // PrefPemeriksaan.saveTanggalANCSelanjutnya(
    //     tanggalANCSelanjutnyaController.text);
    // PrefPemeriksaan.saveDiperiksaOleh(kader.value);
    PrefPemeriksaan.saveDiperiksaOleh(diperiksaOleh.value);
    PrefPemeriksaan.saveNamaPemeriksa1(namaPemeriksa1Controller.text);
    PrefPemeriksaan.saveNamaPemeriksa2(namaPemeriksa2Controller.text);
    PrefPemeriksaan.saveBBSekarang(bBSekarangController.text);
    PrefPemeriksaan.saveStatusGizi(double.parse(statusGiziController.text));
    PrefPemeriksaan.saveDataPemeriksaanFisik(dataPemeriksaanFisik.value);
    PrefPemeriksaan.saveNadi(int.parse(nadiController.text));
    PrefPemeriksaan.saveRespiratoryRate(
        int.parse(respiratoryRateController.text));
    PrefPemeriksaan.saveSuhuBadan(double.parse(suhuBadanController.text));
    PrefPemeriksaan.saveTekananDarahSis(
        int.parse(tekananDarahSisController.text));
    PrefPemeriksaan.saveTekananDarahDias(
        int.parse(tekananDarahDiasController.text));
    PrefPemeriksaan.saveMap(double.parse(mapController.text));
    PrefPemeriksaan.saveTinggiFundusUteri(
        int.parse(tinggiFundusUteriController.text));
    PrefPemeriksaan.saveJumlahJanin(jumlahJanin.value);
    PrefPemeriksaan.saveKepalaMasukPAP(kepalaMasukPAP.value);
    PrefPemeriksaan.saveLetakJanin(letakJanin.value);
    PrefPemeriksaan.saveDetakJantungJanin(detakJantungJanin.value);
    // PrefPemeriksaan.saveKomplikasiKehamilanSaatIni(selectedKomplikasiKehamilan.value);
    PrefPemeriksaan.saveDilakukanPemeriksaanHB(
        int.parse(dilakukanPemeriksaanHBController.text));
    PrefPemeriksaan.saveDilakukanPemeriksaanProteinUrin(proteinUrin.value);
    PrefPemeriksaan.saveDilakukanPemeriksaanReduksiGulaDarah(
        int.parse(dilakukanPemeriksaanReduksiGulaDarahController.text));
    PrefPemeriksaan.saveDilakukanPemeriksaanHIV(hiv.value);
    PrefPemeriksaan.saveDilakukanPemeriksaanSifilis(sifilis.value);
    PrefPemeriksaan.saveDilakukanPeeriksaanHBsAg(hbsag.value);
    PrefPemeriksaan.saveDilakukanPemeriksaanMalaria(malaria.value);
    PrefPemeriksaan.saveDilakukanPemeriksaanTBC(tbc.value);
    PrefPemeriksaan.saveUSG(usg.value);

    // PrefPemeriksaan.saveDiagnosa('');
    // PrefPemeriksaan.saveFaktorRisikoPreeklampsia('');
    // PrefPemeriksaan.saveFaktorRisikoKehamilan('');
    // PrefPemeriksaan.saveKunjunganUlang('');
    // PrefPemeriksaan.saveKeluhanIbu('');
  }

  Future kunjunganMax(int pasienId) async {
    Database db = await database.db;
    var result = await db.rawQuery(
      'SELECT MAX( kunjungan ) AS max_kunjungan FROM tbl_periksa_detail',
    );
    return result;
  }

  clear() {
    PrefPemeriksaan.clearAll();
    namaIbuController.text = '';
    namaPemeriksa1Controller.text = '';
    namaPemeriksa2Controller.text = '';
    hPHTController.text = '';
    hPLController.text = '';
    usiaKehamilanController.text = '';
    trimesterController.text = '';
    kunjungan.value = '';
    tanggalANCController.text = '';
    tanggalANCSelanjutnyaController.text = '';
    diperiksaOleh.value = '';
    diperiksaOlehController.text = '';
    bBSekarangController.text = '';
    statusGiziController.text = '';
    dataPemeriksaanFisik.value = 'Normal';
    nadiController.text = '';
    respiratoryRateController.text = '';
    suhuBadanController.text = '';
    tekananDarahSisController.text = '';
    tekananDarahDiasController.text = '';
    mapController.text = '';
    tinggiFundusUteriController.text = '';
    taksiranBeratJaninController.text = '';
    jumlahJanin.value = 'Belum diketahui';
    kepalaMasukPAP.value = 'Belum diketahui';
    letakJanin.value = 'Belum diketahui';
    detakJantungJanin.value = 'Belum diketahui';
    proteinUrin.value = 'Tidak diperiksa';
    hiv.value = 'Tidak diperiksa';
    sifilis.value = 'Tidak diperiksa';
    hbsag.value = 'Tidak diperiksa';
    malaria.value = 'Tidak diperiksa';
    tbc.value = 'Tidak diperiksa';
    usg.value = 'Tidak diperiksa';
    selectedKomplikasiKehamilan.clear();
    komplikasiKehamilanLainnyaController.text = '';
    dilakukanPemeriksaanHBController.text = '';
    dilakukanPemeriksaanReduksiGulaDarahController.text = '';
    keteranganPemeriksaanFisikController.text = '';
    keluhanIbuController.text = '';
    diagnosaController.text = '';
  }
}
