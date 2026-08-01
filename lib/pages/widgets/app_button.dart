import 'package:flutter/material.dart';
import 'package:rattrapage/res/app_colors.dart';

/// Bouton rectangulaire du thème "terminal".
///
/// - actif : fond vert vif et texte noir
/// - désactivé (onPressed == null) : fond vert foncé et texte blanc
/// - [dark] : fond vert foncé même quand il est actif (boutons "Arrêter"
///   et "Recommencer" des maquettes), avec la couleur de texte [darkTextColor].
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.dark = false,
    this.darkTextColor = AppColors.white,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool dark;
  final Color darkTextColor;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48.0,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          elevation: 0.0,
          backgroundColor: dark ? AppColors.tertiary : AppColors.primary,
          foregroundColor: dark ? darkTextColor : AppColors.black,
          disabledBackgroundColor: AppColors.tertiary,
          disabledForegroundColor: AppColors.white,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.zero,
            side: BorderSide(color: AppColors.primary),
          ),
        ),
        child: Text(
          label.toUpperCase(),
          style: const TextStyle(
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
