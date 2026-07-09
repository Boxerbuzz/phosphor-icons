// ignore_for_file: non_const_argument_for_const_parameter

library phosphor_flutter;

import 'package:flutter/widgets.dart';
import 'phosphor_icon_data.dart';

/// A widget that renders a Phosphor icon.
///
/// Supports all icon styles including duotone (two-layer) rendering.
/// Accepts a [PhosphorIconData] as the icon to display.
class PhosphorIcon extends StatelessWidget {
  /// Creates a Phosphor icon.
  ///
  /// The [icon] parameter is required and must be a [PhosphorIconData] or
  /// one of its subclasses like [PhosphorFlatIconData] or
  /// [PhosphorDuotoneIconData].
  ///
  /// [duotoneSecondaryOpacity] controls the opacity of the background layer
  /// for duotone icons (default 0.20).
  ///
  /// [duotoneSecondaryColor] overrides the color of the background layer
  /// for duotone icons; defaults to the primary [color].
  const PhosphorIcon(
    this.icon, {
    Key? key,
    this.size,
    this.fill,
    this.weight,
    this.grade,
    this.opticalSize,
    this.color,
    this.shadows,
    this.semanticLabel,
    this.textDirection,
    this.duotoneSecondaryOpacity = 0.20,
    this.duotoneSecondaryColor,
  });

  /// The icon to display.
  final PhosphorIconData icon;

  /// The size of the icon in logical pixels.
  final double? size;

  /// The fill level of the icon, between 0.0 and 1.0.
  final double? fill;

  /// The stroke weight of the icon, between 0.0 and 1.0.
  final double? weight;

  /// The grade level of the icon, affecting stroke thickness.
  final double? grade;

  /// The optical size of the icon.
  final double? opticalSize;

  /// The color to use when drawing the icon.
  final Color? color;

  /// Shadows to cast under the icon.
  final List<Shadow>? shadows;

  /// A semantic label for accessibility.
  final String? semanticLabel;

  /// The text direction for the icon.
  final TextDirection? textDirection;

  /// Opacity of the secondary (background) layer for duotone icons.
  final double duotoneSecondaryOpacity;

  /// Color override for the secondary (background) layer for duotone icons.
  final Color? duotoneSecondaryColor;

  IconData _toIconData(PhosphorIconData data) {
    return const IconData(
      data.codePoint,
      fontFamily: data.fontFamily,
      fontPackage: 'phosphor_flutter',
      matchTextDirection: true,
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryIconData = _toIconData(icon);

    if (icon is PhosphorDuotoneIconData) {
      final duotoneIcon = icon as PhosphorDuotoneIconData;
      return Stack(
        alignment: Alignment.center,
        children: [
          Opacity(
            opacity: duotoneSecondaryOpacity,
            child: Icon(
              _toIconData(duotoneIcon.secondary),
              size: size,
              fill: fill,
              weight: weight,
              grade: grade,
              opticalSize: opticalSize,
              color: duotoneSecondaryColor ?? color,
              shadows: shadows,
              semanticLabel: semanticLabel,
              textDirection: textDirection,
            ),
          ),
          Icon(
            primaryIconData,
            size: size,
            fill: fill,
            weight: weight,
            grade: grade,
            opticalSize: opticalSize,
            color: color,
            shadows: shadows,
            semanticLabel: semanticLabel,
            textDirection: textDirection,
          ),
        ],
      );
    }
    return Icon(
      primaryIconData,
      size: size,
      fill: fill,
      weight: weight,
      grade: grade,
      opticalSize: opticalSize,
      color: color,
      shadows: shadows,
      semanticLabel: semanticLabel,
      textDirection: textDirection,
    );
  }
}
