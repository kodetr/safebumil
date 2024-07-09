import 'dart:typed_data';

class Puskesmas {
  int? id;
  var user_id;
  String? nama;
  String? alamat;
  String? no_hp;
  String? no_hp_admin;

  Puskesmas({
    this.id,
    this.user_id,
    this.nama,
    this.alamat,
    this.no_hp,
    this.no_hp_admin,
  });

  Puskesmas.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    user_id = json['user_id'];
    nama = json['nama'];
    alamat = json['alamat'];
    no_hp = json['no_hp'];
    no_hp_admin = json['no_hp_admin'];
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = user_id;
    data['nama'] = nama;
    data['alamat'] = alamat;
    data['no_hp'] = no_hp;
    data['no_hp_admin'] = no_hp_admin;
    return data;
  }

  Map<String, dynamic> toJsonForServer() {
    return {
      'id': id,
      'user_id': user_id,
      'nama': nama,
      'alamat': alamat,
      'no_hp': no_hp,
      'no_hp_admin': no_hp_admin,
    };
  }

  static List<Puskesmas> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Puskesmas.fromJson(e)).toList();
  }
}
