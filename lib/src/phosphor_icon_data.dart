library phosphor_flutter;

import 'package:flutter/widgets.dart';

/// Identifies a Phosphor icon by its code point and font style.
///
/// Due to Flutter's IconData being a final class, PhosphorIconData cannot
/// extend it. Use the `.iconData` getter for seamless Icon widget compatibility.
///
/// **Quick Usage:**
/// ```dart
/// Icon(PhosphorIconsRegular.heart.iconData)
/// Icon(PhosphorIcons.heart().iconData)
/// ```
///
/// For duotone icons, use [PhosphorIcon] widget for proper two-layer rendering.
class PhosphorIconData {
  /// Creates a Phosphor icon identifier.
  const PhosphorIconData(this.codePoint, String style)
      : fontFamily = 'Phosphor$style';

  /// The Unicode code point of this icon in the Phosphor font.
  final int codePoint;

  /// The font family name (e.g. "PhosphorRegular", "PhosphorBold").
  final String fontFamily;

  /// Converts to Flutter's IconData for use with Icon widget.
  ///
  /// This is the primary way to use Phosphor icons with Flutter's standard widgets.
  IconData get iconData => IconData(
        codePoint,
        fontFamily: fontFamily,
        fontPackage: 'phosphor_flutter',
        matchTextDirection: true,
      );
  
  /// Short alias for iconData getter (for convenience).
  /// 
  /// Usage: `Icon(PhosphorIconsRegular.heart.i)`
  IconData get i => iconData;
}

/// A single-layer Phosphor icon.
class PhosphorFlatIconData extends PhosphorIconData {
  /// Creates a flat (single-layer) Phosphor icon.
  const PhosphorFlatIconData(int codePoint, String style) : super(codePoint, style);
}

/// A two-layer Phosphor duotone icon.
///
/// **Must use [PhosphorIcon] widget** to render both layers properly.
class PhosphorDuotoneIconData extends PhosphorIconData {
  /// Creates a duotone Phosphor icon with a [secondary] background layer.
  const PhosphorDuotoneIconData(int codePoint, this.secondary)
      : super(codePoint, 'Duotone');

  /// The background layer icon.
  final PhosphorIconData secondary;
}

