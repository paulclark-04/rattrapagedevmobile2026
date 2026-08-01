import 'package:flutter/material.dart';
import 'package:rattrapage/res/app_colors.dart';

/// Sélecteur à deux onglets (Texte / Morse) comme sur les maquettes :
/// l'onglet sélectionné a un fond vert vif et un texte noir.
class TabSelector extends StatelessWidget {
  const TabSelector({
    super.key,
    required this.leftLabel,
    required this.rightLabel,
    required this.selectedIndex,
    required this.onTabSelected,
  });

  final String leftLabel;
  final String rightLabel;
  final int selectedIndex;
  final ValueChanged<int> onTabSelected;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 44.0,
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.primary),
      ),
      child: Row(
        children: <Widget>[
          _buildTab(leftLabel, 0),
          _buildTab(rightLabel, 1),
        ],
      ),
    );
  }

  Widget _buildTab(String label, int index) {
    final bool selected = index == selectedIndex;

    return Expanded(
      child: GestureDetector(
        onTap: () => onTabSelected(index),
        child: Container(
          color: selected ? AppColors.primary : AppColors.black,
          alignment: Alignment.center,
          child: Text(
            label.toUpperCase(),
            style: TextStyle(
              color: selected ? AppColors.black : AppColors.primary,
              fontSize: 14.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
