import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

void main() {
  group('IconData Compatibility Tests', () {
    test('PhosphorIconData iconData returns valid IconData', () {
      final phosphorIcon = PhosphorIconsRegular.airplane;
      final iconData = phosphorIcon.iconData;

      expect(iconData, isA<IconData>());
      expect(iconData.codePoint, equals(phosphorIcon.codePoint));
      expect(iconData.fontFamily, equals('PhosphorRegular'));
      expect(iconData.fontPackage, equals('phosphor_flutter'));
    });

    test('PhosphorIconData short alias .i works', () {
      final phosphorIcon = PhosphorIconsRegular.heart;
      final iconData = phosphorIcon.i;

      expect(iconData, isA<IconData>());
      expect(iconData.codePoint, equals(phosphorIcon.codePoint));
    });

    test('All icon styles can convert to IconData', () {
      final icons = [
        PhosphorIconsRegular.star,
        PhosphorIconsThin.star,
        PhosphorIconsLight.star,
        PhosphorIconsBold.star,
        PhosphorIconsFill.star,
      ];

      for (final icon in icons) {
        final iconData = icon.iconData;
        expect(iconData, isA<IconData>());
        expect(iconData.fontPackage, equals('phosphor_flutter'));
      }
    });

    test('Duotone icons can convert to IconData', () {
      final duotoneIcon = PhosphorIconsDuotone.airplane;
      final iconData = duotoneIcon.iconData;

      expect(iconData, isA<IconData>());
      expect(iconData.fontFamily, equals('PhosphorDuotone'));
      expect(iconData.fontPackage, equals('phosphor_flutter'));
      
      // Duotone should have secondary layer
      expect(duotoneIcon.secondary, isA<PhosphorIconData>());
    });

    testWidgets('Icon widget can use PhosphorIconData with .iconData', 
        (WidgetTester tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Icon(
            PhosphorIconsRegular.airplane.iconData,
            size: 32,
          ),
        ),
      );

      expect(find.byType(Icon), findsOneWidget);
    });

    testWidgets('Icon widget can use PhosphorIconData with .i shorthand', 
        (WidgetTester tester) async {
      await tester.pumpWidget(
        Directionality(
          textDirection: TextDirection.ltr,
          child: Icon(
            PhosphorIconsRegular.airplane.i,
            size: 32,
          ),
        ),
      );

      expect(find.byType(Icon), findsOneWidget);
    });

    testWidgets('PhosphorIcon widget works with PhosphorIconData', 
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: PhosphorIcon(
            PhosphorIconsRegular.airplane,
            size: 32,
          ),
        ),
      );

      expect(find.byType(PhosphorIcon), findsOneWidget);
    });

    testWidgets('PhosphorIcon renders duotone icons with two layers', 
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const Directionality(
          textDirection: TextDirection.ltr,
          child: PhosphorIcon(
            PhosphorIconsDuotone.airplane,
            size: 32,
          ),
        ),
      );

      // Duotone icons render as a Stack with two Icon widgets
      expect(find.byType(PhosphorIcon), findsOneWidget);
      expect(find.byType(Stack), findsOneWidget);
      expect(find.byType(Icon), findsNWidgets(2)); // Foreground + background
    });
  });
}
