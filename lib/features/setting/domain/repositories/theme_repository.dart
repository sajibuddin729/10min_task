import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'theme_repository.g.dart';

abstract interface class ThemeRepository {
  ThemeMode readThemeMode();
  Future<void> saveThemeMode(ThemeMode mode);
}

@Riverpod(keepAlive: true)
ThemeRepository themeRepository(Ref ref) =>
    throw UnimplementedError('Override themeRepositoryProvider in main.dart');
