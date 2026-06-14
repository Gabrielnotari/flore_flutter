// lib/screens/signup_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';
import '../core/theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../widgets/shared_widgets.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _nomeCtrl     = TextEditingController();
  final _emailCtrl    = TextEditingController();
  final _passwordCtrl = TextEditingController();
  String? _fotoPath;

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 80);
    if (picked != null) setState(() => _fotoPath = picked.path);
  }

  Future<void> _onRegister() async {
    if (_nomeCtrl.text.isEmpty || _emailCtrl.text.isEmpty || _passwordCtrl.text.isEmpty) {
      showFloreSnack(context, 'Preencha todos os campos');
      return;
    }
    final auth    = context.read<AuthProvider>();
    final success = await auth.register(
      nome:     _nomeCtrl.text.trim(),
      email:    _emailCtrl.text.trim(),
      password: _passwordCtrl.text,
      fotoPath: _fotoPath,
    );
    if (!mounted) return;
    if (success) context.go('/home');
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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Título — fiel à Image 4
              const Text('Registrar-se',
                  style: TextStyle(
                      fontSize: 26, fontWeight: FontWeight.bold,
                      color: AppColors.primary)),
              const SizedBox(height: 4),
              const Text('Crie uma nova conta',
                  style: TextStyle(fontSize: 13, color: AppColors.textSecondary)),
              const SizedBox(height: 32),

              // Avatar picker — fiel à Image 4
              GestureDetector(
                onTap: _pickImage,
                child: Stack(
                  children: [
                    Container(
                      width: 100, height: 100,
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        borderRadius: BorderRadius.circular(16),
                        image: _fotoPath != null
                            ? DecorationImage(
                            image: FileImage(File(_fotoPath!)),
                            fit: BoxFit.cover)
                            : null,
                      ),
                      child: _fotoPath == null
                          ? const Icon(Icons.image_outlined,
                          size: 40, color: AppColors.textHint)
                          : null,
                    ),
                    Positioned(
                      bottom: 4, right: 4,
                      child: Container(
                        padding: const EdgeInsets.all(4),
                        decoration: const BoxDecoration(
                            color: AppColors.primary, shape: BoxShape.circle),
                        child: const Icon(Icons.camera_alt_outlined,
                            size: 14, color: Colors.white),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 28),

              // Nome
              FloreTextField(
                controller: _nomeCtrl,
                hint: 'Digite o seu nome',
                prefixIcon: Icons.person_outline,
              ),
              const SizedBox(height: 14),

              // Email
              FloreTextField(
                controller: _emailCtrl,
                hint: 'Digite seu e mail',
                prefixIcon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 14),

              // Senha
              FloreTextField(
                controller: _passwordCtrl,
                hint: 'Digite sua senha',
                prefixIcon: Icons.lock_outline,
                obscure: true,
              ),
              const SizedBox(height: 32),

              // Botão
              FloreButton(
                label: 'Crie uma nova conta',
                onPressed: _onRegister,
                isLoading: isLoading,
              ),
            ],
          ),
        ),
      ),
    );
  }
}