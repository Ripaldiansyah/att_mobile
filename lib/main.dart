import 'package:get/get.dart';
import 'package:hyper_ui/core.dart' hide GetHelper;
import 'package:flutter/material.dart';

import 'package:intl/date_symbol_data_local.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('id_ID', null);
  await Diointerceptors.init();
  await DBService.init();
  runMainApp();
}

runMainApp() async {
  return runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({Key? key}) : super(key: key);

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Joe Absensi',
      navigatorKey: Get.key,
      locale: Locale('id', 'ID'), // Menentukan lokal
      fallbackLocale: Locale('en', 'US'),
      debugShowCheckedModeBanner: false,
      theme: getDefaultTheme(),
      // home: LoginView(),
      home: DBService.get("token") == null ? LoginView() : MenuListView(),
      onGenerateRoute: (routeSettings) {
        print(routeSettings.name);
        return null;
      },
    );
  }
}
