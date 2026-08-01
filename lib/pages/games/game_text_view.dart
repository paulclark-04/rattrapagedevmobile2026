import 'dart:math';

import 'package:flutter/material.dart';
import 'package:rattrapage/l10n/app_localizations.dart';
import 'package:rattrapage/pages/widgets/app_button.dart';
import 'package:rattrapage/pages/widgets/form_parts.dart';
import 'package:rattrapage/res/app_colors.dart';
import 'package:rattrapage/res/app_icons.dart';
import 'package:rattrapage/utils/morse_code.dart';

/// Jeu "Texte" : un caractère s'affiche et l'utilisateur doit composer
/// son code Morse avec les boutons "." et "-", puis valider.
class GameTextView extends StatefulWidget {
  const GameTextView({super.key});

  @override
  State<GameTextView> createState() => _GameTextViewState();
}

class _GameTextViewState extends State<GameTextView> {
  final Random _random = Random();

  String _character = 'a';
  String _input = '';
  bool _validated = false;
  bool _success = false;

  @override
  void initState() {
    super.initState();
    _pickRandomCharacter();
  }

  void _pickRandomCharacter() {
    _character =
        MorseCode.letters[_random.nextInt(MorseCode.letters.length)];
  }

  void _addSymbol(String symbol) {
    setState(() {
      _input += symbol;
    });
  }

  void _onValidatePressed() {
    setState(() {
      _validated = true;
      _success = _input == MorseCode.table[_character];
    });
  }

  void _onRestartPressed() {
    setState(() {
      _pickRandomCharacter();
      _input = '';
      _validated = false;
      _success = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        FieldLabel(localizations.game_text_character),
        const SizedBox(height: 8.0),
        OutlinedBox(
          height: 130.0,
          alignment: Alignment.center,
          child: Text(
            _character.toUpperCase(),
            style: const TextStyle(
              color: AppColors.white,
              fontSize: 64.0,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 16.0),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            _buildSymbolButton('.'),
            const SizedBox(width: 24.0),
            _buildSymbolButton('-'),
          ],
        ),
        const SizedBox(height: 16.0),
        FieldLabel(localizations.game_text_morse_input),
        const SizedBox(height: 8.0),
        OutlinedBox(
          height: 44.0,
          alignment: Alignment.center,
          child: Text(
            // On espace les symboles pour mieux les lire : ". . -"
            _input.split('').join(' '),
            style: const TextStyle(color: AppColors.white, fontSize: 16.0),
          ),
        ),
        const SizedBox(height: 16.0),
        if (!_validated)
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: localizations.game_text_button_validate,
              onPressed: _input.isEmpty ? null : _onValidatePressed,
            ),
          )
        else ...<Widget>[
          const SizedBox(height: 24.0),
          Center(
            child: Icon(
              _success ? AppIcons.success : AppIcons.error,
              color: AppColors.white,
              size: 72.0,
            ),
          ),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: localizations.game_text_button_continue,
              onPressed: _onRestartPressed,
              dark: true,
            ),
          ),
          const SizedBox(height: 8.0),
        ],
      ],
    );
  }

  /// Boutons "." et "-" : le symbole est dessiné avec un petit Container
  /// (rond pour le point, rectangle pour le tiret) comme sur les maquettes.
  /// Désactivé : fond vert foncé et symbole blanc, comme les autres boutons.
  Widget _buildSymbolButton(String symbol) {
    final bool enabled = !_validated;
    final Color symbolColor = enabled ? AppColors.black : AppColors.white;

    return GestureDetector(
      onTap: enabled ? () => _addSymbol(symbol) : null,
      child: Container(
        width: 100.0,
        height: 44.0,
        decoration: BoxDecoration(
          color: enabled ? AppColors.primary : AppColors.tertiary,
          border: Border.all(color: AppColors.primary),
        ),
        alignment: Alignment.center,
        child: symbol == '.'
            ? Container(
                width: 10.0,
                height: 10.0,
                decoration: BoxDecoration(
                  color: symbolColor,
                  shape: BoxShape.circle,
                ),
              )
            : Container(
                width: 18.0,
                height: 5.0,
                color: symbolColor,
              ),
      ),
    );
  }
}
