class Desa {
  int? id;
  String? desa;
  var puskesmas_id;
  String? lat;
  String? long;

  Desa({
    this.id,
    this.desa,
    this.puskesmas_id,
    this.lat,
    this.long,
  });

  Desa.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    desa = json['desa'];
    puskesmas_id = json['puskesmas_id'];
    lat = json['lat'];
    long = json['long'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['desa'] = desa;
    data['puskesmas_id'] = puskesmas_id;
    data['lat'] = lat;
    data['long'] = long;
    return data;
  }

  static List<Desa> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Desa.fromJson(e)).toList();
  }
}
