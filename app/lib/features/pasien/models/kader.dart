class Kader {
  var id;
  var nik;
  var user_id;
  var nama;
  var lat;
  var long;
  var no_hp;
  var golongan_darah;
  var rhesus;
  var tanggal_lahir;
  var jenis_kelamin;
  var alamat;
  var pekerjaan_id;
  var kecamatan_id;
  var desa_id;
  var puskesmas_id;

  Kader({
    this.id,
    this.nik,
    this.user_id,
    this.nama,
    this.lat,
    this.long,
    this.no_hp,
    this.golongan_darah,
    this.rhesus,
    this.tanggal_lahir,
    this.jenis_kelamin,
    this.alamat,
    this.pekerjaan_id,
    this.kecamatan_id,
    this.desa_id,
    this.puskesmas_id,
  });

  Kader.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nik = json['nik'];
    user_id = json['user_id'];
    nama = json['nama'];
    lat = json['lat'];
    long = json['long'];
    no_hp = json['no_hp'];
    golongan_darah = json['golongan_darah'];
    rhesus = json['rhesus'];
    tanggal_lahir = json['tanggal_lahir'];
    jenis_kelamin = json['jenis_kelamin'];
    alamat = json['alamat'];
    pekerjaan_id = json['pekerjaan_id'];
    kecamatan_id = json['kecamatan_id'];
    desa_id = json['desa_id'];
    puskesmas_id = json['puskesmas_id'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['nik'] = nik;
    data['user_id'] = user_id;
    data['nama'] = nama;
    data['lat'] = lat;
    data['long'] = long;
    data['no_hp'] = no_hp;
    data['golongan_darah'] = golongan_darah;
    data['rhesus'] = rhesus;
    data['tanggal_lahir'] = tanggal_lahir;
    data['jenis_kelamin'] = jenis_kelamin;
    data['alamat'] = alamat;
    data['pekerjaan_id'] = pekerjaan_id;
    data['kecamatan_id'] = kecamatan_id;
    data['desa_id'] = desa_id;
    data['puskesmas_id'] = puskesmas_id;
    return data;
  }

  static List<Kader> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Kader.fromJson(e)).toList();
  }
}
