import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:freshchat_sdk/freshchat_sdk.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:hive_ce_flutter/hive_flutter.dart';
import 'package:lehttp_overrides/lehttp_overrides.dart';
import 'package:wayaquick/features/kyc/controller/kyc_controller.dart';

import 'app/di/app_module.dart';
import 'app/router/router.dart';
import 'core/config/app_config.dart';
import 'core/constants/store_keys.dart';
import 'core/theme/dark_theme.dart';
import 'core/theme/light_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Initialize Environment variables configuration
  AppConfig.init(appFlavor);
  //Hello MAin
  if (Platform.isAndroid) {
    HttpOverrides.global = LEHttpOverrides();
  }
  await GetStorage.init();
  await GetStorage.init('MyPref');
  await Hive.initFlutter();
  await Hive.openBox<String>(StoreKeys.settingsBox);
  Get.lazyPut(() => KycController());

  // List<int> bytes = utf8.encode(iSRG_X1);
  // SecurityContext.defaultContext.setTrustedCertificatesBytes(bytes);

  Freshchat.init(
    "85d192a1-b6cf-4f2c-b4fd-ff4de1680438",
    "154d6abf-3b1b-4930-8586-f24c1665f434",
    "msdk.freshchat.com",
    fileSelectionEnabled: false,
    cameraCaptureEnabled: false,
    gallerySelectionEnabled: false,
  );
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);

  runApp(const ProviderScope(child: MyApp()));
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  final introdata = GetStorage();

  @override
  void initState() {
    super.initState();
    introdata.writeIfNull("display", false);
    introdata.writeIfNull("loggedinbefore", false);
    introdata.writeIfNull("reference code", '');
    introdata.writeIfNull("account number", '');
    introdata.writeIfNull("merchantId", '');
    introdata.writeIfNull("token", '');
  }

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      theme: lightTheme,
      darkTheme: darkTheme,
      themeMode: themeMode,
      routerConfig: ref.watch(routerProvider),
    );
    // return AppBuilder(builder: (context) {
    //   return GestureDetector(
    //     onTapDown: (tap) {
    //       SessionTimeout.resetSession();
    //     },
    //     child: GetMaterialApp(
    //       key: UniqueKey(),
    //       initialBinding: AuthBinding(),
    //       debugShowCheckedModeBanner: false,
    //       useInheritedMediaQuery: true,
    //       title: 'WayaQuick',
    //       themeMode: MyPref.darkMode.val ? ThemeMode.dark : ThemeMode.light,
    //       theme: AppThemes.lightTheme,
    //       darkTheme: AppThemes.darkTheme,
    //       color: getAppColor(Colors.black),
    //       home: const SplashScreen(),
    //     ),
    //   );
    // });
  }
}

class AppBuilder extends StatefulWidget {
  final Function(BuildContext) builder;

  const AppBuilder({super.key, required this.builder});

  @override
  AppBuilderState createState() => AppBuilderState();

  static AppBuilderState? of(BuildContext context) {
    return context.findRootAncestorStateOfType<AppBuilderState>();
  }
}

class AppBuilderState extends State<AppBuilder> {
  @override
  Widget build(BuildContext context) {
    return widget.builder(context);
  }

  void rebuild() {
    setState(() {});
  }
}
