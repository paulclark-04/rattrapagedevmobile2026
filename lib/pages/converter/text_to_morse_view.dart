import 'package:flutter/material.dart';
import 'package:rattrapage/l10n/app_localizations.dart';
import 'package:rattrapage/pages/widgets/app_button.dart';
import 'package:rattrapage/pages/widgets/form_parts.dart';
import 'package:rattrapage/res/app_colors.dart';
import 'package:rattrapage/utils/morse_code.dart';
import 'package:vibration/vibration.dart';

/// Onglet "Texte" du convertisseur : l'utilisateur saisit un texte
/// puis appuie sur "Convertir" pour obtenir le code Morse.
class TextToMorseView extends StatefulWidget {
  const TextToMorseView({super.key});

  @override
  State<TextToMorseView> createState() => _TextToMorseViewState();
}

class _TextToMorseViewState extends State<TextToMorseView> {
  final TextEditingController _textController = TextEditingController();
  String _morse = '';

  @override
  void dispose() {
    _textController.dispose();
    super.dispose();
  }

  void _onConvertPressed() {
    // On ferme le clavier avant d'afficher le résultat.
    FocusScope.of(context).unfocus();

    setState(() {
      _morse = MorseCode.textToMorse(_textController.text);
    });
  }

  /// Bonus vibrations : joue la séquence Morse en faisant vibrer le
  /// téléphone (point = 1 unité, tiret = 3 unités, espace = 7 unités).
  Future<void> _onPlayPressed() async {
    if (!await Vibration.hasVibrator()) {
      return;
    }

    // On arrête une éventuelle lecture en cours avant d'en lancer une autre.
    await Vibration.cancel();

    // Un pattern alterne les temps d'attente et les temps de vibration :
    // [attente, vibration, attente, vibration, ...]
    final List<int> pattern = <int>[];
    int pause = 0;

    for (final String symbol in _morse.split('')) {
      if (symbol == '.') {
        pattern.add(pause);
        pattern.add(MorseCode.unitMs);
        pause = MorseCode.unitMs;
      } else if (symbol == '-') {
        pattern.add(pause);
        pattern.add(3 * MorseCode.unitMs);
        pause = MorseCode.unitMs;
      } else if (symbol == ' ' && pause < 3 * MorseCode.unitMs) {
        // Pause entre deux lettres.
        pause = 3 * MorseCode.unitMs;
      } else if (symbol == '/') {
        // Pause entre deux mots.
        pause = 7 * MorseCode.unitMs;
      }
    }

    Vibration.vibrate(pattern: pattern);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          FieldLabel(localizations.converter_text_input),
          const SizedBox(height: 8.0),
          TextField(
            controller: _textController,
            maxLines: 6,
            style: const TextStyle(color: AppColors.white, fontSize: 15.0),
            cursorColor: AppColors.primary,
            decoration: const InputDecoration(
              hintText: '>',
              hintStyle: TextStyle(color: AppColors.grey),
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
            // setState pour activer ou non le bouton "Convertir".
            onChanged: (String value) => setState(() {}),
          ),
          const SizedBox(height: 16.0),
          SizedBox(
            width: double.infinity,
            child: AppButton(
              label: localizations.converter_text_button_convert,
              onPressed:
                  _textController.text.trim().isEmpty ? null : _onConvertPressed,
            ),
          ),
          if (_morse.isNotEmpty) ...<Widget>[
            const SizedBox(height: 24.0),
            FieldLabel(localizations.converter_text_result),
            const SizedBox(height: 8.0),
            OutlinedBox(
              child: Text(
                _morse,
                style: const TextStyle(color: AppColors.white, fontSize: 14.0),
              ),
            ),
            const SizedBox(height: 16.0),
            SizedBox(
              width: double.infinity,
              child: AppButton(
                label: localizations.converter_text_button_haptics,
                onPressed: _onPlayPressed,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
