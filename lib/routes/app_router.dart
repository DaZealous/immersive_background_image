import 'package:flutter/material.dart';
import 'package:immersive_image/routes/routes_name.dart';
import 'package:immersive_image/screens/immersive_image_screen.dart';
import 'package:immersive_image/screens/provider/immersive_image_provider.dart';
import 'package:provider/provider.dart';

class AppRouter {
  static Map<String, Widget Function(BuildContext)> routes = {
    RoutesName.immersiveImageScreen: (context) {
      return ChangeNotifierProvider(
        create: (context) {
          return ImmersiveImageProvider();
        },
        child: ImmersiveImageScreen(),
      );
    },
  };
}
