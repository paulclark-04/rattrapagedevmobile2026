import 'package:flutter_test/flutter_test.dart';
import 'package:rattrapage/utils/morse_code.dart';

void main() {
  test('conversion texte vers morse', () {
    expect(MorseCode.textToMorse('sos'), '... --- ...');
    expect(MorseCode.textToMorse('un texte'), '..- -. / - . -..- - .');
  });

  test('les majuscules et les espaces en trop sont geres', () {
    expect(MorseCode.textToMorse('  SOS  '), '... --- ...');
    expect(MorseCode.textToMorse('a  b'), '.- / -...');
  });

  test('les caracteres accentues sont geres', () {
    expect(MorseCode.textToMorse('é'), '..-..');
    expect(MorseCode.textToMorse('à'), '.--.-');
    expect(MorseCode.textToMorse('ça'), '-.-.. .-');
  });

  test('conversion morse vers texte', () {
    expect(MorseCode.morseToText('... --- ...'), 'sos');
    expect(MorseCode.morseToText('..- -. / - . -..- - .'), 'un texte');
    expect(MorseCode.morseToText('..-..'), 'é');
  });

  test('les caracteres etendus de la table du site sont geres', () {
    expect(MorseCode.textToMorse('å'), '.--.-');
    expect(MorseCode.textToMorse('ó'), '---.');
    expect(MorseCode.textToMorse('ú'), '..--');
  });

  test('un retour a la ligne separe les mots', () {
    expect(MorseCode.textToMorse('sos\nsos'), '... --- ... / ... --- ...');
  });

  test('pas de separateur de mots tout seul a la fin', () {
    expect(MorseCode.textToMorse('a !'), '.-');
  });

  test('un code inconnu donne un point d interrogation', () {
    expect(MorseCode.morseToText('.-.-.-.-'), '?');
  });
}
