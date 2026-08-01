import 'package:flutter/material.dart';
import 'package:rattrapage/l10n/app_localizations.dart';
import 'package:rattrapage/pages/converter/morse_to_text_view.dart';
import 'package:rattrapage/pages/converter/text_to_morse_view.dart';
import 'package:rattrapage/pages/widgets/tab_selector.dart';

/// Page "Convertisseur" avec ses deux onglets : Texte et Morse.
class ConverterPage extends StatefulWidget {
  const ConverterPage({super.key});

  @override
  State<ConverterPage> createState() => _ConverterPageState();
}

class _ConverterPageState extends State<ConverterPage> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: <Widget>[
          TabSelector(
            leftLabel: localizations.converter_tab_text,
            rightLabel: localizations.converter_tab_morse,
            selectedIndex: _tabIndex,
            onTabSelected: (int index) {
              setState(() {
                _tabIndex = index;
              });
            },
          ),
          const SizedBox(height: 24.0),
          Expanded(
            // IndexedStack garde l'état des deux onglets quand on change.
            child: IndexedStack(
              index: _tabIndex,
              children: const <Widget>[
                TextToMorseView(),
                MorseToTextView(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
