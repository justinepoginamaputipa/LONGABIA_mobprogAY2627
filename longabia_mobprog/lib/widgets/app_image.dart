import 'package:flutter/material.dart';

import '../constants.dart';

// Enhancement 1: one widget that shows an image from either the internet
// or the assets folder, with a fallback when the value is empty or broken.
//   'https://...'          -> Image.network
//   'assets/images/x.png'  -> Image.asset
//   '' or null             -> fallback
class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.source,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.fallback,
  });

  final String? source;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? fallback; // shown when the image is empty or fails to load

  static bool isEmpty(String? source) => source == null || source.trim().isEmpty;
  static bool isNetwork(String source) =>
      source.startsWith('http://') || source.startsWith('https://');

  Widget _fallback() =>
      fallback ??
      Container(
        width: width,
        height: height,
        color: APP_TEXT_COLOR_WHITE,
        alignment: Alignment.center,
        child: const Icon(Icons.image_not_supported_outlined,
            color: APP_LIGHT_PRIMARY, size: 40),
      );

  @override
  Widget build(BuildContext context) {
    if (isEmpty(source)) return _fallback();
    final String src = source!.trim();

    if (isNetwork(src)) {
      return Image.network(
        src,
        width: width,
        height: height,
        fit: fit,
        // spinner while the picture downloads
        loadingBuilder: (context, child, progress) => progress == null
            ? child
            : SizedBox(
                width: width,
                height: height,
                child: const Center(
                  child: CircularProgressIndicator(color: APP_LIGHT_PRIMARY),
                ),
              ),
        errorBuilder: (context, error, stack) => _fallback(),
      );
    }

    return Image.asset(
      src,
      width: width,
      height: height,
      fit: fit,
      cacheWidth: 800, // load big images at screen size
      errorBuilder: (context, error, stack) => _fallback(),
    );
  }
}
