# 🎮 Tic Tac Toe - Flutter Application

Application Flutter moderne de jeu Tic Tac Toe (Morpion) développée avec Clean Architecture, Riverpod pour la gestion d'état, et GetIt pour l'injection de dépendances.

## 📋 Fonctionnalités

- ✅ **Mode solo contre IA** avec 3 niveaux de difficulté :
  - **Facile** : Algorithme heuristique simple
  - **Intermédiaire** : Minimax avec limite de profondeur (depth limit: 3)
  - **Difficile** : Minimax complet avec alpha-beta pruning
- ✅ **Mode local** : Deux joueurs sur le même appareil
- ✅ **Scoreboard** : Suivi des scores entre les parties
- ✅ **Multilingue** : Support Français et Anglais
- ✅ **UI moderne** : Design responsive, animations fluides, thème light/dark
- ✅ **Accessibilité** : Prêt pour les lecteurs d'écran

## 🏗️ Architecture

L'application suit les principes de **Clean Architecture** avec une structure basée sur les features :

```
lib/
├── app/                    # Configuration de l'application
│   ├── di/                 # Injection de dépendances (GetIt)
│   ├── localization/       # Gestion des langues
│   ├── router/             # Navigation (GoRouter)
│   └── theme/              # Thèmes light/dark
├── core/                   # Code partagé
│   ├── constants/          # Constantes de l'application
│   ├── errors/             # Gestion des erreurs
│   ├── extensions/         # Extensions Dart
│   └── usecases/          # Base pour les use cases
└── features/
    └── game/               # Feature principale
        ├── data/           # Couche données
        │   ├── repositories/
        │   └── services/   # IA, règles du jeu
        ├── domain/         # Couche domaine (business logic)
        │   ├── entities/
        │   ├── repositories/
        │   └── usecases/
        └── presentation/   # Couche présentation
            ├── controllers/
            ├── pages/
            ├── providers/
            ├── states/
            └── widgets/
```

### Principes SOLID respectés

- **S**ingle Responsibility : Chaque classe a une responsabilité unique
- **O**pen/Closed : Extension via use cases et services
- **L**iskov Substitution : Interfaces respectées
- **I**nterface Segregation : Interfaces spécifiques
- **D**ependency Inversion : Dépendances via abstractions

## 🚀 Installation

### Prérequis

- Flutter SDK >= 3.10.0
- Dart SDK >= 3.10.0

### Étapes

1. **Cloner le projet**
   ```bash
   git clone <repository-url>
   cd "Tic Tac Toe"
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Lancer l'application**
   ```bash
   flutter run
   ```

## 🧪 Tests

### Exécuter tous les tests
```bash
flutter test
```

### Exécuter les tests d'intégration
```bash
flutter test integration_test
```

### Couverture de code
```bash
flutter test --coverage
```

## 📦 Technologies utilisées

- **Flutter** : Framework UI
- **Riverpod** : State management
- **GetIt** : Injection de dépendances
- **GoRouter** : Navigation déclarative
- **fpdart** : Programmation fonctionnelle (Either, etc.)
- **Equatable** : Comparaison d'objets
- **Google Fonts** : Typographie

## 🎯 Algorithmes IA

### Niveau Facile (Heuristique)
1. Cherche un coup gagnant
2. Bloque un coup gagnant adverse
3. Prend le centre si disponible
4. Prend un coin aléatoire
5. Prend une case aléatoire

### Niveau Intermédiaire
Minimax avec limite de profondeur (depth: 3) pour limiter les calculs.

### Niveau Difficile
Minimax complet avec **alpha-beta pruning** pour optimiser les performances en éliminant les branches inutiles de l'arbre de recherche.

## 🔧 Configuration

### Constantes
Les constantes de l'application sont définies dans `lib/core/constants/app_constants.dart` :
- Taille du plateau : 3x3 (9 cases)
- Scores IA : minScore (-1000), maxScore (1000), winScore (10), etc.

### Localisation
Les traductions proviennent des fichiers ARB dans `lib/l10n/arb/` (générés vers `lib/l10n/generated/app_localizations.dart`). Langues supportées :
- Français (fr)
- Anglais (en)

## 📝 Structure des Use Cases

Chaque use case suit le pattern `UseCase<ReturnType, Params>` :

```dart
class MakeMoveUseCase extends UseCase<GameBoard, MakeMoveParams> {
  @override
  Future<Either<Failure, GameBoard>> call(MakeMoveParams params) {
    // Implementation
  }
}
```

## 🐛 Gestion des erreurs

L'application utilise `fpdart` pour la gestion fonctionnelle des erreurs avec `Either<Failure, Success>` :

- `ValidationFailure` : Erreurs de validation (index invalide, case occupée, etc.)
- `UnexpectedFailure` : Erreurs inattendues

## 🎨 Thèmes

L'application supporte les thèmes light et dark automatiquement selon les préférences système. Configuration dans `lib/app/theme/app_theme.dart`.

## 📱 Plateformes supportées

- ✅ iOS
- ✅ Android
- ✅ Web
- ✅ Desktop (macOS, Windows, Linux)

## 🔒 Sécurité & Robustesse

- ✅ Validation des entrées utilisateur
- ✅ Gestion des erreurs asynchrones
- ✅ Protection contre les index invalides
- ✅ Vérification des états avant les actions

## 📊 Performance

- ✅ Alpha-beta pruning pour optimiser l'IA
- ✅ Constantes nommées au lieu de magic numbers
- ✅ Évite les recalculs inutiles

## 🤝 Contribution

1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est un test technique. Tous droits réservés.

## 👨‍💻 Auteur

Développé dans le cadre d'un test technique avec les meilleures pratiques Flutter.

---

**Note** : Pour plus de détails sur l'architecture et les choix techniques, voir `AUDIT_CODE.md`.
