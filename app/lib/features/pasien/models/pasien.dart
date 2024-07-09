import 'dart:typed_data';

class Pasien {
  int? id;
  String? nama;
  String? no_kk;
  String? nik;
  String? no_hp;
  String? alamat;
  String? tanggal_lahir;
  String? nama_suami;
  String? no_hp_suami;
  var desa_id;
  var lat;
  var long;
  String? gol_darah;
  String? bpjs;
  var usia_menikah_pertama;
  var pernikahan_ke;
  String? rhesus;
  Uint8List? image;

  Pasien({
    this.id,
    this.nama,
    this.no_kk,
    this.nik,
    this.no_hp,
    this.alamat,
    this.tanggal_lahir,
    this.nama_suami,
    this.no_hp_suami,
    this.desa_id,
    this.lat,
    this.long,
    this.gol_darah,
    this.bpjs,
    this.usia_menikah_pertama,
    this.pernikahan_ke,
    this.rhesus,
    this.image,
  });

  Pasien.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nama = json['nama'];
    no_kk = json['no_kk'];
    nik = json['nik'];
    no_hp = json['no_hp'];
    alamat = json['alamat'];
    tanggal_lahir = json['tanggal_lahir'];
    nama_suami = json['nama_suami'];
    no_hp_suami = json['no_hp_suami'];
    desa_id = json['desa_id'];
    lat = json['lat'];
    long = json['long'];
    gol_darah = json['gol_darah'];
    bpjs = json['bpjs'];
    usia_menikah_pertama = json['usia_menikah_pertama'];
    pernikahan_ke = json['pernikahan_ke'];
    rhesus = json['rhesus'];
    image = json['image'];
  }
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['nama'] = nama;
    data['nik'] = nik;
    data['no_kk'] = no_kk;
    data['no_hp'] = no_hp;
    data['alamat'] = alamat;
    data['tanggal_lahir'] = tanggal_lahir;
    data['nama_suami'] = nama_suami;
    data['no_hp_suami'] = no_hp_suami;
    data['desa_id'] = desa_id;
    data['lat'] = lat;
    data['long'] = long;
    data['gol_darah'] = gol_darah;
    data['usia_menikah_pertama'] = usia_menikah_pertama;
    data['pernikahan_ke'] = pernikahan_ke;
    data['bpjs'] = bpjs;
    data['rhesus'] = rhesus;
    return data;
  }

  Map<String, dynamic> toJsonForServer() {
    return {
      'id': id,
      'nama': nama,
      'nik': nik,
      'no_kk': no_kk,
      'no_hp': no_hp,
      'nama_suami': nama_suami,
      'no_hp_suami': no_hp_suami,
      'alamat': alamat,
      'tanggal_lahir': tanggal_lahir,
      'desa_id': desa_id,
      'lat': lat,
      'long': long,
      'gol_darah': gol_darah,
      'bpjs': bpjs,
      'usia_menikah_pertama': usia_menikah_pertama,
      'pernikahan_ke': pernikahan_ke,
      'rhesus': rhesus,
    };
  }

  static List<Pasien> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Pasien.fromJson(e)).toList();
  }
}
