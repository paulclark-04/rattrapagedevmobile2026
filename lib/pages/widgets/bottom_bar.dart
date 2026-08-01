import 'package:flutter/material.dart';
import 'package:rattrapage/l10n/app_localizations.dart';
import 'package:rattrapage/res/app_colors.dart';
import 'package:rattrapage/res/app_icons.dart';

/// Barre de navigation du bas avec les onglets Convertisseur et Jeux.
/// L'onglet sélectionné a un fond gris.
class CustomBottomBar extends StatelessWidget {
  const CustomBottomBar({
    super.key,
    required this.currentIndex,
    required this.onTabSelected,
  });

  final int currentIndex;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    return Container(
      color: AppColors.black,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          // Liseré vert avec un léger halo, comme sous l'app bar.
          DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.tertiary,
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: AppColors.secondary,
                  blurRadius: 1.0,
                  spreadRadius: 1.0,
                ),
              ],
            ),
            child: const SizedBox(height: 1.0, width: double.infinity),
          ),
          SafeArea(
            top: false,
            child: Row(
              children: <Widget>[
                _buildTab(0, AppIcons.convert, localizations.tab_converter),
                _buildTab(1, AppIcons.games, localizations.tab_games),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTab(int index, IconData icon, String label) {
    final bool selected = index == currentIndex;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => onTabSelected(index),
        child: Container(
          color: selected ? AppColors.grey : AppColors.black,
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Icon(icon, color: AppColors.primary),
              const SizedBox(height: 4.0),
              Text(
                label.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.primary,
                  fontSize: 12.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
