import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aerocheck/main.dart';

void main() {
  testWidgets('Teste de inicialização do Menu AeroCheck', (WidgetTester tester) async {
    // 1. Manda o Flutter desenhar a nossa tela Inicio no ambiente de teste
    await tester.pumpWidget(MaterialApp(home: Inicio()));

    // 2. Verifica se os textos do nosso menu inferior apareceram na tela
    expect(find.text('Frota'), findsOneWidget);
    expect(find.text('Mapa 3D'), findsOneWidget);
    expect(find.text('Checklist'), findsOneWidget);

    // 3. Testa se o texto antigo do contador NÃO está na tela
    expect(find.text('0'), findsNothing);
  });
}
