# J1

> Chaque jour, un seul débat A/B. Vote, vois les pourcentages en direct, reviens demain.

## ⚡ Lancement immédiat

1. `open J1/J1.xcodeproj`
2. `Cmd+R` sur un simulateur iOS 16+

## Modes

- **Mock (défaut)** : aucune configuration. Votes stockés sur l'appareil (`UserDefaults`).
- **Firebase (optionnel)** : ajoutez `GoogleService-Info.plist` dans `J1/J1/`, installez les pods si besoin, puis l'app utilisera automatiquement `FirebaseDebateStore`.

## Schémas Firestore

```
Debates: question(string), optionA(string), optionB(string), isActive(bool), votesA(number), votesB(number), slug(string)
UserVotes: userId(string), debateId(string), choice(string), createdAt(timestamp)
```

> Règles Firestore : lecture `Debates` publique, `UserVotes` création seulement avec `auth!=null`, pas d'update/delete.

## Tests

- `PercentageTests` : calcul des pourcentages.
- `DebateStoreMockTests` : anti double vote.

## Roadmap

Dynamic Links, Cloud Function minuit Europe/Paris, analytics, pubs.
