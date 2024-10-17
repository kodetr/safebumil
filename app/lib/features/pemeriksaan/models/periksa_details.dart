import 'dart:convert';

class PeriksaDetail {
  var id;
  var periksa_id;
  var usia_kehamilan;
  var trimester;
  var kunjungan;
  var tanggal_anc;
  var tanggal_anc_selanjutnya;
  var diperiksa_oleh;
  var nama_pemeriksa1;
  var nama_pemeriksa2;
  var bb_sekarang;
  var status_gizi;
  var pemeriksaan_fisik;
  var nadi;
  var respiratory_rate;
  var suhu_badan;
  var td_sis;
  var td_dias;
  var map;
  var tfu;
  var jumlah_janin;
  var kepala_masuk_pap;
  var detak_jantung_janin;
  var taksiran_berat_janin;
  var komplikasi_kehamilan;
  var komplikasi_kehamilan_lainnya;
  var periksa_hb;
  var periksa_protein_urin;
  var periksa_reduksi_gula_darah;
  var periksa_hiv;
  var periksa_sifilis;
  var periksa_hbsag;
  var periksa_malaria;
  var periksa_tbc;
  var usg;
  var letak_janin;
  var diagnosa;
  var keluhan_ibu;
  var faktor_resiko_pre_eklampsia;
  var faktor_resiko_kehamilan;

  PeriksaDetail({
    this.id,
    this.periksa_id,
    this.usia_kehamilan,
    this.trimester,
    this.kunjungan,
    this.tanggal_anc,
    this.tanggal_anc_selanjutnya,
    this.diperiksa_oleh,
    this.nama_pemeriksa1,
    this.nama_pemeriksa2,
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
    this.komplikasi_kehamilan_lainnya,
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
    this.faktor_resiko_pre_eklampsia,
    this.faktor_resiko_kehamilan,
  });

  PeriksaDetail.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    periksa_id = json['periksa_id'];
    usia_kehamilan = json['usia_kehamilan'];
    trimester = json['trimester'];
    kunjungan = json['kunjungan'];
    tanggal_anc = json['tanggal_anc'];
    tanggal_anc_selanjutnya = json['tanggal_anc_selanjutnya'];
    diperiksa_oleh = json['diperiksa_oleh'];
    nama_pemeriksa1 = json['nama_pemeriksa1'];
    nama_pemeriksa2 = json['nama_pemeriksa2'];
    bb_sekarang = json['bb_sekarang'];
    status_gizi = json['status_gizi'];
    pemeriksaan_fisik = json['pemeriksaan_fisik'];
    nadi = json['nadi'];
    respiratory_rate = json['respiratory_rate'];
    suhu_badan = json['suhu_badan'];
    td_sis = json['td_sis'];
    td_dias = json['td_dias'];
    map = json['map'];
    tfu = json['tfu'];
    jumlah_janin = json['jumlah_janin'];
    kepala_masuk_pap = json['kepala_masuk_pap'];
    detak_jantung_janin = json['detak_jantung_janin'];
    taksiran_berat_janin = json['taksiran_berat_janin'];
    komplikasi_kehamilan = json['komplikasi_kehamilan'];
    komplikasi_kehamilan_lainnya = json['komplikasi_kehamilan_lainnya'];
    periksa_hb = json['periksa_hb'];
    periksa_protein_urin = json['periksa_protein_urin'];
    periksa_reduksi_gula_darah = json['periksa_reduksi_gula_darah'];
    periksa_hiv = json['periksa_hiv'];
    periksa_sifilis = json['periksa_sifilis'];
    periksa_hbsag = json['periksa_hbsag'];
    periksa_malaria = json['periksa_malaria'];
    periksa_tbc = json['periksa_tbc'];
    usg = json['usg'];
    letak_janin = json['letak_janin'];
    diagnosa = json['diagnosa'];
    keluhan_ibu = json['keluhan_ibu'];
    faktor_resiko_pre_eklampsia = json['faktor_resiko_pre_eklampsia'];
    faktor_resiko_kehamilan = json['faktor_resiko_kehamilan'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['periksa_id'] = periksa_id;
    data['usia_kehamilan'] = usia_kehamilan;
    data['trimester'] = trimester;
    data['kunjungan'] = kunjungan;
    data['tanggal_anc'] = tanggal_anc;
    data['tanggal_anc_selanjutnya'] = tanggal_anc_selanjutnya;
    data['diperiksa_oleh'] = diperiksa_oleh;
    data['nama_pemeriksa1'] = nama_pemeriksa1;
    data['nama_pemeriksa2'] = nama_pemeriksa2;
    data['bb_sekarang'] = bb_sekarang;
    data['status_gizi'] = status_gizi;
    data['pemeriksaan_fisik'] = pemeriksaan_fisik;
    data['nadi'] = nadi;
    data['respiratory_rate'] = respiratory_rate;
    data['suhu_badan'] = suhu_badan;
    data['td_sis'] = td_sis;
    data['td_dias'] = td_dias;
    data['map'] = map;
    data['tfu'] = tfu;
    data['jumlah_janin'] = jumlah_janin;
    data['kepala_masuk_pap'] = kepala_masuk_pap;
    data['detak_jantung_janin'] = detak_jantung_janin;
    data['taksiran_berat_janin'] = taksiran_berat_janin;
    data['komplikasi_kehamilan'] = jsonEncode(komplikasi_kehamilan);
    data['komplikasi_kehamilan_lainnya'] = komplikasi_kehamilan_lainnya;
    data['periksa_hb'] = periksa_hb;
    data['periksa_protein_urin'] = periksa_protein_urin;
    data['periksa_reduksi_gula_darah'] = periksa_reduksi_gula_darah;
    data['periksa_hiv'] = periksa_hiv;
    data['periksa_sifilis'] = periksa_sifilis;
    data['periksa_hbsag'] = periksa_hbsag;
    data['periksa_malaria'] = periksa_malaria;
    data['periksa_tbc'] = periksa_tbc;
    data['usg'] = usg;
    data['letak_janin'] = letak_janin;
    data['diagnosa'] = diagnosa;
    data['keluhan_ibu'] = keluhan_ibu;
    data['faktor_resiko_pre_eklampsia'] =
        jsonEncode(faktor_resiko_pre_eklampsia);
    data['faktor_resiko_kehamilan'] = jsonEncode(faktor_resiko_kehamilan);

    return data;
  }

  static List<PeriksaDetail> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => PeriksaDetail.fromJson(e)).toList();
  }
}
