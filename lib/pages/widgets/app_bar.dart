import 'package:flutter/material.dart';
import 'package:rattrapage/l10n/app_localizations.dart';
import 'package:rattrapage/res/app_colors.dart';
import 'package:rattrapage/res/app_icons.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CustomAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        Positioned.fill(
          child: AppBar(
            title: Row(
              spacing: 14.0,
              children: <Widget>[
                Icon(AppIcons.terminal),
                Text(
                  AppLocalizations.of(context)!.app_name,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        PositionedDirectional(
          bottom: 0.0,
          start: 0.0,
          end: 0.0,
          height: 1.0,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: AppColors.tertiary,
              boxShadow: [
                BoxShadow(
                  color: AppColors.secondary,
                  blurRadius: 1.0,
                  spreadRadius: 1.0,
                  offset: Offset.zero,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(kToolbarHeight);
}
