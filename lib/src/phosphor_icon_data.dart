library phosphor_flutter;

import 'package:flutter/widgets.dart';

abstract class PhosphorIconData {
  const PhosphorIconData();

  IconData get data;
}

class PhosphorFlatIconData extends PhosphorIconData {
  final int codePoint;
  final String style;

  const PhosphorFlatIconData(this.codePoint, this.style);

  @override
  IconData get data => IconData(
        codePoint,
        fontFamily: 'Phosphor$style',
        fontPackage: 'phosphor_flutter',
        matchTextDirection: true,
      );
}

class PhosphorDuotoneIconData extends PhosphorIconData {
  final int codePoint;
  final PhosphorIconData secondary;

  const PhosphorDuotoneIconData(this.codePoint, this.secondary);

  @override
  IconData get data => IconData(
        codePoint,
        fontFamily: 'PhosphorDuotone',
        fontPackage: 'phosphor_flutter',
        matchTextDirection: true,
      );
}
