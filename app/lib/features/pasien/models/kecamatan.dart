class Kecamatan {
  int? id;
  String? nama;

  Kecamatan({
    this.id,
    this.nama,
  });

  Kecamatan.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    nama = json['nama'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['id'] = id;
    data['nama'] = nama;
    return data;
  }

  static List<Kecamatan> toJsonList(List? data) {
    if (data == null || data.isEmpty) return [];
    return data.map((e) => Kecamatan.fromJson(e)).toList();
  }
}
