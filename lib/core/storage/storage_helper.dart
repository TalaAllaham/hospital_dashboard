import 'package:get_storage/get_storage.dart';

class StorageHelper {
  StorageHelper._();
  static final StorageHelper _instance = StorageHelper._();
  factory StorageHelper() => _instance;

  static Future<void> init() async => await GetStorage.init();

  final GetStorage _storage = GetStorage();


  Future<void> setValue(String key, dynamic value) async {
    await _storage.write(key, value);
  }

  void removeValue(String key) {
    _storage.remove(key);
  }

  dynamic getValue(String key) {
    return _storage.read(key);
  }

  bool containsKey(String key) {
    return _storage.hasData(key);
  }

  Future<void> setToken(String token) async => await setValue('token', token);

  void removeToken() => removeValue('token');

  String? get token => getValue('token');

  bool get hasToken => containsKey('token');

  List<String> getSpecialties() {
    final data = getValue('specialties');
    if (data is List<dynamic>) {
      return data.map((e) => e.toString()).toList();
    }
    return [];
  }

  Future<void> addSpeciality(String name1,String name2) async {
    final specialties = getSpecialties();
    if (!specialties.contains(name1)) {
      specialties.add(name1);
      await setValue('specialties', specialties);
    }
  }
}
