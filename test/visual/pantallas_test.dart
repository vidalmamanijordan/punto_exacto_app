// Genera una imagen de cada pantalla con los componentes de
// lib/core/widgets/punto para compararla con docs/mockups.
//
//   flutter test --update-goldens test/visual/pantallas_test.dart
//
// Las imágenes quedan en test/visual/goldens. No necesita backend ni teléfono.
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:punto_exacto_app/core/theme/app_colors.dart';
import 'package:punto_exacto_app/core/theme/app_theme.dart';
import 'package:punto_exacto_app/core/widgets/punto/brand.dart';
import 'package:punto_exacto_app/core/widgets/punto/chat.dart';
import 'package:punto_exacto_app/core/widgets/punto/home.dart';
import 'package:punto_exacto_app/core/widgets/punto/lists.dart';
import 'package:punto_exacto_app/core/widgets/punto/main_nav.dart';
import 'package:punto_exacto_app/core/widgets/punto/punto_icons.dart';
import 'package:punto_exacto_app/core/widgets/punto/punto_text.dart';
import 'package:punto_exacto_app/core/widgets/punto/requests.dart';
import 'package:punto_exacto_app/core/widgets/punto/route.dart';

void _nada() {}

Future<void> _cargarFuentes() async {
  Future<ByteData> leer(String nombre) async {
    final bytes = await File('assets/fonts/$nombre.ttf').readAsBytes();
    return ByteData.sublistView(bytes);
  }

  final figtree = FontLoader('Figtree');
  for (final peso in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    figtree.addFont(leer('Figtree-$peso'));
  }
  await figtree.load();
  await (FontLoader('PuntoIcons')..addFont(leer('PuntoIcons'))).load();
}

Widget _cuenta({bool oscuro = false}) =>
    AccountButton(initial: 'U', onPressed: _nada, onDark: oscuro);

Widget _pagina({
  required Widget header,
  required Widget body,
  int? tab,
  bool input = false,
}) {
  return Scaffold(
    body: Column(
      children: [
        header,
        Expanded(child: body),
        if (input) ChatInput(controller: TextEditingController(), onSend: _nada),
        if (tab != null) MainBottomNav(index: tab, onSelected: (_) {}),
      ],
    ),
  );
}

Widget _lista(List<Widget> children, {double gap = 12, double top = 4}) {
  return ListView(
    padding: EdgeInsets.fromLTRB(16, top, 16, 16),
    children: [
      for (final (i, child) in children.indexed) ...[
        if (i > 0) SizedBox(height: gap),
        child,
      ],
    ],
  );
}

Widget _chat(List<Widget> children) => _pagina(
      header: ChatHeader(
        campus: const CampusLabel(name: 'Juliaca'),
        account: _cuenta(),
      ),
      body: _lista(children, top: 16),
      input: true,
      tab: 0,
    );

const _lugar = PlaceCard(
  name: 'Residencia de Señoritas',
  campus: 'Juliaca',
  block: 'Único',
  floor: '1',
  room: 'Muchos',
  favorite: PlainIconButton(
    icon: PuntoIcons.heart,
    size: 24,
    tooltip: 'Guardar en favoritos',
    onPressed: _nada,
  ),
  onStart: _nada,
);

const _respuesta =
    'Residencia de Señoritas se encuentra en Bloque único, piso 1, sala '
    'Muchos del campus Juliaca.';

final _pantallas = <String, Widget Function()>{
  '01_inicio': () => _pagina(
        header: HomeHero(
          campus: const CampusLabel(name: 'Juliaca', onDark: true),
          account: _cuenta(oscuro: true),
        ),
        body: SingleChildScrollView(child: HomeSuggestions(onSelected: (_) {})),
        input: true,
        tab: 0,
      ),
  '02_lugar': () => _chat(const [
        MessageBubble(text: 'residencia de señoritas', isUser: true),
        MessageBubble(text: _respuesta, isUser: false),
        _lugar,
      ]),
  '03_recorrido': () => Scaffold(
        body: Stack(
          children: [
            const Positioned.fill(child: ColoredBox(color: Color(0xFFE9EFE9))),
            const Positioned(left: 225, top: 247, child: DestinationPin()),
            const Positioned(
              left: 16,
              top: 52,
              child: MapButton(
                icon: PuntoIcons.back,
                tooltip: 'Volver',
                onPressed: _nada,
              ),
            ),
            const Positioned(
              right: 16,
              top: 52,
              child: MapButton(
                icon: PuntoIcons.compass,
                tooltip: 'Orientar al norte',
                onPressed: _nada,
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.fromLTRB(20, 10, 20, 28),
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: const Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SheetHandle(),
                    SizedBox(height: 16),
                    RouteSummary(
                      name: 'Residencia de Señoritas',
                      distanceMeters: 37,
                      minutes: 0,
                      photo: ColoredBox(color: Color(0xFFDFE5EE)),
                    ),
                    SizedBox(height: 18),
                    RouteStep(
                      icon: PuntoIcons.compass,
                      text: 'Camina hacia el este',
                      distance: '21 m',
                      active: true,
                    ),
                    SizedBox(height: 14),
                    RouteStep(
                      icon: PuntoIcons.turnLeft,
                      text: 'Gira a la izquierda y continúa',
                      distance: '16 m',
                    ),
                    SizedBox(height: 14),
                    RouteStep(
                      icon: PuntoIcons.pin,
                      text: 'Llegaste a Residencia de Señoritas',
                      isArrival: true,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
  '04_guia': () => _chat([
        const MessageBubble(text: 'como ingreso a b-learning', isUser: true),
        MessageBubble(
          text: '',
          isUser: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Cómo ingreso a B\u2011Learning',
                style: puntoText(16, 23, weight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              Text(
                '1. Abre la página de B\u2011Learning.\n'
                '2. Escribe tu usuario y tu contraseña.\n'
                '3. Elige tu curso.',
                style: puntoText(16, 23),
              ),
            ],
          ),
        ),
        const MessageBubble(text: '¿Se resolvió tu consulta?', isUser: false),
        ChatOptions(
          options: const ['Sí, gracias', 'Necesito ayuda'],
          onSelected: (_) {},
        ),
      ]),
  '05_solicitud_dni': () => _chat(const [
        MessageBubble(
          text: 'Para continuar, escríbeme tu código. Si ya no lo necesitas, '
              'escribe "cancelar".',
          isUser: false,
        ),
        MessageBubble(text: '202610886', isUser: true),
        MessageBubble(
          text: 'Hola, Diego. Para verificar tu identidad necesito una foto de '
              'tu DNI. Envíala con el botón "Adjuntar foto de DNI".',
          isUser: false,
        ),
        DniRequestCard(onAttach: _nada, onCancel: _nada),
      ]),
  '06_mis_solicitudes': () => _pagina(
        header: const ScreenHeader(title: 'Mis solicitudes'),
        body: _lista([
          for (final (estado, etiqueta, fecha, asunto, codigo) in const [
            ('closed', 'Cerrada', '29 dic, 12:26', 'Olvidé mi contraseña de B-Learning', 'INC-2026-000028'),
            ('resolved', 'Resuelta', '29 dic, 12:00', 'Cómo ingreso a B-Learning', 'INC-2026-000026'),
            ('open', 'Recibida', '29 dic, 11:52', 'Olvidé mi contraseña de B-Learning', 'INC-2026-000025'),
            ('in_progress', 'En atención', '23 dic, 16:05', 'Olvidé mi contraseña de B-Learning', 'INC-2026-000022'),
          ])
            RequestCard(
              status: estado,
              statusLabel: etiqueta,
              date: fecha,
              subject: asunto,
              code: codigo,
              onTap: _nada,
            ),
        ]),
        tab: 3,
      ),
  '07_detalle_solicitud': () => _pagina(
        header: const ScreenHeader(
          title: 'INC-2026-000028',
          onBack: _nada,
          action: PlainIconButton(
            icon: PuntoIcons.copy,
            tooltip: 'Copiar código',
            onPressed: _nada,
          ),
        ),
        body: _lista([
          const RequestSummary(
            status: 'closed',
            statusLabel: 'Cerrada',
            subject: 'Olvidé mi contraseña de B-Learning',
            rows: [
              ('Área', 'Mesa de Ayuda'),
              ('Registrada', '29/12/2026 12:26'),
              ('Cerrada', '29/12/2026 12:27'),
              ('Tu mensaje', 'olvide mi contraseña de blearnnig'),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Seguimiento', style: puntoText(18, 24, weight: FontWeight.w700)),
              const SizedBox(height: 16),
              const TimelineEvent(
                icon: PuntoIcons.user,
                title: 'Solicitud registrada',
                date: '29/12/2026 12:26',
                isLast: false,
              ),
              const TimelineEvent(
                icon: PuntoIcons.support,
                title: 'Solicitud cerrada',
                date: '29/12/2026 12:27',
                body: 'Se restableció tu contraseña, revisa tu correo.',
                isLast: true,
              ),
            ],
          ),
        ], gap: 28),
      ),
  '08_historial': () => _pagina(
        header: const ScreenHeader(
          title: 'Historial',
          action: PlainIconButton(
            icon: PuntoIcons.trash,
            tooltip: 'Borrar historial',
            onPressed: _nada,
          ),
        ),
        body: _lista(const [
          HistoryGroup(title: 'Hoy', rows: [
            HistoryRow(
              query: 'residencia de señoritas',
              placeName: 'Residencia de Señoritas',
              onTap: _nada,
            ),
          ]),
          HistoryGroup(title: 'Ayer', rows: [
            HistoryRow(query: 'no puedo entrar a blearnnig', onTap: _nada),
            HistoryRow(query: 'b-learning', onTap: _nada),
            HistoryRow(query: 'como ingreso a blearnnig', onTap: _nada),
            HistoryRow(
              query: 'donde queda la biblioteca',
              placeName: 'Biblioteca',
              onTap: _nada,
            ),
          ]),
        ], gap: 20),
        tab: 2,
      ),
  '09_favoritos': () => _pagina(
        header: const ScreenHeader(title: 'Favoritos'),
        body: _lista(const [
          FavoriteCard(
            name: 'Residencia de Señoritas',
            detail: 'Bloque único, piso 1',
            onRemove: _nada,
            onStart: _nada,
          ),
          FavoriteCard(
            name: 'Biblioteca',
            detail: 'Campus Juliaca',
            onRemove: _nada,
            onStart: _nada,
          ),
        ]),
        tab: 1,
      ),
  '10_favoritos_vacio': () => _pagina(
        header: const ScreenHeader(title: 'Favoritos'),
        body: const EmptyState(
          title: 'Guarda tus lugares frecuentes',
          message: 'Toca el corazón de un lugar y lo tendrás aquí para iniciar '
              'el recorrido.',
          actionLabel: 'Buscar un lugar',
          actionIcon: PuntoIcons.search,
          onAction: _nada,
        ),
        tab: 1,
      ),
  '11_cuenta': () => Scaffold(
        backgroundColor: const Color(0xFF7D8797),
        body: Align(
          alignment: Alignment.bottomCenter,
          child: Material(
            color: AppColors.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            child: const AccountSheet(
              name: 'UPeU Virtualj',
              email: 'upeuvirtualj@upeu.edu.pe',
              onRequests: _nada,
              onSignOut: _nada,
            ),
          ),
        ),
      ),
};

Future<void> _mostrar(WidgetTester tester, Widget pantalla, Size size) async {
  tester.view.devicePixelRatio = 2;
  tester.view.physicalSize = size * 2;
  tester.view.padding = const FakeViewPadding(top: 88, bottom: 40);
  tester.view.viewPadding = const FakeViewPadding(top: 88, bottom: 40);
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: pantalla,
    ),
  );
  await tester.pump();
}

void main() {
  setUpAll(_cargarFuentes);

  for (final MapEntry(key: nombre, value: crear) in _pantallas.entries) {
    testWidgets('$nombre se dibuja igual que su imagen', (tester) async {
      await _mostrar(tester, crear(), const Size(390, 844));
      expect(tester.takeException(), isNull);
      await expectLater(
        find.byType(MaterialApp),
        matchesGoldenFile('goldens/$nombre.png'),
      );
    });

    testWidgets('$nombre no se desborda a 360 de ancho', (tester) async {
      await _mostrar(tester, crear(), const Size(360, 800));
      expect(tester.takeException(), isNull);
    });
  }
}
