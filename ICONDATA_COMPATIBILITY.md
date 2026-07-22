# IconData Compatibility Guide

## Overview

Due to Flutter's limitation where `IconData` is a `final` class (cannot be extended), `PhosphorIconData` and its subclasses cannot directly inherit from `IconData`. However, we provide full compatibility through the `toIconData()` method.

## Using Phosphor Icons with Flutter's Icon Widget

### Method 1: Use `.toIconData()` (Recommended for Icon widget)

```dart
import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

// Convert to IconData for use with Icon widget
Icon(
  PhosphorIconsRegular.airplane.toIconData(),
  size: 32,
  color: Colors.blue,
)
```

### Method 2: Use PhosphorIcon Widget (Recommended overall)

```dart
import 'package:phosphor_flutter/phosphor_flutter.dart';

// PhosphorIcon handles the conversion automatically
PhosphorIcon(
  PhosphorIconsRegular.airplane,
  size: 32,
  color: Colors.blue,
)
```

### Method 3: Extension Method

```dart
import 'package:phosphor_flutter/phosphor_flutter.dart';

// Use the .iconData extension getter
Icon(
  PhosphorIconsRegular.airplane.iconData,
  size: 32,
  color: Colors.blue,
)
```

## Why Can't PhosphorIconData Extend IconData?

Flutter's `IconData` class is marked as `final`, which means it cannot be extended in Dart. This is a deliberate design choice by the Flutter team to keep the IconData implementation simple and prevent subclass-related issues.

## Complete Examples

### Regular Icons with Icon Widget

```dart
Icon(
  PhosphorIconsRegular.heart.toIconData(),
  color: Colors.red,
  size: 24.0,
)

Icon(
  PhosphorIconsBold.star.toIconData(),
  color: Colors.yellow,
)

Icon(
  PhosphorIconsFill.house.toIconData(),
  color: Colors.blue,
)
```

### Regular Icons with PhosphorIcon Widget

```dart
PhosphorIcon(
  PhosphorIconsRegular.heart,
  color: Colors.red,
  size: 24.0,
)

PhosphorIcon(
  PhosphorIconsBold.star,
  color: Colors.yellow,
)

PhosphorIcon(
  PhosphorIconsFill.house,
  color: Colors.blue,
)
```

### Duotone Icons (Must use PhosphorIcon)

```dart
// Duotone icons REQUIRE PhosphorIcon widget for proper rendering
PhosphorIcon(
  PhosphorIconsDuotone.heart,
  color: Colors.red,
  duotoneSecondaryOpacity: 0.3,
)

// Using Icon widget with duotone will only show the foreground layer
Icon(
  PhosphorIconsDuotone.heart.toIconData(), // ⚠️ Only shows foreground
  color: Colors.red,
)
```

## API Reference

### PhosphorIconData

```dart
class PhosphorIconData {
  /// Convert to Flutter's IconData
  IconData toIconData()
  
  /// Extension getter for implicit conversion
  IconData get iconData
}
```

### All Icon Styles

- `PhosphorIconsRegular` - Regular weight icons
- `PhosphorIconsThin` - Thin weight icons  
- `PhosphorIconsLight` - Light weight icons
- `PhosphorIconsBold` - Bold weight icons
- `PhosphorIconsFill` - Filled icons
- `PhosphorIconsDuotone` - Duotone (two-layer) icons

## Migration Notes

If you were trying to use Phosphor icons directly with Icon widget and encountering type errors, simply add `.toIconData()` or `.iconData`:

```dart
// Before (doesn't work)
Icon(PhosphorIconsRegular.airplane)

// After (works)
Icon(PhosphorIconsRegular.airplane.toIconData())
// or
Icon(PhosphorIconsRegular.airplane.iconData)
```

## Best Practices

1. **For duotone icons**: Always use `PhosphorIcon` widget
2. **For single-layer icons**: Either approach works, but `PhosphorIcon` provides more features
3. **In IconButton or similar**: Use `.toIconData()` when required
4. **For better tree-shaking**: Import specific weight classes instead of using `PhosphorIcons.icon(style)`
