import 'package:app/features/auth/models/login_response_model.dart';
import 'package:get_storage/get_storage.dart';

mixin CacheManager {
  Future<bool> saveToken(LoginResponseModel? response) async {
    final box = GetStorage();
    await box.write(CacheManagerKey.ID.toString(), response!.id);
    await box.write(CacheManagerKey.NAMA.toString(), response.nama);
    await box.write(CacheManagerKey.NOHP.toString(), response.nohp);
    await box.write(CacheManagerKey.EMAIL.toString(), response.email);
    await box.write(CacheManagerKey.ROLE.toString(), response.role);
    await box.write(
        CacheManagerKey.PUSKESMASID.toString(), response.puskesmasId);
    await box.write(CacheManagerKey.DESAID.toString(), response.desaId);
    await box.write(CacheManagerKey.TOKEN.toString(), response.token);
    return true;
  }

  int? getId() {
    final box = GetStorage();
    return box.read(CacheManagerKey.ID.toString());
  }

  String? getNama() {
    final box = GetStorage();
    return box.read(CacheManagerKey.NAMA.toString());
  }

  String? getNoHp() {
    final box = GetStorage();
    return box.read(CacheManagerKey.NOHP.toString());
  }

  String? getEmail() {
    final box = GetStorage();
    return box.read(CacheManagerKey.EMAIL.toString());
  }

  String? getRole() {
    final box = GetStorage();
    return box.read(CacheManagerKey.ROLE.toString());
  }

  int? getPuskesmasId() {
    final box = GetStorage();
    return box.read(CacheManagerKey.PUSKESMASID.toString());
  }

  int? getDesaId() {
    final box = GetStorage();
    return box.read(CacheManagerKey.DESAID.toString());
  }

  String? getToken() {
    final box = GetStorage();
    return box.read(CacheManagerKey.TOKEN.toString());
  }

  Future<void> removeToken() async {
    final box = GetStorage();
    await box.remove(CacheManagerKey.ID.toString());
    await box.remove(CacheManagerKey.NAMA.toString());
    await box.remove(CacheManagerKey.NOHP.toString());
    await box.remove(CacheManagerKey.EMAIL.toString());
    await box.remove(CacheManagerKey.ROLE.toString());
    await box.remove(CacheManagerKey.PUSKESMASID.toString());
    await box.remove(CacheManagerKey.DESAID.toString());
    await box.remove(CacheManagerKey.TOKEN.toString());
  }
}

// ignore: constant_identifier_names
enum CacheManagerKey { ID, NAMA, NOHP, EMAIL, ROLE, PUSKESMASID, DESAID, TOKEN }
