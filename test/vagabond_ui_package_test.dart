import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:vagabonbd_ui_package/vagabonbd_ui_package.dart';

void main() {
  test('VagabondColors contains correct color tokens', () {
    expect(VagabondColors.primary, const Color(0xFF6366F1));
    expect(VagabondColors.backgroundSlate, const Color(0xFF0F172A));
    expect(VagabondColors.backgroundIndigo, const Color(0xFF1E1B4B));
    expect(VagabondColors.secondary, const Color(0xFF3B82F6));
    expect(VagabondColors.success, const Color(0xFF10B981));
    expect(VagabondColors.warning, const Color(0xFFF59E0B));
    expect(VagabondColors.error, const Color(0xFFEF4444));
  });

  testWidgets('CustomButton renders text and triggers callback', (tester) async {
    bool tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomButton(
            text: 'Submit',
            onPressed: () => tapped = true,
          ),
        ),
      ),
    );

    expect(find.text('Submit'), findsOneWidget);
    await tester.tap(find.text('Submit'));
    expect(tapped, isTrue);
  });

  testWidgets('SearchInput renders and updates text', (tester) async {
    final controller = TextEditingController();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SearchInput(
            controller: controller,
            hintText: 'Search people...',
          ),
        ),
      ),
    );

    expect(find.text('Search people...'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'Alice');
    expect(controller.text, 'Alice');
  });

  testWidgets('CustomTextFormField renders label and accepts input', (tester) async {
    final controller = TextEditingController();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomTextFormField(
            controller: controller,
            labelText: 'Email Address',
          ),
        ),
      ),
    );

    expect(find.text('Email Address'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), 'test@example.com');
    expect(controller.text, 'test@example.com');
  });

  testWidgets('GlassCard renders child widget', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: GlassCard(
            child: Text('Card Content'),
          ),
        ),
      ),
    );

    expect(find.text('Card Content'), findsOneWidget);
  });
}
