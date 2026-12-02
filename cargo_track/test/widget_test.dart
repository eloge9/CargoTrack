import 'package:cargo_track/screens/main_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> ouvrirAccueil(WidgetTester tester) async {
    // Taille d'un petit téléphone Android (360 x 740)
    tester.view.physicalSize = const Size(360, 740);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MaterialApp(home: MainScreen()));
    await tester.pumpAndSettle();
  }

  testWidgets("L'accueil affiche le colis suivi et la liste", (tester) async {
    await ouvrirAccueil(tester);

    expect(find.text('Suivre un colis'), findsOneWidget);
    expect(find.text('Mes colis (4)'), findsOneWidget);
    // Colis affiché par défaut (premier non livré)
    expect(find.text('CT123456789'), findsWidgets);
    // Badge : 3 notifications non lues
    expect(find.text('3'), findsOneWidget);
  });

  testWidgets('Recherche d\'un numéro inconnu affiche un message', (tester) async {
    await ouvrirAccueil(tester);

    await tester.enterText(find.byType(TextField), 'CT000');
    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    expect(find.textContaining('Aucun colis trouvé'), findsOneWidget);
  });

  testWidgets('Recherche d\'un numéro existant change le colis suivi', (tester) async {
    await ouvrirAccueil(tester);

    await tester.enterText(find.byType(TextField), 'ct444888999');
    await tester.tap(find.byIcon(Icons.search_rounded));
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pumpAndSettle();

    expect(find.textContaining('Livré le'), findsOneWidget);
  });

  testWidgets('La cloche ouvre les notifications et vide le badge', (tester) async {
    await ouvrirAccueil(tester);

    await tester.tap(find.byIcon(Icons.notifications_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Notifications'), findsOneWidget);

    // Fermer la feuille
    await tester.tapAt(const Offset(180, 20));
    await tester.pumpAndSettle();
    expect(find.text('3'), findsNothing);
  });
}
