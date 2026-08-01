import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:rattrapage/l10n/app_localizations.dart';
import 'package:rattrapage/pages/widgets/form_parts.dart';
import 'package:rattrapage/res/app_colors.dart';
import 'package:rattrapage/res/app_icons.dart';
import 'package:rattrapage/utils/morse_code.dart';

/// Jeu "Morse" : un signal Morse s'affiche et l'utilisateur doit saisir
/// le caractère correspondant avec le clavier. Le résultat s'affiche
/// automatiquement, puis un nouveau signal apparaît après une réussite.
class GameMorseView extends StatefulWidget {
  const GameMorseView({super.key});

  @override
  State<GameMorseView> createState() => _GameMorseViewState();
}

class _GameMorseViewState extends State<GameMorseView> {
  final Random _random = Random();
  final TextEditingController _inputController = TextEditingController();

  String _character = 'a';
  bool _answered = false;
  bool _success = false;
  Timer? _nextRoundTimer;

  @override
  void initState() {
    super.initState();
    _pickRandomCharacter();
  }

  @override
  void dispose() {
    _nextRoundTimer?.cancel();
    _inputController.dispose();
    super.dispose();
  }

  void _pickRandomCharacter() {
    _character =
        MorseCode.letters[_random.nextInt(MorseCode.letters.length)];
  }

  void _onInputChanged(String value) {
    _nextRoundTimer?.cancel();

    if (value.isEmpty) {
      setState(() {
        _answered = false;
      });
      return;
    }

    // On compare les codes Morse pour accepter les caractères qui ont le
    // même code (par exemple "i" et "î").
    final String? inputCode = MorseCode.table[value.toLowerCase()];
    setState(() {
      _answered = true;
      _success = inputCode == MorseCode.table[_character];
    });

    if (_success) {
      // Petite pause puis nouveau signal.
      _nextRoundTimer = Timer(const Duration(milliseconds: 1500), () {
        setState(() {
          _pickRandomCharacter();
          _inputController.clear();
          _answered = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          FieldLabel(localizations.game_morse_sentence),
          const SizedBox(height: 8.0),
          OutlinedBox(
            height: 130.0,
            alignment: Alignment.center,
            child: _buildMorseSignal(),
          ),
          const SizedBox(height: 16.0),
          FieldLabel(localizations.game_morse_input),
          const SizedBox(height: 8.0),
          TextField(
            controller: _inputController,
            maxLength: 1,
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppColors.white, fontSize: 16.0),
            cursorColor: AppColors.primary,
            decoration: const InputDecoration(
              counterText: '',
              contentPadding: EdgeInsets.all(12.0),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.zero,
                borderSide: BorderSide(color: AppColors.secondary),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.zero,
                borderSide: BorderSide(color: AppColors.primary),
              ),
            ),
            onChanged: _onInputChanged,
          ),
          const SizedBox(height: 32.0),
          if (_answered)
            Center(
              child: Icon(
                _success ? AppIcons.success : AppIcons.error,
                color: AppColors.white,
                size: 72.0,
              ),
            ),
        ],
      ),
    );
  }

  /// Dessine le signal Morse en grand : un rond pour le point et un
  /// rectangle pour le tiret, comme sur les maquettes.
  Widget _buildMorseSignal() {
    final String code = MorseCode.table[_character]!;
    final List<Widget> symbols = <Widget>[];

    for (final String symbol in code.split('')) {
      if (symbols.isNotEmpty) {
        symbols.add(const SizedBox(width: 20.0));
      }

      if (symbol == '.') {
        symbols.add(
          Container(
            width: 20.0,
            height: 20.0,
            decoration: const BoxDecoration(
              color: AppColors.white,
              shape: BoxShape.circle,
            ),
          ),
        );
      } else {
        symbols.add(
          Container(
            width: 36.0,
            height: 10.0,
            color: AppColors.white,
          ),
        );
      }
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: symbols,
    );
  }
}
