class MapPasien {
  int? idPasien;
  String? namaIbu;
  String? noHPNoWa;
  String? desa;
  double? lat;
  double? long;

  MapPasien({
    this.idPasien,
    this.namaIbu,
    this.noHPNoWa,
    this.desa,
    this.lat,
    this.long,
  });

  MapPasien.fromJson(Map<String, dynamic> json) {
    idPasien = json['idPasien'];
    namaIbu = json['namaIbu'];
    noHPNoWa = json['noHPNoWa'];
    desa = json['desa'];
    lat = json['lat'];
    long = json['long'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['idPasien'] = idPasien;
    data['namaIbu'] = namaIbu;
    data['noHPNoWa'] = noHPNoWa;
    data['desa'] = desa;
    data['delatsa'] = lat;
    data['long'] = long;

    return data;
  }

  static List<MapPasien> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => MapPasien.fromJson(e)).toList();
  }
}
