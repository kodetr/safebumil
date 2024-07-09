class UserResponseModel {
  int? id;
  String? name;
  String? email;

  UserResponseModel({this.id, this.name, this.email});

  UserResponseModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    email = json['email'];
  }
}
