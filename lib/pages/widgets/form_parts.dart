import 'package:flutter/material.dart';
import 'package:rattrapage/res/app_colors.dart';

/// Label vert au dessus d'un champ (ex : "VOTRE TEXTE :").
class FieldLabel extends StatelessWidget {
  const FieldLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: const TextStyle(
        color: AppColors.primary,
        fontSize: 15.0,
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

/// Zone rectangulaire avec une bordure verte, utilisée pour afficher
/// un résultat ou un contenu (caractère du jeu, code morse, etc.).
class OutlinedBox extends StatelessWidget {
  const OutlinedBox({
    super.key,
    required this.child,
    this.height,
    this.alignment = AlignmentDirectional.centerStart,
  });

  final Widget child;
  final double? height;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: height,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.secondary),
      ),
      alignment: alignment,
      child: child,
    );
  }
}
