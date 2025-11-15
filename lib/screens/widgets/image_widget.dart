import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'image_shimmer.dart';

class ImageWidget extends StatelessWidget{

  final String imageUrl;

  const ImageWidget({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return CachedNetworkImage(
      imageUrl: imageUrl,
      fit: BoxFit.cover,
      placeholder: (context, url) => ImageShimmer(),
      errorWidget: (context, url, error) => Image.asset(
        'assets/images/error_placeholder.webp',
        fit: BoxFit.cover,
      ),
    );
  }
}