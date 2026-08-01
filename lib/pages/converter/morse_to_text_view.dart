import 'dart:async';

import 'package:flutter/material.dart';
import 'package:rattrapage/l10n/app_localizations.dart';
import 'package:rattrapage/pages/widgets/app_button.dart';
import 'package:rattrapage/pages/widgets/form_parts.dart';
import 'package:rattrapage/res/app_colors.dart';
import 'package:rattrapage/utils/morse_code.dart';

/// Onglet "Morse" du convertisseur : l'utilisateur appuie sur "Commencer"
/// puis compose le code Morse avec le bouton "Code".
///
/// - appui court (moins de 2 unités) : point
/// - appui long : tiret
/// - pause de 3 unités : fin de la lettre en cours
/// - pause de 7 unités : espace entre deux mots ("/")
class MorseToTextView extends StatefulWidget {
  const MorseToTextView({super.key});

  @override
  State<MorseToTextView> createState() => _MorseToTextViewState();
}

class _MorseToTextViewState extends State<MorseToTextView> {
  bool _started = false;

  /// Codes déjà validés ("..-", "/", "-.", ...).
  final List<String> _codes = <String>[];

  /// Lettre en cours de composition (".-" par exemple).
  String _currentLetter = '';

  /// Texte décodé.
  String _text = '';

  DateTime? _pressStart;
  DateTime? _lastRelease;
  Timer? _letterTimer;

  @override
  void dispose() {
    _letterTimer?.cancel();
    super.dispose();
  }

  void _onStartPressed() {
    setState(() {
      _started = true;
      _codes.clear();
      _currentLetter = '';
      _text = '';
      _lastRelease = null;
    });
  }

  void _onStopPressed() {
    _letterTimer?.cancel();
    _endLetter();
    setState(() {
      _started = false;
    });
  }

  void _onCodePressDown() {
    // L'utilisateur continue de composer : on annule la pause en cours.
    _letterTimer?.cancel();

    // Si la pause depuis le dernier relâchement dépasse 7 unités,
    // on insère un espace entre les mots ("/") avant la nouvelle lettre.
    if (_lastRelease != null &&
        _codes.isNotEmpty &&
        _codes.last != '/' &&
        DateTime.now().difference(_lastRelease!).inMilliseconds >=
            7 * MorseCode.unitMs) {
      setState(() {
        _codes.add('/');
        _text += ' ';
      });
    }

    _pressStart = DateTime.now();
  }

  void _onCodePressUp() {
    if (_pressStart == null) {
      return;
    }

    final int pressDuration =
        DateTime.now().difference(_pressStart!).inMilliseconds;
    _pressStart = null;
    _lastRelease = DateTime.now();

    setState(() {
      // Appui court : point, appui long : tiret.
      if (pressDuration < 2 * MorseCode.unitMs) {
        _currentLetter += '.';
      } else {
        _currentLetter += '-';
      }
    });

    // Après une pause de 3 unités sans nouvel appui, la lettre est terminée.
    _letterTimer = Timer(
      const Duration(milliseconds: 3 * MorseCode.unitMs),
      _endLetter,
    );
  }

  void _endLetter() {
    if (_currentLetter.isEmpty) {
      return;
    }

    setState(() {
      _codes.add(_currentLetter);
      _text += MorseCode.decodeLetter(_currentLetter);
      _currentLetter = '';
    });
  }

  /// Code Morse affiché : les codes validés + la lettre en cours.
  String get _morse {
    final List<String> parts = List<String>.from(_codes);
    if (_currentLetter.isNotEmpty) {
      parts.add(_currentLetter);
    }
    return parts.join(' ');
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // Zone haute de taille fixe pour que les champs du bas ne bougent pas.
        SizedBox(
          height: 160.0,
          width: double.infinity,
          child: Column(
            children: <Widget>[
              if (!_started)
                SizedBox(
                  width: 180.0,
                  child: AppButton(
                    label: localizations.converter_morse_button_start,
                    onPressed: _onStartPressed,
                  ),
                )
              else ...<Widget>[
                _buildCodeButton(localizations),
                const SizedBox(height: 12.0),
                SizedBox(
                  width: 180.0,
                  child: AppButton(
                    label: localizations.converter_morse_button_stop,
                    onPressed: _onStopPressed,
                    dark: true,
                    darkTextColor: AppColors.primary,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 24.0),
        FieldLabel(localizations.converter_morse_result_morse),
        const SizedBox(height: 8.0),
        OutlinedBox(
          height: 44.0,
          // Défilement horizontal pour les longues saisies.
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              _morse,
              style: const TextStyle(color: AppColors.white, fontSize: 14.0),
            ),
          ),
        ),
        const SizedBox(height: 12.0),
        FieldLabel(localizations.converter_morse_result_text),
        const SizedBox(height: 8.0),
        OutlinedBox(
          height: 44.0,
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Text(
              _text,
              style: const TextStyle(color: AppColors.white, fontSize: 14.0),
            ),
          ),
        ),
      ],
    );
  }

  /// Le bouton "Code" utilise un GestureDetector pour mesurer la durée
  /// entre le moment où l'utilisateur appuie et celui où il relâche.
  Widget _buildCodeButton(AppLocalizations localizations) {
    return GestureDetector(
      onTapDown: (TapDownDetails details) => _onCodePressDown(),
      onTapUp: (TapUpDetails details) => _onCodePressUp(),
      onTapCancel: _onCodePressUp,
      child: Container(
        width: 180.0,
        height: 48.0,
        color: AppColors.primary,
        alignment: Alignment.center,
        child: Text(
          localizations.converter_morse_button_signal.toUpperCase(),
          style: const TextStyle(
            color: AppColors.black,
            fontSize: 16.0,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
