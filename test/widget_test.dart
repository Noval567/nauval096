import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kuis1/main.dart'; // pastikan nama package sesuai pubspec.yaml

void main() {
  testWidgets('App builds and shows Dashboard page', (WidgetTester tester) async {
    // Bangun aplikasi
    await tester.pumpWidget(const ModernApp());
    await tester.pumpAndSettle();

    // Mengecek apakah halaman Dashboard ditampilkan
    expect(find.text('Dashboard'), findsOneWidget);
  });

  testWidgets('NavigationBar works correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const ModernApp());
    await tester.pumpAndSettle();

    // ----------------------------
    // 1. AWAL = Dashboard
    // ----------------------------
    expect(find.text('Dashboard'), findsOneWidget);

    // ----------------------------
    // 2. Tekan icon Products
    // ----------------------------
    // Products adalah menu indeks ke-1
    await tester.tap(find.byIcon(Icons.list_alt_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Products'), findsOneWidget);

    // ----------------------------
    // 3. Tekan icon Contacts
    // ----------------------------
    await tester.tap(find.byIcon(Icons.contacts_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Contacts'), findsOneWidget);

    // ----------------------------
    // 4. Tekan icon Profile
    // ----------------------------
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();

    expect(find.text('Profile'), findsOneWidget);

    // ----------------------------
    // 5. Tekan icon Evaluation
    // ----------------------------
    await tester.tap(find.byIcon(Icons.note_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Evaluation'), findsOneWidget);
  });

  testWidgets('Products page shows GridView items', (WidgetTester tester) async {
    await tester.pumpWidget(const ModernApp());
    await tester.pumpAndSettle();

    // Masuk ke halaman Products
    await tester.tap(find.byIcon(Icons.list_alt_outlined));
    await tester.pumpAndSettle();

    // Cek bahwa produk tampil setidaknya 1 item
    expect(find.text('Produk 1'), findsOneWidget);
  });

  testWidgets('Contacts page shows contact list', (WidgetTester tester) async {
    await tester.pumpWidget(const ModernApp());
    await tester.pumpAndSettle();

    // Masuk ke halaman Contacts
    await tester.tap(find.byIcon(Icons.contacts_outlined));
    await tester.pumpAndSettle();

    // Kontak minimal muncul 1
    expect(find.text('Kontak 1'), findsOneWidget);
  });
}

