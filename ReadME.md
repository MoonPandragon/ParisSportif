# README

## Bonjour,

Merci d'avoir pris le temps de review mon test technique.

---

## Architecture

Pour l’architecture, je suis parti sur du **MVVM avec une Clean Architecture**.
J’ai découpé le projet en plusieurs couches :

### 1. Core
- **Data** : contient les DTO, les repositories et le client HTTP.
- **Domain** : contient les objets métiers (`Entity`) et les use cases.

### 2. Feature
- Chaque feature correspond à un package métier.
- Les features ne contiennent que des **View** et des **ViewModel**.

### 3. Flux global
L’architecture suit ce flux simple :

```
View -> ViewModel -> UseCase -> Repository -> Service (HttpClient)
```

---

## Librairie & Injection de dépendances

- J’ai utilisé la librairie **Factory** pour l’injection de dépendances.
- J’ai choisi cette solution par manque de temps (4h pour le test), mais c’est un sujet qui me passionne et dont je peux discuter en entretien.

---

## Composants UI

- J’ai créé un package **UIComponent** pour les composants réutilisables.
- J’y ai mis notamment un composant pour charger les images **asynchrones**.
- J’ai rencontré quelques soucis avec le chargement des images (`AsyncImage` / Kingfisher).
- Au final, j’ai réussi à charger les images avec **URLSession**, ce n’est pas la solution la plus élégante mais c’est fonctionnel, surtout si les images nécessitent une clé API.

---

## Tests

- Je n’ai malheureusement pas eu le temps d’implémenter des tests.
- Avec le découpage en packages, il suffirait de créer un **test plan**, des **mocks** (manuellement ou via des plugins comme Sourcery) et l’écriture des tests serait simple à réaliser.

---

## Tests

- La clé d'API ne fonctionne pas 😭. J'ai utilisé la clé publique trouvé dans la doc

## Conclusion

Au plaisir d’échanger et de discuter plus en détail de l’architecture et des choix techniques !

**Julien**

