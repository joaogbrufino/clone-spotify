import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:clone_spotify/main.dart';

void main() {
  testWidgets('App inicializa e exibe a BottomNavigationBar', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const CloneSpotifyApp());

    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.text('Início'), findsOneWidget);
    expect(find.text('Buscar'), findsOneWidget);
    expect(find.text('Sua Biblioteca'), findsOneWidget);
    expect(find.text('Criar'), findsOneWidget);
  });
}
