// lib/screens/initial_screen.dart
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/app_theme.dart';
import '../widgets/shared_widgets.dart';

class InitialScreen extends StatelessWidget {
  const InitialScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Logo
              const FloreLogo(size: 110),

              const Spacer(flex: 2),

              // Tagline — fiel ao texto da Image 2
              const Text(
                'BEM VINDO A FLORÊ',
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Comece\nAnunciar',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary,
                  height: 1.1,
                ),
              ),

              const Spacer(flex: 3),

              // Botões lado a lado — igual Image 2
              Row(
                children: [
                  Expanded(
                    child: FloreButton(
                      label: 'Entrar',
                      onPressed: () => context.push('/login'),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: FloreButton(
                      label: 'Registrar-se',
                      onPressed: () => context.push('/signup'),
                      color: AppColors.accent,
                    ),
                  ),
                ],
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}