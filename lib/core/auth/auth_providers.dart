import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'token_storage.dart';

/// Una sola instancia de TokenStorage para toda la app.
final tokenStorageProvider = Provider<TokenStorage>((ref) {
  return TokenStorage();
});
