import 'package:flutter_test/flutter_test.dart';
import 'package:punto_exacto_app/features/support/data/models/my_request.dart';

void main() {
  test('parsea el detalle con la respuesta del personal', () {
    final detail = MyRequestDetail.fromJson({
      'code': 'INC-2026-000017',
      'subject': 'Olvidé mi contraseña de B-Learning',
      'status': 'in_progress',
      'status_label': 'En atención',
      'resolved_by': null,
      'type': 'Olvidé mi contraseña de B-Learning',
      'area': 'Mesa de Ayuda',
      'created_at': '2026-12-23T16:13:17+00:00',
      'updated_at': '2026-12-23T20:49:19+00:00',
      'message': 'Olvidé mi contraseña de B-Learning',
      'resolved_at': null,
      'closed_at': null,
      'events': [
        {
          'type': 'created',
          'label': 'Solicitud registrada',
          'body': null,
          'actor': 'you',
          'created_at': '2026-12-23T16:13:17+00:00',
        },
        {
          'type': 'staff_reply',
          'label': 'Respuesta del personal',
          'body': 'Respuesta de prueba',
          'actor': 'staff',
          'created_at': '2026-12-23T20:49:19+00:00',
        },
      ],
    });

    expect(detail.code, 'INC-2026-000017');
    expect(detail.statusLabel, 'En atención');
    expect(detail.closedAt, isNull);
    expect(detail.createdAt.isUtc, isTrue);
    expect(detail.events.length, 2);
    expect(detail.events[1].actor, 'staff');
    expect(detail.events[1].body, 'Respuesta de prueba');
  });

  test('parsea un resumen de la lista', () {
    final item = MyRequest.fromJson({
      'code': 'INC-2026-000015',
      'subject': 'Olvidé mi contraseña de B-Learning',
      'status': 'closed',
      'status_label': 'Cerrada',
      'resolved_by': 'staff',
      'type': 'Olvidé mi contraseña de B-Learning',
      'area': 'Mesa de Ayuda',
      'created_at': '2026-12-17T18:07:22+00:00',
      'updated_at': '2026-12-17T20:14:19+00:00',
    });

    expect(item.status, 'closed');
    expect(item.resolvedBy, 'staff');
    expect(item.area, 'Mesa de Ayuda');
  });
}
