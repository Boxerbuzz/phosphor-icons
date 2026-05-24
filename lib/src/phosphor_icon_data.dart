library phosphor_flutter;

/// Identifies a Phosphor icon by its code point and font style.
///
/// Use [PhosphorIcon] to render icons of this type.
class PhosphorIconData {
  /// Creates a Phosphor icon identifier.
  ///
  /// The [codePoint] is the Unicode code point in the Phosphor icon font.
  /// The [style] determines which font family is used (e.g. 'Regular', 'Bold').
  const PhosphorIconData(this.codePoint, String style)
      : fontFamily = 'Phosphor$style';

  /// The Unicode code point of this icon in the Phosphor font.
  final int codePoint;

  /// The font family name (e.g. "PhosphorRegular", "PhosphorBold").
  final String fontFamily;
}

/// A single-layer Phosphor icon.
///
/// Used for all non-duotone icon styles: regular, thin, light, bold, and fill.
class PhosphorFlatIconData extends PhosphorIconData {
  /// Creates a flat (single-layer) Phosphor icon.
  const PhosphorFlatIconData(int codePoint, String style)
      : super(codePoint, style);
}

/// A two-layer Phosphor duotone icon.
///
/// Duotone icons consist of a foreground layer and a secondary background
/// layer rendered at reduced opacity. Use [PhosphorIcon] to render these.
class PhosphorDuotoneIconData extends PhosphorIconData {
  /// Creates a duotone Phosphor icon with a [secondary] background layer.
  const PhosphorDuotoneIconData(int codePoint, this.secondary)
      : super(codePoint, 'Duotone');

  /// The background layer icon rendered underneath the foreground.
  final PhosphorIconData secondary;
}
