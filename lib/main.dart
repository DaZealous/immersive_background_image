import 'package:flutter/material.dart';
import 'package:immersive_image/routes/app_router.dart';
import 'package:immersive_image/routes/routes_name.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aurora Immersive Effect',
     themeMode: ThemeMode.system,
      initialRoute: RoutesName.immersiveImageScreen,
      routes: AppRouter.routes,
    );
  }
}