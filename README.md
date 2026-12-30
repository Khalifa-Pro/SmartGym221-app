# SMARTGYM+221

Base de l'application (MVP). La partie MVP n'a pas encore été compilée.

## Installation

Prérequis : Flutter 3.27 ou plus récent et le SDK Android.

1. Créer le projet Android :
   `flutter create --org sn.smartgym --platforms=android smartgym221`
2. Copier le contenu de cette archive dans le dossier créé, en remplaçant les
   fichiers existants.
3. Puis, dans ce dossier :

```
flutter pub get
dart run build_runner build --delete-conflicting-outputs
dart run flutter_launcher_icons
flutter analyze
flutter test
flutter run
```

## Votre logo

Remplacez `assets/images/logo.png` par votre image (PNG carré, 512 x 512),
avec le même nom. C'est le logo de l'application. Celui de la salle, imprimé
sur les cartes, reçus et rapports PDF, se choisit dans Paramètres.
L'icône de l'APK est générée depuis ce fichier par
`dart run flutter_launcher_icons`. Après un changement d'image : `flutter clean`,
puis désinstaller l'ancienne application avant de réinstaller.

## Android : à faire une fois

Dans `android/app/src/main/AndroidManifest.xml`, avant `<application` :

```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.USE_BIOMETRIC"/>
```

`MainActivity.kt` est fourni (nécessaire pour l'empreinte). Toute empreinte
enregistrée sur la tablette ouvre l'administration.

## Code PIN

Demandé pour : tarifs (une fois par 5 minutes), duplicata, annulation et
remboursement, annulation de dépense, clôture et réouverture de caisse,
restauration, changement du PIN, frais de duplicata et délai de verrouillage.

## Licence

1. Une fois, sur l'ordinateur du vendeur : `python tools/licence.py init`.
2. Compiler avec la clé publique affichée :
   `flutter build apk --release --dart-define=LICENSE_PUBLIC_KEY=...`
3. Pour chaque tablette : `python tools/licence.py sign CODE annual 2027-12-31`.

Sans cette clé à la compilation, aucun contrôle n'est fait. L'activation est
hors ligne ; une date de tablette reculée n'est pas détectée.

## Limites connues

- Pas d'activation de licence en ligne.
- Le logo n'est pas inséré dans les fichiers Excel.

## APK de livraison

Nom affiché : dans `AndroidManifest.xml`, `android:label="SMARTGYM+221"`.

Signer avec votre propre clé avant de vendre (guide officiel :
https://docs.flutter.dev/deployment/android#sign-the-app). Conservez la clé et
son mot de passe : sans eux, les mises à jour sont impossibles. Puis :

`flutter build apk --release --dart-define=LICENSE_PUBLIC_KEY=...`

Guide du gérant : `docs/GUIDE.md`.
