# SPEC — Spaces : dossiers, sessions et lead

## Goal

Une colonne Spaces où les sessions sont regroupées automatiquement par **dossier parent**, avec un **lead** (session épinglée) par groupe, et des filtres qui masquent réellement les groupes sans correspondance.

## Décisions verrouillées

- Découpage : dossier parent des sessions (ex. `PROJECTS/Chrome/ext-a` → groupe **Chrome**).
- Lead : une **session existante épinglée** ; aucun nouveau type d'objet.
- Filtre sans correspondance : groupe masqué + pied de liste « N groupes masqués — Tout afficher ».
- Tags : hors v1, à étudier ensuite.

## Non-goals (v1)

- Pas d'autorité automatique du lead (il propose, l'utilisateur agit).
- Pas de tags, pas de vue transverse inter-dossiers.
- Pas de synchronisation des groupes entre machines.

## Scénarios

### Filtrer par état

Given un groupe dont aucune session ne correspond à « blocked »
When j'active le filtre blocked
Then le groupe est masqué et le pied indique le nombre de groupes masqués.

### Lead de groupe

Given un groupe Chrome avec cinq sessions
When j'épingle `webstore-audit` comme lead
Then la session apparaît en tête du groupe avec un badge lead, et le groupe affiche le pire état de ses enfants.

### Recherche

Given une recherche « cv »
Then seuls les groupes dont une session correspond restent, avec leurs sessions correspondantes ; un groupe dont le nom correspond montre toutes ses sessions.

## Critères d'acceptation

1. Les sessions sont regroupées par dossier parent sans configuration.
2. Un lead épinglé est visible en tête et son état contribue au statut du groupe.
3. Un filtre d'état cumulable masque les groupes sans correspondance.
4. « Tout afficher » réaffiche les groupes masqués (grisés/vides).
5. La recherche filtre sessions et groupes, sans dossier fantôme.
6. Le repli des groupes est mémorisé et le « replier tout » ne touche que les groupes visibles.
7. Aucune ligne synthétique de groupe n'est injectée dans les sessions.

## UI Contract

- Reprendre les lignes Spaces existantes (statut tournant, badges, menu contextuel).
- Lead : ligne épinglée avec badge « lead », menu workspace inchangé.
- Groupes : en-tête dossier + compteur correspondants/total pendant un filtre.
- États : vide, chargement, source indisponible (traces/OpenCode), erreur silencieuse.
- Accessibilité : navigation clavier, focus visible, info-bulles des statuts.

## Prototype

`patch/mockups/spaces/index.html` — 3 variantes A (arborescence), B (cartes projet), C (hybride dense). Filtres, recherche, repli et « Tout afficher » simulés.
