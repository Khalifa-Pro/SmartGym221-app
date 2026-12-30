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
dart run build_runner build
flutter analyze
flutter test
flutter run
```

## Android : à faire une fois

Dans `android/app/src/main/AndroidManifest.xml`, avant `<application` :

```xml
<uses-permission android:name="android.permission.CAMERA"/>
<uses-permission android:name="android.permission.USE_BIOMETRIC"/>
```

`MainActivity.kt` est fourni dans cette archive (nécessaire pour l'empreinte).
Toute empreinte enregistrée sur la tablette ouvre l'administration : n'y
enregistrer que celles du gérant.

## Premier démarrage

1. Accueil, puis Administration : créer la salle et le PIN.
2. Abonnements : créer les formules et le tarif de séance.
3. Paramètres : fixer les frais de duplicata.

## Pas encore réalisé

Rapports PDF et Excel, clôture de caisse, annulation et remboursement d'un
paiement, sauvegarde et restauration, licence, photo et logo.

Sans sauvegarde, la perte de la tablette entraîne la perte des données : ne pas
exploiter en production avant ce module.
