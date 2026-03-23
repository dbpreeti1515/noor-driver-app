import 'dart:developer';

import 'package:get_storage/get_storage.dart';

//managing local storage using the GetStorage package in Flutter.

class AppLocalStorage {
  GetStorage? _storage;

  // Singleton instance
  static AppLocalStorage? _instance;

  AppLocalStorage._internal();

  factory AppLocalStorage.instance() {
    _instance ??= AppLocalStorage._internal();
    return _instance!;
  }

  static Future<void> init(String bucketName) async {
    log("💾 AppLocalStorage: Initializing with bucket: $bucketName");
    try {
      await GetStorage.init(bucketName);
      _instance = AppLocalStorage.instance();
      _instance!._storage = GetStorage(bucketName);
      log(" AppLocalStorage: Initialization SUCCESS. Storage ready.");
    } catch (e) {
      log("🔴 AppLocalStorage: Initialization FAILED: $e");
    }
  }

  // Reset AppLocalStorage initialization
  static Future<void> reset() async {
    await AppLocalStorage.instance().clearAll();
    _instance = null;
  }

  // Generic method to save data
  Future<void> writeData<T>(String key, T value) async {
    if (_storage == null) {
      log(
        "🔴 AppLocalStorage Error: Storage not initialized when writing $key",
      );
      return;
    }
    await _storage!.write(key, value);
  }

  // Generic method to save data if null
  Future<void> writeDataIfNull<T>(String key, T value) async {
    if (_storage == null) {
      log(
        "🔴 AppLocalStorage Error: Storage not initialized when writing (ifNotNull) $key",
      );
      return;
    }
    if (_storage!.read(key) == null) {
      await _storage!.write(key, value);
    }
  }

  // Generic method to read data
  T? readData<T>(String key) {
    if (_storage == null) {
      log(
        "🔴 AppLocalStorage Error: Storage not initialized when reading $key",
      );
      return null;
    }
    return _storage!.read<T>(key);
  }

  // Generic method to remove data
  Future<void> removeData(String key) async {
    if (_storage == null) {
      log(
        "🔴 AppLocalStorage Error: Storage not initialized when removing $key",
      );
      return;
    }
    await _storage!.remove(key);
  }

  // Clear all data in storage
  Future<void> clearAll() async {
    if (_storage == null) {
      log(
        "🔴 AppLocalStorage Error: Storage not initialized when clearing all",
      );
      return;
    }
    await _storage!.erase();
  }
}
