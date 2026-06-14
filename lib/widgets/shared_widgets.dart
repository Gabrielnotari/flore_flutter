// lib/widgets/flore_button.dart
import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';

/// Botão primário (rosa) — equivalente ao ElevatedButton do Compose
class FloreButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Color? color;
  final Color? textColor;

  const FloreButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.color,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color ?? AppColors.primary,
          foregroundColor: textColor ?? Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
          elevation: 0,
        ),
        child: isLoading
            ? const SizedBox(
            width: 22, height: 22,
            child: CircularProgressIndicator(
                strokeWidth: 2.5, color: Colors.white))
            : Text(label,
            style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: .5)),
      ),
    );
  }
}

// ─── Campo de texto com ícone ─────────────────────────────────────────────────
class FloreTextField extends StatelessWidget {
  final String hint;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixTap;
  final bool obscure;
  final TextInputType keyboardType;
  final void Function(String)? onChanged;
  final String? errorText;
  final TextEditingController? controller;

  const FloreTextField({
    super.key,
    required this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixTap,
    this.obscure = false,
    this.keyboardType = TextInputType.text,
    this.onChanged,
    this.errorText,
    this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      keyboardType: keyboardType,
      onChanged: onChanged,
      style: const TextStyle(fontSize: 14, color: AppColors.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        errorText: errorText,
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, size: 18, color: AppColors.primary)
            : null,
        suffixIcon: suffixIcon != null
            ? GestureDetector(
            onTap: onSuffixTap,
            child: Icon(suffixIcon, size: 18, color: AppColors.textHint))
            : null,
      ),
    );
  }
}

// ─── Logo da Florê (flor + texto) ─────────────────────────────────────────────
class FloreLogo extends StatelessWidget {
  final double size;
  const FloreLogo({super.key, this.size = 80});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            color: AppColors.primaryLight.withOpacity(.3),
            shape: BoxShape.circle,
          ),
          child: Center(
            child: Text('🌸', style: TextStyle(fontSize: size * .55)),
          ),
        ),
        const SizedBox(height: 8),
        Text('Florê',
            style: TextStyle(
              fontSize: size * .3,
              fontWeight: FontWeight.w700,
              color: AppColors.primary,
              fontFamily: 'Poppins',
            )),
      ],
    );
  }
}

// ─── Chip de categoria ────────────────────────────────────────────────────────
class CategoryChip extends StatelessWidget {
  final String emoji;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const CategoryChip({
    super.key,
    required this.emoji,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 60, height: 60,
            decoration: BoxDecoration(
              color: selected ? AppColors.primary : AppColors.categoryBg,
              shape: BoxShape.circle,
              border: Border.all(
                color: selected ? AppColors.primary : AppColors.border,
                width: 1.5,
              ),
            ),
            child: Center(child: Text(emoji, style: const TextStyle(fontSize: 28))),
          ),
          const SizedBox(height: 4),
          Text(label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                color: selected ? AppColors.primary : AppColors.textSecondary,
              )),
        ],
      ),
    );
  }
}

// ─── Snackbar de erro/sucesso ─────────────────────────────────────────────────
void showFloreSnack(BuildContext context, String msg, {bool isError = true}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(msg),
      backgroundColor: isError ? AppColors.error : AppColors.green,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  );
}