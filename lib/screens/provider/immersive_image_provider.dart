import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:immersive_image/service/image_color_service.dart';

import '../../service/image_service.dart';

class ImmersiveImageProvider extends ChangeNotifier {
  String? imageUrl;
  // String? imageUrl = 'https://images.unsplash.com/photo-1469474968028-56623f02e42e';
  Color backgroundColor = Colors.grey.shade200;
  bool isLoading = true;

  Future<void> loadImage(AnimationController controller) async {
    isLoading = true;
    notifyListeners();
    controller.repeat();

    try {
      final url = await ImageService.fetchRandomImage();

      imageUrl = url;
      notifyListeners();

    } catch (e) {
      isLoading = false;
      notifyListeners();
      // ScaffoldMessenger.of(
      //   context,
      // ).showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      isLoading = false;
      notifyListeners();
      controller.stop();
      _generatePaletteColor();
    }
  }

  void _generatePaletteColor() async {
    if(imageUrl == null) return;
    final palette = await ImageColorService.getColorsFromImage(
      CachedNetworkImageProvider(imageUrl!),
    );
    if (palette.isNotEmpty) {
      final newColor = palette.first;
      backgroundColor = newColor;
      notifyListeners();
    }
  }
}
