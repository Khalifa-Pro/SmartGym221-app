# SMARTGYM+221

Base de l'application (phases 1 et 2). Ce code n'a pas encore été compilé.

## Installation

Prérequis : Flutter 3.27 ou plus récent et le SDK Android.

1. Créer le projet Android :
   `flutter create --org sn.smartgym --platforms=android smartgym221`
2. Copier le contenu de cette archive dans le dossier créé, en remplaçant les
   fichiers existants.
3. Puis, dans ce dossier :

```
flutter pub get
flutter analyze
flutter test
flutter run
```

## Contenu actuel

- Thème clair et sombre aux couleurs #24D26D, #282E2E, #FFFFFF
- Icônes Font Awesome
- Mode accueil et mode administration distincts
- Menu latéral (grand écran) ou tiroir (téléphone, tablette en portrait)
- Test de débordement sur quatre tailles d'écran

L'administration n'est accessible qu'en version de développement, tant que
l'authentification n'est pas réalisée.

## Architecture (phase 1)

Organisation par fonctionnalité dans `lib/features/`, avec au besoin
`presentation`, `application`, `domain`, `data`. Les règles métier (validation
d'un accès, calcul d'une période, clôture) seront en Dart pur, testables sans
interface. Drift sera dans `core/database`, Riverpod reliera les couches.

## Points à trancher avant les phases concernées

1. Base de données : « Journalier » est à la fois une formule d'abonnement et un
   accès sans carte. Proposition : le journalier reste un accès sans carte.
2. Sécurité : Android choisit la biométrie proposée ; l'application ne peut pas
   imposer l'empreinte avant le visage.
3. Licence : l'activation en ligne demande un service qui signe les licences.
   La clé privée ne doit jamais être dans l'application.
4. Sauvegarde : le mot de passe de chiffrement doit survivre à la perte de la
   tablette, sinon la sauvegarde externe est inutilisable.

## Suite

Phase 3 : base SQLite avec Drift et migrations.
"# SmartGym221-app" 
