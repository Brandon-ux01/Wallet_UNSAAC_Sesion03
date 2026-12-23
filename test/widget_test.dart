import 'package:flutter_test/flutter_test.dart';
import 'package:wallet_unsaac_sesion03/app.dart';
import 'package:wallet_unsaac_sesion03/data/auth_repository.dart';

void main() {
  testWidgets(
    'WalletApp muestra la pantalla de acceso',
    (tester) async {
      await tester.pumpWidget(
        WalletApp(
          repository: InMemoryAuthRepository(),
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Wallet UNSAAC'),
        findsOneWidget,
      );

      expect(
        find.text('Iniciar sesión'),
        findsOneWidget,
      );
    },
  );
}
