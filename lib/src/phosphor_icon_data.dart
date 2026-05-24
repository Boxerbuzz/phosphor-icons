library phosphor_flutter;

class PhosphorIconData {
  const PhosphorIconData(this.codePoint, String style)
      : fontFamily = 'Phosphor$style';

  final int codePoint;
  final String fontFamily;
}

class PhosphorFlatIconData extends PhosphorIconData {
  const PhosphorFlatIconData(int codePoint, String style)
      : super(codePoint, style);
}

class PhosphorDuotoneIconData extends PhosphorIconData {
  const PhosphorDuotoneIconData(int codePoint, this.secondary)
      : super(codePoint, 'Duotone');

  final PhosphorIconData secondary;
}
