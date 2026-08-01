import 'package:flutter/material.dart';
import 'package:rattrapage/l10n/app_localizations.dart';
import 'package:rattrapage/pages/games/game_morse_view.dart';
import 'package:rattrapage/pages/games/game_text_view.dart';
import 'package:rattrapage/pages/widgets/tab_selector.dart';

/// Page "Jeux" avec ses deux onglets : Texte et Morse.
class GamesPage extends StatefulWidget {
  const GamesPage({super.key});

  @override
  State<GamesPage> createState() => _GamesPageState();
}

class _GamesPageState extends State<GamesPage> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Column(
        children: <Widget>[
          TabSelector(
            leftLabel: localizations.game_tab_text,
            rightLabel: localizations.game_tab_morse,
            selectedIndex: _tabIndex,
            onTabSelected: (int index) {
              setState(() {
                _tabIndex = index;
              });
            },
          ),
          const SizedBox(height: 24.0),
          Expanded(
            // IndexedStack garde l'état des deux jeux quand on change d'onglet.
            child: IndexedStack(
              index: _tabIndex,
              sizing: StackFit.expand,
              children: const <Widget>[
                GameTextView(),
                GameMorseView(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
