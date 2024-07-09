class LoginResponseModel {
  String? token;
  String? pesan;
  int? id;
  String? nama;
  String? nohp;
  String? email;
  String? role;
  int? puskesmasId;
  int? desaId;

  LoginResponseModel({
    this.token,
    this.pesan,
    this.id,
    this.nama,
    this.nohp,
    this.email,
    this.role,
    this.puskesmasId,
    this.desaId,
  });

  LoginResponseModel.fromJson(Map<String, dynamic> json) {
    token = json['access-token'];
    pesan = json['pesan'];
    id = json['id'];
    nama = json['nama'];
    nohp = json['no_hp'];
    email = json['email'];
    role = json['role'];
    puskesmasId = json['puskesmas_id'];
    desaId = json['desa_id'];
  }
}
