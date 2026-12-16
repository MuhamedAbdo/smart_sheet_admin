import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_sheet_admin/main.dart';

void main() {
  group('generateRandomCode unit tests', () {
    test('produces exactly 6 characters of alphanumeric string', () {
      final code = generateRandomCode();
      expect(code.length, equals(6));
      expect(RegExp(r'^[A-Za-z0-9]{6}$').hasMatch(code), isTrue);
    });

    test('generates diverse codes from allowed charset', () {
      final codes = <String>{};
      const allowedChars =
          'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';

      for (int i = 0; i < 100; i++) {
        final code = generateRandomCode();
        expect(code.length, equals(6));
        for (int j = 0; j < code.length; j++) {
          expect(allowedChars.contains(code[j]), isTrue);
        }
        codes.add(code);
      }

      // 100 generated random 6-character alphanumeric codes should be mostly unique
      expect(codes.length, greaterThanOrEqualTo(95));
    });
  });

  group('GeneratorScreen UI smoke test', () {
    testWidgets('UI elements render and field supports alphanumeric code',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: GeneratorScreen(),
        ),
      );

      // Verify key UI elements exist
      expect(find.text('لوحة تحكم المشرف - Super Admin'), findsOneWidget);
      expect(find.text('توليد'), findsOneWidget);
      expect(find.text('كود الاقتران (6 خانات):'), findsOneWidget);
      expect(find.text('نسخ الكود'), findsOneWidget);
      expect(find.text('واتساب'), findsOneWidget);

      final textField = tester.widget<TextField>(find.byType(TextField));
      expect(textField.maxLength, equals(6));
    });
  });
}
