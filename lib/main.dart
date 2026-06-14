// lib/main.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/navigation/app_router.dart';
import 'core/theme/app_theme.dart';
import 'providers/auth_provider.dart';
import 'providers/peca_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FloreApp());
}

class FloreApp extends StatelessWidget {
  const FloreApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      // ── Registro de todos os Providers ──────────────────────────────────
      // Equivalente ao conjunto de Repositories injetados no Kotlin
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => PecaProvider()),
      ],
      child: MaterialApp.router(
        title: 'Florê',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        routerConfig: appRouter,
      ),
    );
  }
}