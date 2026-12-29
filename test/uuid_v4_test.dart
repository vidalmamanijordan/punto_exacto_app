import 'package:flutter_test/flutter_test.dart';
import 'package:punto_exacto_app/core/utils/uuid_v4.dart';

void main() {
  test('genera UUID v4 válidos y distintos', () {
    final pattern = RegExp(
      r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
    );

    final ids = List.generate(200, (_) => generateUuidV4());

    expect(ids.every(pattern.hasMatch), isTrue);
    expect(ids.toSet().length, 200);
  });
}
