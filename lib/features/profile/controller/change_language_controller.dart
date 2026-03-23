import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:seer_app_driver_side/utils/constants/enum.dart';

class LanguageController extends GetxController {
  late final GetStorage storage;

  LanguageController({GetStorage? storage}) {
    this.storage = storage ?? GetStorage();
  }

  var selectedLanguageIndex = 0.obs;
  var selectedLanguage = ''.obs;
  var appLocale = const Locale('en').obs;

  List<AppLanguage> get _appLanguages => AppLanguage.values;

  List<String> get languages =>
      _appLanguages.map((e) {
        switch (e) {
          case AppLanguage.en:
            return 'English';
          case AppLanguage.ar:
            return 'Arabic';
          case AppLanguage.ur:
            return 'Urdu';
        }
      }).toList();

  List<String> get languageCodes => _appLanguages.map((e) => e.name).toList();

  @override
  void onInit() {
    super.onInit();
    _loadSavedLanguageSafely();
  }

  void _loadSavedLanguageSafely() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final savedLang = storage.read('language') ?? 'en';
      final index = languageCodes.indexOf(savedLang);

      if (index != -1) {
        selectedLanguageIndex.value = index;
        selectedLanguage.value = languages[index];
        appLocale.value = Locale(savedLang);

        // ✅ SAFE now
        Get.updateLocale(appLocale.value);
      }
    });
  }

  void selectLanguage(int index) {
    final selectedLangCode = languageCodes[index];
    final newLocale = Locale(selectedLangCode);

    selectedLanguageIndex.value = index;
    selectedLanguage.value = languages[index];
    appLocale.value = newLocale;

    storage.write('language', selectedLangCode);

    // ✅ User-triggered → always safe
    Get.updateLocale(newLocale);
  }
}
