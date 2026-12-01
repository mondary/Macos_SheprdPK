# Changelog

Historique du projet SheprdPK : le fork Sheprd (`vendor/`) et les profils locaux (`patch/`).

## TODO — Roadmap

Statut : 2026.11.06

### Phase 1 — Projet et application

- [x] Profils locaux versionnés
- [x] Panneau Git multi-dépôts et clavier Tab dans les terminaux
- [x] Barre Moonframe : indicateurs natifs et panneau Details déplaçable
- [x] Dépôt parapluie avec `vendor/` en submodule
- [ ] Landing promotionnelle bilingue `store/`
- [ ] Présence sur le hub `Web_HubApps`

---

## Releases

## [2026.11.33] - 2026-12-01

### Added

- Retour du graphe de commits dans l'historique Details natif, avec des commits structurés fournis par le provider.
- Sections Changes et History redimensionnables.

### Fixed

- Hauteur et padding identiques pour chaque ligne Files : dossiers et fichiers sont espacés régulièrement.

## [2026.11.32] - 2026-12-01

### Fixed

- Le bouton Reveal de Details utilise maintenant une valeur de padding valide ; la forme tableau faisait remplacer tout le bouton par un triangle d'avertissement.

## [2026.11.31] - 2026-12-01

### Fixed

- Icône Reveal prise en charge et largeur réservée au bouton dans Files et Git ; panneau Details limité à 300 px des deux côtés.

## [2026.11.30] - 2026-12-01

### Fixed

- Le panneau Details conserve la même largeur fixe à gauche et à droite du contenu principal ; le bouton Reveal reste visible dans les en-têtes natifs.

## [2026.11.29] - 2026-12-01

### Fixed

- Icône Reveal remplacée par un glyphe pris en charge et largeur réservée au bouton dans Files et Git natifs.

## [2026.11.28] - 2026-12-01

### Fixed

- Suppression des propriétés de layout et de l'icône non prises en charge qui affichaient des triangles d'avertissement dans l'historique Details et New Group.

## [2026.11.27] - 2026-12-01

### Fixed

- Les listes Files/Git et l'historique Details restent sur une ligne par élément, même avec beaucoup d'entrées ; badge PK plus court et contrasté.

## [2026.11.26] - 2026-12-01

### Fixed

- Le déplacement directionnel des panneaux se base maintenant sur le voisin spatial réel et fonctionne aussi lorsque le panneau cliqué a le focus.

## [2026.11.25] - 2026-12-01

### Changed

- Le panneau Details natif utilise les icônes de fichiers et dossiers Material lorsqu'un pack est installé, avec icônes génériques en repli ; le profil PK ne remplace plus Details.
- Ajout de Reveal dans les onglets Files et Git natifs.

## [2026.11.24] - 2026-12-01

### Changed

- Le bouton de mise à jour conserve la version officielle Sheprd ; la version PK apparaît dans un badge jaune séparé qui ouvre les PR upstream.

## [2026.11.23] - 2026-12-01

### Added

- Affichage des lignes ajoutées et supprimées près de chaque fichier modifié dans l'onglet Files natif de Details.

## [2026.11.22] - 2026-12-01

### Changed

- Clarification des vues Spaces et Groups, affichage des membres même lorsque leurs workspaces sont fermés, et création de groupes depuis le dossier focalisé avec rattachement des projets ouverts.

## [2026.11.21] - 2026-12-01

### Added

- Ajout du déplacement d'un panneau vers la droite, la gauche, le haut ou le bas depuis son menu contextuel.

## [2026.11.20] - 2026-12-01

### Added

- Ajout d'une option dans les réglages pour activer Keep Awake automatiquement au lancement de Sheprd.

## [2026.11.19] - 2026-12-01

### Fixed

- Les icônes Material reviennent dans les onglets Files et Git : le provider cherchait le pack dans le dossier de config de l’app officielle (supprimé lors de la séparation PK) ; les 175 PNG du pack sont désormais embarqués dans le profil `sheprd-moonframe` et le provider lit ce profil.

## [2026.11.18] - 2026-12-01

### Fixed

- La barre du bas repasse sur la barre native de la nouvelle base : Details est accessible dans la barre de titre, et les métriques CPU/GPU, le café (Keep Awake) et la version PK avec mise à jour fonctionnent.
- L’onglet Files affiche les lignes ajoutées et supprimées par fichier (`+N` / `−M`) en plus de l’onglet Git.

## [2026.11.17] - 2026-11-30

### Fixed

- La colonne Details est de nouveau visible sur la base `upstream/main` : Moonframe tools et le panneau Details sont actifs par défaut, le profil suit `local_folder`, et le provider multi-dépôts est rétabli.

## [2026.11.16] - 2026-11-30

### Changed

- SheprdPK repose désormais sur `upstream/main` : les groupes, la rétention des projets, le panneau Details, le panneau Changed, l’Edge Lighting et les marques Orca viennent de l’amont, qui reprend le travail du fork.
- Seule la couche PK reste : profil Moonframe séparé, socket de contrôle, réglages UI, onglets et état de fenêtre, lien de soutien Ko-fi et version PK.

## [2026.11.15] - 2026-11-30

### Fixed

- L’onglet Files du panneau Details suit de nouveau le dossier du workspace focalisé : le provider files interroge l’app SheprdPK en cours, plus l’app officielle ni des snapshots périmés.
- La copie locale du profil Details est resynchronisée avec le panneau compilé : le bouton Reveal de l’onglet Files est actif.

## [2026.11.14] - 2026-11-30

### Added

- Bouton Reveal dans l’onglet Files du panneau Details : ouvre le dossier parcouru dans le Finder, sans avoir besoin de Git.

## [2026.11.13] - 2026-11-30

### Fixed

- L’indicateur Orca des projets groupés repasse à gauche du nom, comme sur toutes les lignes.

## [2026.11.12] - 2026-11-25

### Fixed

- Archive le profil UI PK de compatibilité sans l'injecter dans Sheprd officiel ; sépare les réglages et fichiers d'onglets pour permettre l'ouverture côte à côte.

## [2026.11.11] - 2026-11-25

### Fixed

- Sépare le profil, les réglages UI et les onglets de SheprdPK de ceux de Sheprd officiel afin que les deux apps restent vanilla/custom et ouvrables côte à côte.

## [2026.11.10] - 2026-11-25

### Fixed

- Le lancement de SheprdPK ne bascule plus vers la fenêtre officielle. Les deux clients utilisent les mêmes onglets enregistrés : il faut fermer le client officiel pour ouvrir la session dans SheprdPK. Le script vérifie l’identité du processus relancé.

### Changed

- Les personnalisations sont archivées en patches par fonctionnalité, rejouables sur la version amont épinglée.

## [2026.11.09] - 2026-11-25

### Changed

- Intègre Sheprd `v20261123.1` en conservant les profils PK, les groupes de projets, le panneau Details et les indicateurs natifs de Moonframe.
- L’installation locale remplace et signe aussi les quatre compagnons macOS et leurs alias.

## [2026.11.08] - 2026-11-24

### Fixed

- Fermer un projet depuis son menu le retire de la liste ; une ligne conservée propose aussi « Supprimer de la liste ».

## [2026.11.07] - 2026-11-24

### Fixed

- `update-app.sh` lit le changelog à la racine du projet après le regroupement en dépôt parapluie.

## [2026.11.06] - 2026-11-24

### Changed

- Le projet s'organise en dépôt parapluie : `patch/` porte les profils et `vendor/` est le submodule du fork Sheprd.

Historique des builds locaux de SheprdPK.

## [2026.11.05] - 2026-11-24

### Added

- Le bouton Details déplace le panneau à chaque clic : à droite des onglets, masqué, puis à gauche entre les workspaces et les onglets. Le choix est conservé.

### Fixed

- Donner aux indicateurs natifs toute la hauteur de la barre, pour afficher les quotas, les ressources et la tasse.

## [2026.11.04] - 2026-11-24

### Fixed

- Rétablir la barre du bas après le chargement des indicateurs natifs au démarrage.

## [2026.11.03] - 2026-11-24

### Fixed

- Rechercher des mises à jour ouvre le panneau dédié et vérifie les versions officielles en lecture seule dans la build locale.

## [2026.11.02] - 2026-11-24

### Added

- Un clic sur la version ouvre les actions À propos et Rechercher des mises à jour.

### Fixed

- Moonframe retrouve les quotas des fournisseurs, les indicateurs de ressources et la tasse fumante de la barre classique.

## [2026.11.01] - 2026-11-24

### Added

- L’onglet Git affiche les dépôts locaux d’un dossier parent et permet de consulter la branche, les modifications et l’historique de chacun.

### Fixed

- Tab et Maj+Tab sont transmis au terminal actif dans Moonframe, notamment pour les raccourcis d’OpenCode.
