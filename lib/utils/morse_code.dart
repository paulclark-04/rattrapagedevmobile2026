/// Table de conversion et fonctions utilitaires pour le code Morse.
///
/// La table vient de https://codigomorse.org/en/morse-table
/// Pour les caractères accentués français absents de cette table,
/// on utilise le code Morse international (à = .--.-, è = .-..-, etc.).
class MorseCode {
  const MorseCode._();

  /// Unité de base de temps (en millisecondes).
  /// Le point dure 1 unité, le tiret 3 unités et l'espace entre mots 7 unités.
  static const int unitMs = 300;

  static const Map<String, String> table = <String, String>{
    'a': '.-',
    'b': '-...',
    'c': '-.-.',
    'd': '-..',
    'e': '.',
    'f': '..-.',
    'g': '--.',
    'h': '....',
    'i': '..',
    'j': '.---',
    'k': '-.-',
    'l': '.-..',
    'm': '--',
    'n': '-.',
    'o': '---',
    'p': '.--.',
    'q': '--.-',
    'r': '.-.',
    's': '...',
    't': '-',
    'u': '..-',
    'v': '...-',
    'w': '.--',
    'x': '-..-',
    'y': '-.--',
    'z': '--..',
    '0': '-----',
    '1': '.----',
    '2': '..---',
    '3': '...--',
    '4': '....-',
    '5': '.....',
    '6': '-....',
    '7': '--...',
    '8': '---..',
    '9': '----.',
    // Caractères accentués
    'à': '.--.-',
    'â': '.--.-',
    'ä': '.-.-',
    'ç': '-.-..',
    'è': '.-..-',
    'é': '..-..',
    'ê': '..-..',
    'ë': '..-..',
    'î': '..',
    'ï': '..',
    'ô': '---.',
    'ö': '---.-',
    'ù': '..--',
    'û': '..--',
    'ü': '..--',
    'ñ': '--.--',
    'å': '.--.-',
    'ó': '---.',
    'ú': '..--',
  };

  /// Lettres utilisées pour les jeux (sans les chiffres).
  static final List<String> letters =
      table.keys.where((String c) => !'0123456789'.contains(c)).toList();

  /// Table inversée (code Morse -> caractère).
  /// Quand plusieurs caractères ont le même code (i / î par exemple),
  /// on garde le premier déclaré dans la table.
  static final Map<String, String> reversedTable = _buildReversedTable();

  static Map<String, String> _buildReversedTable() {
    final Map<String, String> reversed = <String, String>{};
    for (final String character in table.keys) {
      final String code = table[character]!;
      if (!reversed.containsKey(code)) {
        reversed[code] = character;
      }
    }
    return reversed;
  }

  /// Convertit un texte en code Morse.
  /// Les lettres sont séparées par un espace et les mots par " / ".
  /// Les caractères inconnus sont ignorés.
  static String textToMorse(String text) {
    final List<String> codes = <String>[];
    for (final String character in text.trim().toLowerCase().split('')) {
      if (character.trim().isEmpty) {
        // Espace, retour à la ligne... : séparateur de mots.
        if (codes.isNotEmpty && codes.last != '/') {
          codes.add('/');
        }
      } else if (table.containsKey(character)) {
        codes.add(table[character]!);
      }
    }

    // Pas de séparateur de mots tout seul à la fin.
    if (codes.isNotEmpty && codes.last == '/') {
      codes.removeLast();
    }

    return codes.join(' ');
  }

  /// Convertit un code Morse ("..- -. / - .") en texte.
  /// Un code inconnu est remplacé par "?".
  static String morseToText(String morse) {
    final List<String> characters = <String>[];
    for (final String code in morse.trim().split(' ')) {
      if (code.isEmpty) {
        continue;
      }
      if (code == '/') {
        characters.add(' ');
      } else {
        characters.add(decodeLetter(code));
      }
    }
    return characters.join();
  }

  /// Convertit le code Morse d'une seule lettre en caractère.
  static String decodeLetter(String code) {
    return reversedTable[code] ?? '?';
  }
}
