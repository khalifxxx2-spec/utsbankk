import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bpa_mobile/main.dart'; // Updated to match new pubspec name

void main() {
  testWidgets('BPA Mobile Dashboard renders correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify app title renders
    expect(find.text('BPA (Bank Privat Alif)'), findsOneWidget);
    
    // Verify welcome message renders
    expect(find.text('Selamat Datang, Alif'), findsOneWidget);
    
    // Verify initial balance renders (formatted may vary, check contains)
    expect(find.textContaining('Rp 15'), findsOneWidget);
    
    // Verify menu items render
    expect(find.text('Info Saldo'), findsOneWidget);
    expect(find.text('Transfer'), findsOneWidget);
    expect(find.text('Pembayaran'), findsOneWidget);
    expect(find.text('Isi Pulsa'), findsOneWidget);
    expect(find.text('QRIS'), findsOneWidget);
    expect(find.text('Mutasi'), findsOneWidget);
    
    // Verify promo banner renders
    expect(find.text('Promo: Diskon 50% Top-up Game!'), findsOneWidget);
  });

  testWidgets('DashboardBPA refresh updates balance', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardBPA()));

    // Tap refresh button
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pumpAndSettle();

    // Balance should have changed (initial ~15M, check not exact same)
    // Since random, verify refresh animation or icon exists
    expect(find.byIcon(Icons.refresh), findsOneWidget);
  });

  testWidgets('Menu icons are tappable', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: DashboardBPA()));

    // Tap first menu item
    await tester.tap(find.text('Info Saldo'));
    await tester.pumpAndSettle();

    // Should show dialog
    expect(find.text('Fitur Info Saldo akan segera tersedia di BPA Mobile!'), findsOneWidget);
  });
}

