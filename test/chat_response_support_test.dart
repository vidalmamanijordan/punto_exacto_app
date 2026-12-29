import 'package:flutter_test/flutter_test.dart';
import 'package:punto_exacto_app/features/ai_chat/data/models/chat_response.dart';

void main() {
  test('parsea la respuesta del flujo de soporte', () {
    final json = {
      'success': true,
      'message': 'Para verificar tu identidad necesito una foto de tu DNI.',
      'session_id': '01a285dd-e4dd-7035-a60c-155c4611e17b',
      'data': {
        'place': null,
        'faqs': [],
        'knowledge_base': [],
        'intent': 'support',
        'support': {
          'step': 'awaiting_photo',
          'incident_type': {
            'id': 4,
            'name': 'Olvidé mi contraseña de B-Learning',
            'handling_mode': 'staff_only',
          },
          'requires_photo': true,
          'options': ['Cancelar'],
        },
      },
    };

    final response = ChatResponse.fromJson(json);

    expect(response.sessionId, '01a285dd-e4dd-7035-a60c-155c4611e17b');
    expect(response.data.intent, 'support');
    expect(response.data.support?.step, 'awaiting_photo');
    expect(response.data.support?.requiresPhoto, true);
    expect(response.data.support?.options, ['Cancelar']);
    expect(response.data.support?.incidentType?.id, 4);
    expect(response.data.support?.incidentType?.handlingMode, 'staff_only');
  });

  test('parsea una incidencia registrada', () {
    final json = {
      'success': true,
      'message': 'Tu solicitud fue registrada.',
      'session_id': '01a285dd-e4dd-7035-a60c-155c4611e17b',
      'data': {
        'place': null,
        'faqs': [],
        'knowledge_base': [],
        'intent': 'support',
        'support': {
          'step': 'registered',
          'incident': {'code': 'INC-2026-000016', 'status': 'open'},
        },
      },
    };

    final support = ChatResponse.fromJson(json).data.support!;

    expect(support.step, 'registered');
    expect(support.incident?.code, 'INC-2026-000016');
    expect(support.options, isEmpty);
    expect(support.requiresPhoto, false);
  });

  test(
    'la respuesta del chat de lugares sigue igual (sin session_id ni support)',
    () {
      final json = {
        'success': false,
        'message':
            'No encontré información oficial relacionada con tu consulta.',
        'data': {
          'place': null,
          'faqs': [],
          'knowledge_base': [],
          'intent': 'general',
        },
      };

      final response = ChatResponse.fromJson(json);

      expect(response.sessionId, isNull);
      expect(response.data.support, isNull);
      expect(response.data.intent, 'general');
    },
  );
}
