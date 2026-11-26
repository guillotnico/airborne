import 'package:airborne/app/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('airborne app démarre et affiche le titre', (tester) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: AirborneApp(),
      ),
    );

    expect(find.text('airborne'), findsWidgets);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
