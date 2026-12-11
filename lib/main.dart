import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';

import 'constants/app_constants.dart';
import 'constants/custome_theme.dart';
import 'features/notification/data/notice_data_module.dart';
import 'features/notification/domain/repositories/notice_repository.dart';
import 'features/setting/data/theme_repository_impl.dart';
import 'features/setting/domain/repositories/theme_repository.dart';
import 'features/setting/presentation/controllers/theme_controller.dart';
import 'gen/locale_keys.g.dart';
import 'helpers/all_routes.dart';
import 'helpers/helper_methods.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await GetStorage.init();
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final savedLang = appData.read<String>(kKeyLanguageCode);
  final startLocale = Locale(
    savedLang == kKeyBangla ? kKeyBangla : kKeyEnglish,
  );

  final noticeRepo = createNoticeRepository();
  final themeRepo = createThemeRepository();

  runApp(
    EasyLocalization(
      supportedLocales: const [Locale(kKeyEnglish), Locale(kKeyBangla)],
      path: 'assets/translations',
      fallbackLocale: const Locale(kKeyEnglish),
      startLocale: startLocale,
      child: ProviderScope(
        overrides: [
          noticeRepositoryProvider.overrideWithValue(noticeRepo),
          themeRepositoryProvider.overrideWithValue(themeRepo),
        ],
        child: const Notice101App(),
      ),
    ),
  );
}

class Notice101App extends ConsumerWidget {
  const Notice101App({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeControllerProvider);

    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, _) => MaterialApp.router(
        debugShowCheckedModeBanner: false,
        onGenerateTitle: (_) => LocaleKeys.app_name.tr(),
        theme: CustomTheme.light,
        darkTheme: CustomTheme.dark,
        themeMode: themeMode,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        routerConfig: appRouter,
      ),
    );
  }
}
