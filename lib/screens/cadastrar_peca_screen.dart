// lib/screens/cadastrar_peca_screen.dart
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import '../core/models/models.dart';
import '../core/theme/app_theme.dart';
import '../providers/auth_provider.dart';
import '../providers/peca_provider.dart';
import '../widgets/shared_widgets.dart';

class CadastrarPecaScreen extends StatelessWidget {
  const CadastrarPecaScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Nova Peça'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
          onPressed: () {
            context.read<PecaProvider>().resetForm();
            context.pop();
          },
        ),
      ),
      body: const _CadastrarPecaBody(),
    );
  }
}

class _CadastrarPecaBody extends StatelessWidget {
  const _CadastrarPecaBody();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          _FotoSection(),
          SizedBox(height: 24),
          _InfoSection(),
          SizedBox(height: 24),
          _CategoriaSection(),
          SizedBox(height: 24),
          _EstadoSection(),
          SizedBox(height: 24),
          _TamanhoSection(),
          SizedBox(height: 32),
          _BotaoPublicar(),
          SizedBox(height: 24),
        ],
      ),
    );
  }
}

// ─── Seção de foto ─────────────────────────────────────────────────────────────
class _FotoSection extends StatelessWidget {
  const _FotoSection();

  Future<void> _pickImage(BuildContext context) async {
    final picker = ImagePicker();
    final source = await _showSourceDialog(context);
    if (source == null) return;

    final picked = await picker.pickImage(source: source, imageQuality: 85);
    if (picked != null && context.mounted) {
      context.read<PecaProvider>().setImagemPath(picked.path);
    }
  }

  Future<ImageSource?> _showSourceDialog(BuildContext context) {
    return showModalBottomSheet<ImageSource>(
      context: context,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (_) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              width: 40, height: 4,
              decoration: BoxDecoration(
                  color: AppColors.border, borderRadius: BorderRadius.circular(2)),
            ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text('Adicionar foto',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
            ),
            ListTile(
              leading: const Icon(Icons.photo_library_outlined, color: AppColors.primary),
              title: const Text('Galeria'),
              onTap: () => Navigator.pop(context, ImageSource.gallery),
            ),
            ListTile(
              leading: const Icon(Icons.camera_alt_outlined, color: AppColors.primary),
              title: const Text('Câmera'),
              onTap: () => Navigator.pop(context, ImageSource.camera),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imagemPath = context.watch<PecaProvider>().imagemPath;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(title: 'Foto da peça', required: true),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () => _pickImage(context),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              color: imagemPath != null ? Colors.transparent : AppColors.categoryBg,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: imagemPath != null ? AppColors.primary : AppColors.border,
                width: 1.5,
                style: imagemPath != null ? BorderStyle.solid : BorderStyle.solid,
              ),
              image: imagemPath != null
                  ? DecorationImage(
                  image: FileImage(File(imagemPath)), fit: BoxFit.cover)
                  : null,
            ),
            child: imagemPath == null
                ? Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(.1),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add_photo_alternate_outlined,
                      size: 32, color: AppColors.primary),
                ),
                const SizedBox(height: 10),
                const Text('Toque para adicionar uma foto',
                    style: TextStyle(
                        fontSize: 13, color: AppColors.textSecondary)),
              ],
            )
                : Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(8),
                child: GestureDetector(
                  onTap: () => context.read<PecaProvider>().setImagemPath(null),
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                        color: Colors.black54, shape: BoxShape.circle),
                    child: const Icon(Icons.close,
                        size: 16, color: Colors.white),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

// ─── Informações básicas ──────────────────────────────────────────────────────
class _InfoSection extends StatelessWidget {
  const _InfoSection();

  @override
  Widget build(BuildContext context) {
    final prov = context.read<PecaProvider>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(title: 'Informações da peça'),
        const SizedBox(height: 12),

        // Nome
        _FormLabel('Nome da peça *'),
        const SizedBox(height: 6),
        FloreTextField(
          hint: 'Ex: Vestido Floral Midi',
          prefixIcon: Icons.checkroom_outlined,
          onChanged: prov.setNome,
        ),
        const SizedBox(height: 14),

        // Descrição
        _FormLabel('Descrição'),
        const SizedBox(height: 6),
        TextField(
          onChanged: prov.setDescricao,
          maxLines: 3,
          maxLength: 200,
          style: const TextStyle(fontSize: 14),
          decoration: InputDecoration(
            hintText: 'Descreva o estado, caimento, material...',
            hintStyle: const TextStyle(color: AppColors.textHint, fontSize: 13),
            filled: true,
            fillColor: Colors.white,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
            ),
          ),
        ),
        const SizedBox(height: 14),

        // Preço
        _FormLabel('Preço: '),
        const SizedBox(height: 6),
        FloreTextField(
          hint: 'Ex: 89,90',
          prefixIcon: Icons.attach_money_rounded,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: prov.setPreco,
        ),
      ],
    );
  }
}

// ─── Seleção de categoria ─────────────────────────────────────────────────────
class _CategoriaSection extends StatelessWidget {
  const _CategoriaSection();

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<PecaProvider>().categoria;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(title: 'Categoria *'),
        const SizedBox(height: 12),
        SizedBox(
          height: 90,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: Categoria.values.map((cat) {
              return Padding(
                padding: const EdgeInsets.only(right: 12),
                child: CategoryChip(
                  emoji: cat.emoji,
                  label: cat.label,
                  selected: selected == cat,
                  onTap: () => context.read<PecaProvider>().setCategoria(cat),
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}

// ─── Estado de conservação ────────────────────────────────────────────────────
class _EstadoSection extends StatelessWidget {
  const _EstadoSection();

  static const _cores = {
    EstadoPeca.novo:    Color(0xFF4CAF50),
    EstadoPeca.otimo:   Color(0xFF2196F3),
    EstadoPeca.bom:     Color(0xFFFF9800),
    EstadoPeca.regular: Color(0xFF9E9E9E),
  };

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<PecaProvider>().estado;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(title: 'Estado de conservação *'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10, runSpacing: 10,
          children: EstadoPeca.values.map((estado) {
            final isSelected = selected == estado;
            final cor = _cores[estado]!;

            return GestureDetector(
              onTap: () => context.read<PecaProvider>().setEstado(estado),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                decoration: BoxDecoration(
                  color: isSelected ? cor.withOpacity(.15) : Colors.white,
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: isSelected ? cor : AppColors.border,
                    width: 1.5,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (isSelected) ...[
                      Icon(Icons.check_circle_rounded, size: 16, color: cor),
                      const SizedBox(width: 6),
                    ],
                    Text(estado.label,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                          color: isSelected ? cor : AppColors.textSecondary,
                        )),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// ─── Tamanho ──────────────────────────────────────────────────────────────────
class _TamanhoSection extends StatelessWidget {
  const _TamanhoSection();

  static const tamanhos = ['PP', 'P', 'M', 'G', 'GG', '36', '38', '40', '42', 'U'];

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<PecaProvider>().tamanho;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _SectionTitle(title: 'Tamanho *'),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8, runSpacing: 8,
          children: tamanhos.map((tam) {
            final isSelected = selected == tam;
            return GestureDetector(
              onTap: () => context.read<PecaProvider>().setTamanho(tam),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 150),
                width: 52, height: 42,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: isSelected ? AppColors.primary : Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected ? AppColors.primary : AppColors.border,
                    width: 1.5,
                  ),
                ),
                child: Text(tam,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? Colors.white : AppColors.textSecondary,
                    )),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}

// ─── Botão publicar ───────────────────────────────────────────────────────────
class _BotaoPublicar extends StatelessWidget {
  const _BotaoPublicar();

  Future<void> _publicar(BuildContext context) async {
    final prov    = context.read<PecaProvider>();
    final user    = context.read<AuthProvider>().currentUser;
    final success = await prov.cadastrarPeca(user?.id ?? 'anonimo');

    if (!context.mounted) return;
    if (success) {
      showFloreSnack(context, '✅ Peça publicada com sucesso!', isError: false);
      await Future.delayed(const Duration(milliseconds: 800));
      if (context.mounted) context.pop();
    } else {
      showFloreSnack(context, prov.errorMsg ?? 'Erro ao publicar');
    }
  }

  @override
  Widget build(BuildContext context) {
    final prov      = context.watch<PecaProvider>();
    final isLoading = prov.status == PecaStatus.loading;
    final isValid   = prov.formValido;

    return Column(
      children: [
        // Preview de validade do formulário
        if (!isValid)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: const [
                Icon(Icons.info_outline, size: 14, color: AppColors.textSecondary),
                SizedBox(width: 6),
                Text('Preencha todos os campos obrigatórios (*)',
                    style: TextStyle(fontSize: 12, color: AppColors.textSecondary)),
              ],
            ),
          ),
        FloreButton(
          label: 'Publicar anúncio',
          onPressed: isValid ? () => _publicar(context) : null,
          isLoading: isLoading,
          color: isValid ? AppColors.primary : AppColors.border,
        ),
      ],
    );
  }
}

// ─── Helpers visuais ──────────────────────────────────────────────────────────
class _SectionTitle extends StatelessWidget {
  final String title;
  final bool required;
  const _SectionTitle({required this.title, this.required = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(title,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w600, color: AppColors.textPrimary)),
        if (required)
          const Text(' *', style: TextStyle(color: AppColors.primary, fontSize: 15)),
      ],
    );
  }
}

class _FormLabel extends StatelessWidget {
  final String text;
  const _FormLabel(this.text);

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(fontSize: 13, color: AppColors.textSecondary));
  }
}