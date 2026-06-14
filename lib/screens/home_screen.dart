// lib/screens/home_screen.dart
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../core/models/models.dart';
import '../core/theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../providers/peca_provider.dart';
import '../widgets/shared_widgets.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _navIndex = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<PecaProvider>().carregarPecas();
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthProvider>().currentUser;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Header com saudação — fiel à Image 1 ────────────────────
            _HomeHeader(user: user),

            // ── Busca ────────────────────────────────────────────────────
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Procure por peças',
                  prefixIcon: const Icon(Icons.search, color: AppColors.textHint),
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: AppColors.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                    borderSide: const BorderSide(color: AppColors.primary, width: 1.2),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),

            // ── Conteúdo scrollável ──────────────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Banner Florê
                    _FloreBanner(),
                    const SizedBox(height: 20),

                    // Categorias
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text('Categorias',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600,
                              color: AppColors.primary)),
                    ),
                    const SizedBox(height: 12),
                    _CategoriasList(),
                    const SizedBox(height: 20),

                    // Peças recém adicionadas
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20),
                      child: Text('Peças recém adicionadas',
                          style: TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary)),
                    ),
                    const SizedBox(height: 12),
                    _PecasRecentes(),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      // ── Bottom nav — fiel à Image 1 ─────────────────────────────────
      bottomNavigationBar: NavigationBar(
        selectedIndex: _navIndex,
        onDestinationSelected: (i) {
          if (i == 1) {
            context.push('/cadastrar-peca');
          } else {
            setState(() => _navIndex = i);
          }
        },
        backgroundColor: Colors.white,
        indicatorColor: AppColors.primaryLight,
        destinations: const [
          NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded, color: AppColors.primary),
              label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.add_circle_outline),
              selectedIcon: Icon(Icons.add_circle_rounded, color: AppColors.primary),
              label: 'Publicar'),
          NavigationDestination(
              icon: Icon(Icons.favorite_outline),
              selectedIcon: Icon(Icons.favorite_rounded, color: AppColors.primary),
              label: 'Favoritas'),
          NavigationDestination(
              icon: Icon(Icons.person_outline),
              selectedIcon: Icon(Icons.person_rounded, color: AppColors.primary),
              label: 'Profile'),
        ],
      ),
    );
  }
}

// ─── Header ────────────────────────────────────────────────────────────────────
class _HomeHeader extends StatelessWidget {
  final FloreUser? user;
  const _HomeHeader({this.user});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Olá, ${user?.nome ?? 'Visitante'}!',
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold,
                        color: AppColors.primary)),
                Text(user?.email ?? '',
                    style: const TextStyle(
                        fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.primaryLight,
            child: user?.fotoPath != null
                ? ClipOval(child: Image.file(
                File(user!.fotoPath!), fit: BoxFit.cover, width: 44, height: 44))
                : const Icon(Icons.person_rounded, color: AppColors.primary),
          ),
        ],
      ),
    );
  }
}

// ─── Banner ────────────────────────────────────────────────────────────────────
class _FloreBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        width: double.infinity,
        height: 130,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [AppColors.primaryLight, AppColors.primary.withOpacity(.5)],
            begin: Alignment.topLeft, end: Alignment.bottomRight,
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              left: 16, top: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Florê', style: TextStyle(
                      fontSize: 28, fontWeight: FontWeight.bold,
                      color: AppColors.primary)),
                  Text('moda circular ♻️', style: TextStyle(
                      fontSize: 13, color: AppColors.primaryDark)),
                ],
              ),
            ),
            const Positioned(
              right: 16, top: 16,
              child: Text('🌸', style: TextStyle(fontSize: 60)),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Lista de categorias ────────────────────────────────────────────────────────
class _CategoriasList extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 90,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: Categoria.values.take(6).map((cat) {
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CategoryChip(
              emoji: cat.emoji, label: cat.label,
              selected: false, onTap: () {},
            ),
          );
        }).toList(),
      ),
    );
  }
}

// ─── Peças recentes ─────────────────────────────────────────────────────────────
class _PecasRecentes extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final prov = context.watch<PecaProvider>();

    if (prov.status == PecaStatus.loading) {
      return const Center(child: CircularProgressIndicator(color: AppColors.primary));
    }

    if (prov.pecas.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Text('Nenhuma peça ainda.\nSeja o primeiro a publicar! 🌸',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textSecondary)),
        ),
      );
    }

    return SizedBox(
      height: 220,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: prov.pecas.length,
        itemBuilder: (_, i) => _PecaCard(peca: prov.pecas[i]),
      ),
    );
  }
}

class _PecaCard extends StatelessWidget {
  final Peca peca;
  const _PecaCard({required this.peca});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.only(right: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 8, offset: const Offset(0, 2))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Imagem
          Container(
            height: 130, width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.categoryBg,
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              image: peca.imagemPath != null
                  ? DecorationImage(
                  image: FileImage(File(peca.imagemPath!)), fit: BoxFit.cover)
                  : null,
            ),
            child: peca.imagemPath == null
                ? Center(child: Text(peca.categoria.emoji,
                style: const TextStyle(fontSize: 42)))
                : null,
          ),
          Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(peca.nome, maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('R\$ ${peca.preco.toStringAsFixed(2)}',
                        style: const TextStyle(
                            fontSize: 14, fontWeight: FontWeight.bold,
                            color: AppColors.primary)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                          color: AppColors.categoryBg,
                          borderRadius: BorderRadius.circular(6)),
                      child: Text(peca.tamanho,
                          style: const TextStyle(
                              fontSize: 10, fontWeight: FontWeight.w600,
                              color: AppColors.primary)),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

