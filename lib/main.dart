import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/theme/app_theme.dart';
import 'features/shell/presentation/main_shell.dart';

void main() {
  runApp(const ProviderScope(child: PuntoExactoApp()));
}

class PuntoExactoApp extends StatelessWidget {
  const PuntoExactoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Punto Exacto',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const MainShell(),
    );
  }
}
