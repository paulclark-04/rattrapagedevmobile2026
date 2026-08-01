import 'package:flutter/material.dart';
import 'package:rattrapage/pages/converter/converter_page.dart';
import 'package:rattrapage/pages/games/games_page.dart';
import 'package:rattrapage/pages/widgets/app_bar.dart';
import 'package:rattrapage/pages/widgets/bottom_bar.dart';

/// Page principale : app bar, page courante et barre de navigation du bas.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: IndexedStack(
        index: _currentIndex,
        children: const <Widget>[
          ConverterPage(),
          GamesPage(),
        ],
      ),
      bottomNavigationBar: CustomBottomBar(
        currentIndex: _currentIndex,
        onTabSelected: (int index) {
          setState(() {
            _currentIndex = index;
          });
        },
      ),
    );
  }
}
