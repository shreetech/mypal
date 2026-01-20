import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class ThemeService {
  final getstorage = GetStorage();
  final storagekey = "isDarkMode";
  RxBool isdarkmode = false.obs;

  ThemeMode getThememode() {
    return isSavedDarkmode() ? ThemeMode.dark : ThemeMode.light;
  }

  bool isSavedDarkmode() {
    return getstorage.read(storagekey) ?? false;
  }

  void saveThememode(bool isDrakmode) {
    isdarkmode.value = isDrakmode;
    getstorage.write(storagekey, isDrakmode);
  }

  void changeThemeMode() {
    Get.changeThemeMode(isSavedDarkmode() ? ThemeMode.light : ThemeMode.dark);
    saveThememode(!isSavedDarkmode());
  }

  RxBool isdarkmodecheck() {
    return isdarkmode;
  }
}
