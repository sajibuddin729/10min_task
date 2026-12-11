import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../../../../constants/app_constants.dart';
import '../../../../helpers/helper_methods.dart';
import '../domain/repositories/theme_repository.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  ThemeRepositoryImpl(this._box);
  final GetStorage _box;

  @override
  ThemeMode readThemeMode() {
    final raw = _box.read<String>(kKeyThemeMode);
    return ThemeMode.values.firstWhere(
      (m) => m.name == raw,
      orElse: () => ThemeMode.light,
    );
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) =>
      _box.write(kKeyThemeMode, mode.name);
}

ThemeRepository createThemeRepository() => ThemeRepositoryImpl(appData);
