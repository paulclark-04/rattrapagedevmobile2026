# Rattrapage Dev Mobile — MORSE

Application Flutter qui permet de convertir du texte vers et à partir du code Morse.

## Fonctionnalités

- **Convertisseur Texte → Morse** : on saisit un texte puis on appuie sur "Convertir".
  Le bouton "Jouer" fait vibrer le téléphone selon la séquence Morse (bonus).
- **Convertisseur Morse → Texte** : après avoir appuyé sur "Commencer", on compose le
  code avec le bouton "Code" (appui court = point, appui long = tiret).
- **Jeu Texte** : un caractère aléatoire s'affiche (accents compris) et il faut composer
  son code Morse avec les boutons "." et "-" puis valider.
- **Jeu Morse** : un signal Morse aléatoire s'affiche et il faut saisir le caractère
  correspondant au clavier. Le résultat s'affiche automatiquement en dessous.

## Choix techniques

- Navigation entre les deux pages avec une barre du bas, et gestion de l'état avec
  des `StatefulWidget` et `setState`.
- La table Morse est basée sur https://codigomorse.org/en/morse-table
  (lettres, chiffres et caractères étendus du site : å, ä, é, ñ, ó, ö, ú).
  Pour les caractères accentués français absents de cette table (à, è, ç, ù...),
  j'utilise le code Morse international : à/â = `.--.-`, ç = `-.-..`, è = `.-..-`,
  é/ê/ë = `..-..`, ô = `---.`, ù/û/ü = `..--`, etc.
- Timing du Morse : le point vaut 1 unité de temps (300 ms), le tiret 3 unités et
  l'espace entre deux mots 7 unités (affiché `/`). L'espace entre deux caractères
  n'est pas matérialisé par un symbole : une lettre est simplement validée après
  une pause de 3 unités dans la saisie au bouton "Code".

## Bonus choisi : vibrations

Sur le convertisseur Texte → Morse, le bouton "Jouer" émet la séquence en faisant
vibrer le téléphone (dépendance `vibration`) : le point dure 1 unité, le tiret
3 unités, et les pauses respectent le timing ci-dessus.

## Lancer le projet

```
flutter pub get
flutter run
```

Les tests de la conversion se lancent avec `flutter test`.
