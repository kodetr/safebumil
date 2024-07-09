class PasienResponseModel {
  String? pesan;
  List<Data>? data;

  PasienResponseModel({this.pesan, this.data});

  PasienResponseModel.fromJson(Map<String, dynamic> json) {
    pesan = json['pesan'];
    if (json['data'] != null) {
      data = <Data>[];
      json['data'].forEach((v) {
        data!.add(Data.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['pesan'] = pesan;
    if (this.data != null) {
      data['data'] = this.data!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Data {
  int? id;
  String? kodeRm;
  String? nama;
  String? nik;
  String? noKk;
  String? noHp;
  String? noHpSuami;
  String? alamat;
  String? tanggalLahir;
  String? kecamatan;
  String? desa;
  double? lat;
  double? long;
  String? golDarah;
  String? rhesus;

  Data(
      {this.id,
      this.kodeRm,
      this.nama,
      this.nik,
      this.noKk,
      this.noHp,
      this.noHpSuami,
      this.alamat,
      this.tanggalLahir,
      this.kecamatan,
      this.desa,
      this.lat,
      this.long,
      this.golDarah,
      this.rhesus});

  Data.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    kodeRm = json['kode_rm'];
    nama = json['nama'];
    nik = json['nik'];
    noKk = json['no_kk'];
    noHp = json['no_hp'];
    noHpSuami = json['no_hp_suami'];
    alamat = json['alamat'];
    tanggalLahir = json['tanggal_lahir'];
    kecamatan = json['kecamatan'];
    desa = json['desa'];
    lat = json['lat'];
    long = json['long'];
    golDarah = json['gol_darah'];
    rhesus = json['rhesus'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['kode_rm'] = kodeRm;
    data['nama'] = nama;
    data['nik'] = nik;
    data['no_kk'] = noKk;
    data['no_hp'] = noHp;
    data['no_hp_suami'] = noHpSuami;
    data['alamat'] = alamat;
    data['tanggal_lahir'] = tanggalLahir;
    data['kecamatan'] = kecamatan;
    data['desa'] = desa;
    data['lat'] = lat;
    data['long'] = long;
    data['gol_darah'] = golDarah;
    data['rhesus'] = rhesus;
    return data;
  }
}
