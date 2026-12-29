import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:punto_exacto_app/features/ai_chat/presentation/providers/campus_providers.dart';
import 'package:punto_exacto_app/main.dart';

void main() {
  testWidgets('La app arranca y muestra la pantalla de chat', (
    WidgetTester tester,
  ) async {
    // En los tests no existe el almacén seguro real del teléfono:
    // se usa uno simulado y vacío (sin sesión iniciada).
    FlutterSecureStorage.setMockInitialValues({});

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          // Sin llamadas reales al servidor: lista de campus vacía.
          campusListProvider.overrideWith((ref) async => []),
        ],
        child: const PuntoExactoApp(),
      ),
    );

    // Deja resolver las cargas iniciales (campus, estado de sesión).
    await tester.pump();

    // Confirma que el título de la barra superior aparece,
    // como prueba mínima de que la app cargó correctamente.
    expect(find.text('Punto Exacto'), findsOneWidget);
  });
}
