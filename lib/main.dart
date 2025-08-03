import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'binding/initial_binding.dart';
import 'core/constant/app_routs.dart';
import 'core/services/services.dart';
import 'routs.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await asyncingData();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Platzi Store',
      initialBinding: InitialBinding(),
      getPages: routes,
      initialRoute: AppRouts.splashScreen,
    );
  }
}
