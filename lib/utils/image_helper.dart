import 'package:flutter/widgets.dart';

extension ImageHelper on String {
  /// Convert asset path string to Image widget
  Image toImage({
    double? width,
    double? height,
    BoxFit? fit,
    Color? color,
    BlendMode? colorBlendMode,
    AlignmentGeometry alignment = Alignment.center,
  }) {
    return Image.asset(
      this,
      width: width,
      height: height,
      fit: fit,
      color: color,
      colorBlendMode: colorBlendMode,
      alignment: alignment,
    );
  }

  /// Convert asset path string to AssetImage
  AssetImage toAssetImage() {
    return AssetImage(this);
  }
}
