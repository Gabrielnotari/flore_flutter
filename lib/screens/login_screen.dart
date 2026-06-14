// lib/screens/login_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../core/theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../widgets/shared_widgets.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _showPassword  = false;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _onLogin() async {
    final auth    = context.read<AuthProvider>();
    final success = await auth.login(_emailCtrl.text.trim(), _passwordCtrl.text);

    if (!mounted) return;
    if (success) {
      context.go('/home');
    } else {
      showFloreSnack(context, auth.errorMessage ?? 'Erro ao entrar');
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLoading = context.watch<AuthProvider>().status == AuthStatus.loading;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Logo centralizada no topo — fiel à Image 3
              Center(child: const FloreLogo(size: 90)),
              const SizedBox(height: 36),

              // Título
              const Text('Login',
                  style: TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold,
                      color: AppColors.primary)),
              const SizedBox(height: 4),
              const Text('Por favor, faça o login para continuar',
                  style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              const SizedBox(height: 32),

              // Campo e-mail
              FloreTextField(
                controller: _emailCtrl,
                hint: 'Seu e-mail',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),

              // Campo senha
              FloreTextField(
                controller: _passwordCtrl,
                hint: 'Sua senha',
                prefixIcon: Icons.lock_outline,
                obscure: !_showPassword,
                suffixIcon: _showPassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
                onSuffixTap: () => setState(() => _showPassword = !_showPassword),
              ),
              const SizedBox(height: 32),

              // Botão entrar
              FloreButton(
                label: 'ENTRAR',
                onPressed: _onLogin,
                isLoading: isLoading,
              ),
              const SizedBox(height: 24),

              // Link cadastro — fiel à Image 3
              Center(
                child: GestureDetector(
                  onTap: () => context.push('/signup'),
                  child: RichText(
                    text: const TextSpan(
                      text: 'Não possui uma conta?  ',
                      style: TextStyle(
                          color: AppColors.textSecondary, fontSize: 13),
                      children: [
                        TextSpan(
                          text: 'Cadastre-se',
                          style: TextStyle(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}