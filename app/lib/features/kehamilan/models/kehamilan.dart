import 'dart:convert';

class Kehamilan {
  int? id;
  var pasien_id;
  var hpht;
  var hpl;
  var usia_ibu;
  var riwayat_komplikasi_persalinan;
  var riwayat_komplikasi_persalinan_lainnya;
  var riwayat_penyakit;
  var riwayat_penyakit_lainnya;
  var riwayat_penyakit_keluarga;
  var riwayat_penyakit_keluarga_lainnya;
  var riwayat_perilaku_resiko;
  var riwayat_perilaku_resiko_lainnya;
  var bb_sebelum_hamil;
  var tb;
  var imt;
  var kehamilan;
  var persalinan;
  var keguguran;
  var anak_hidup;
  var jarak_kehamilan;
  var jarak_kehamilan_bulan;
  var riwayat_persalinan;
  var lahir;
  var abortus;
  var resiko_kspr;
  var resiko_kehamilan;

  Kehamilan({
    this.id,
    this.pasien_id,
    this.hpht,
    this.hpl,
    this.usia_ibu,
    this.riwayat_komplikasi_persalinan,
    this.riwayat_komplikasi_persalinan_lainnya,
    this.riwayat_penyakit,
    this.riwayat_penyakit_lainnya,
    this.riwayat_penyakit_keluarga,
    this.riwayat_penyakit_keluarga_lainnya,
    this.riwayat_perilaku_resiko,
    this.riwayat_perilaku_resiko_lainnya,
    this.bb_sebelum_hamil,
    this.tb,
    this.imt,
    this.kehamilan,
    this.persalinan,
    this.keguguran,
    this.anak_hidup,
    this.jarak_kehamilan,
    this.jarak_kehamilan_bulan,
    this.riwayat_persalinan,
    this.lahir,
    this.abortus,
    this.resiko_kspr,
    this.resiko_kehamilan,
  });

  Kehamilan.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    pasien_id = json['pasien_id'];
    hpht = json['hpht'];
    hpl = json['hpl'];
    usia_ibu = json['usia_ibu'];
    if (riwayat_komplikasi_persalinan != null &&
        riwayat_penyakit != null &&
        riwayat_penyakit_keluarga != null &&
        riwayat_perilaku_resiko != null) {
      riwayat_komplikasi_persalinan!.add(json['riwayat_komplikasi_persalinan']);
      riwayat_penyakit!.add(json['riwayat_penyakit']);
      riwayat_penyakit_keluarga!.add(json['riwayat_penyakit_keluarga']);
      riwayat_perilaku_resiko!.add(json['riwayat_perilaku_resiko']);
    }
    riwayat_komplikasi_persalinan_lainnya =
        json['riwayat_komplikasi_persalinan_lainnya'];
    riwayat_penyakit_lainnya = json['riwayat_penyakit_lainnya'];
    riwayat_penyakit_keluarga_lainnya =
        json['riwayat_penyakit_keluarga_lainnya'];
    riwayat_perilaku_resiko_lainnya = json['riwayat_perilaku_resiko_lainnya'];
    bb_sebelum_hamil = json['bb_sebelum_hamil'];
    tb = json['tb'];
    imt = json['imt'];
    persalinan = json['persalinan'];
    kehamilan = json['kehamilan'];
    keguguran = json['keguguran'];
    anak_hidup = json['anak_hidup'];
    jarak_kehamilan = json['jarak_kehamilan'];
    jarak_kehamilan_bulan = json['jarak_kehamilan_bulan'];
    riwayat_persalinan = json['riwayat_persalinan'];
    lahir = json['lahir'];
    abortus = json['abortus'];
    resiko_kehamilan = json['resiko_kehamilan'];
    resiko_kspr = json['resiko_kspr'];
  }

  // Map<String, dynamic> toJsonForServer() {
  //   return {
  //     'id': id,
  //     'pasien_id': pasien_id,
  //     'hpht': hpht,
  //     'hpl': hpl,
  //     'riwayat_komplikasi_persalinan': riwayat_komplikasi_persalinan,
  //     'riwayat_penyakit': riwayat_penyakit,
  //     'riwayat_penyakit_keluarga': riwayat_penyakit_keluarga,
  //     'riwayat_perilaku_resiko': riwayat_perilaku_resiko,
  //     'bb_sebelum_hamil': bb_sebelum_hamil,
  //     'tb': tb,
  //     'imt': imt,
  //     'persalinan': persalinan,
  //     'kehamilan': kehamilan,
  //     'keguguran': keguguran,
  //     'anak_hidup': anak_hidup,
  //   };
  // }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['pasien_id'] = pasien_id;
    data['hpht'] = hpht;
    data['hpl'] = hpl;
    data['usia_ibu'] = usia_ibu;
    data['riwayat_komplikasi_persalinan'] =
        jsonEncode(riwayat_komplikasi_persalinan);
    data['riwayat_komplikasi_persalinan_lainnya'] =
        jsonEncode(riwayat_komplikasi_persalinan_lainnya);
    data['riwayat_penyakit'] = jsonEncode(riwayat_penyakit);
    data['riwayat_penyakit_lainnya'] = jsonEncode(riwayat_penyakit_lainnya);
    data['riwayat_penyakit_keluarga'] = jsonEncode(riwayat_penyakit_keluarga);
    data['riwayat_penyakit_keluarga_lainnya'] =
        jsonEncode(riwayat_penyakit_keluarga_lainnya);
    data['riwayat_perilaku_resiko'] = jsonEncode(riwayat_perilaku_resiko);
    data['riwayat_perilaku_resiko_lainnya'] =
        jsonEncode(riwayat_perilaku_resiko_lainnya);
    data['bb_sebelum_hamil'] = bb_sebelum_hamil;
    data['tb'] = tb;
    data['imt'] = imt;
    data['persalinan'] = persalinan;
    data['kehamilan'] = kehamilan;
    data['keguguran'] = keguguran;
    data['anak_hidup'] = anak_hidup;
    data['jarak_kehamilan'] = jarak_kehamilan;
    data['jarak_kehamilan_bulan'] = jarak_kehamilan_bulan;
    data['riwayat_persalinan'] = riwayat_persalinan;
    data['lahir'] = lahir;
    data['abortus'] = abortus;
    data['resiko_kspr'] = resiko_kspr;
    data['resiko_kehamilan'] = resiko_kehamilan;
    return data;
  }

  static List<Kehamilan> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Kehamilan.fromJson(e)).toList();
  }
}
