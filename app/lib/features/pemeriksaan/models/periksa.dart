import 'package:app/features/pemeriksaan/models/periksa_details.dart';

class Periksa {
  int? id;
  var kehamilan_id;
  String? tingkat_resiko;
  String? resiko_kspr;
  String? tanggal_anc;
  String? tanggal_anc_selanjutnya;
  var kader_id;
  var puskesmas_id;
  PeriksaDetail? detail;

  Periksa({
    this.id,
    this.kehamilan_id,
    this.tingkat_resiko,
    this.resiko_kspr,
    this.tanggal_anc,
    this.tanggal_anc_selanjutnya,
    this.kader_id,
    this.puskesmas_id,
    this.detail,
  });

  // Periksa.fromJson(Map<String, dynamic> json) {
  //   id = json['id'];
  //   kehamilan_id = json['kehamilan_id'];
  //   tingkat_resiko = json['tingkat_resiko'];
  //   resiko_kspr = json['resiko_kspr'];
  //   tanggal_anc = json['tanggal_anc'];
  //   tanggal_anc_selanjutnya = json['tanggal_anc_selanjutnya'];
  //   kader_id = json['kader_id'];
  //   puskesmas_id = json['puskesmas_id'];
  // }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['kehamilan_id'] = kehamilan_id;
    data['tingkat_resiko'] = tingkat_resiko;
    data['resiko_kspr'] = resiko_kspr;
    data['tanggal_anc'] = tanggal_anc;
    data['tanggal_anc_selanjutnya'] = tanggal_anc_selanjutnya;
    data['kader_id'] = kader_id;
    data['puskesmas_id'] = puskesmas_id;
    return data;
  }

  factory Periksa.fromJson(Map<String, dynamic> json) {
    return Periksa(
      id: json['id'],
      kehamilan_id: json['kehamilan_id'],
      tingkat_resiko: json['tingkat_resiko'],
      resiko_kspr: json['resiko_kspr'],
      tanggal_anc: json['tanggal_anc'],
      tanggal_anc_selanjutnya: json['tanggal_anc_selanjutnya'],
      kader_id: json['kader_id'],
      puskesmas_id: json['puskesmas_id'],
      detail: PeriksaDetail.fromJson(json['detail']),
    );
  }

  static List<Periksa> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Periksa.fromJson(e)).toList();
  }
}
