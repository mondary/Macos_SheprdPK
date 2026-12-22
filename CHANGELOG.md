# Changelog

Historique du projet SheprdPK : le fork Sheprd (`vendor/`) et les profils locaux (`patch/`).

## TODO — Roadmap

Statut : 2026.12.21

### Phase 1 — Projet et application

- [x] Profils locaux versionnés
- [x] Panneau Git multi-dépôts et clavier Tab dans les terminaux
- [x] Barre Moonframe : indicateurs natifs et panneau Details déplaçable et redimensionnable
- [x] Dépôt parapluie avec `vendor/` en submodule
- [ ] Landing promotionnelle bilingue `store/`
- [ ] Présence sur le hub `Web_HubApps`

---

## Releases

## [2026.12.21] - 2026-12-22

### Changed

- Synchro de `pk/app` sur la stable officielle `v20261220.350` (200 commits depuis `07ffd544`, seule stable de l'intervalle) : les correctifs et fonctionnalités upstream jusqu'au 20 décembre (API Luau nommée `sheprd.*` avec les alias `herdr` conservés, ordre des lignes de la barre latérale par glisser, refonte du Settled Stream, notes de version au clic sur le numéro, réglages de largeur et de zone de préhension des barres de défilement, etc.) tout en conservant toutes les features PK (Spaces/Today/recherche/filtres et traductions FR, volet Details et icône, barre d'état PK, profil créateur PK, boutons compacts de la barre latérale).
- Le bouton compact PK (icône terminal) est conservé pour l'action Nouveau de la barre latérale, à la place du bouton texte `New ▾` et de son chevron de choix d'espace ajoutés par upstream.
- `vendor/docs/pk/CHANGELOG.md` rattrapé avec les entrées 2026.12.16 à 2026.12.20 : la barre d'état, À propos et le panneau de mise à jour affichent désormais la version réelle du build (`PK 2026.12.21`) au lieu de rester bloqués sur `PK 2026.12.15`.

## [2026.12.20] - 2026-12-19

### Added

- Le français apparaît dans **Réglages > Langue** (`Système (Français)` et `Français`) : catalogue `locales/fr` avec le nom de la langue et les libellés principaux des Réglages et de la page Général, en complément de la traduction de Spaces.

## [2026.12.19] - 2026-12-19

### Added

- Traduction française de Spaces via `ui.t` et les catalogues `moonframe/app/locales/{en-US,fr}/worktrees.ftl` : titres, filtres, recherche, groupes, leads, épingles et infobulles s'affichent en français quand la langue système est le français, avec l'anglais en repli.

## [2026.12.18] - 2026-12-19

### Added

- Chaque groupe Spaces accepte plusieurs leads : cliquer l'étoile d'une session l'ajoute aux leads du groupe (en tête, badge `lead`) sans retirer les autres, et un clic sur une étoile pleine la retire ; les anciens leads uniques sont relus automatiquement.

## [2026.12.17] - 2026-12-19

### Changed

- Optimisations performances sans retirer de fonctionnalités : l'état Moonframe n'est reconstruit que lorsqu'il change, les sondages d'arrière-plan sont espacés (charge 5 s, ports 10 s, Details 10 s/30 s, Git 10 s/60 s, icônes Material 30 s, fournisseurs PK 10 s/60 s), les animations sont plafonnées à 20 i/s et le cache d'images du terminal à 128 Mo.

## [2026.12.16] - 2026-12-19

### Added

- Le bouton épingle de chaque groupe Spaces garde le projet visible dans le filtre Today même si aucune de ses sessions n'a été lancée dans la journée ; l'état est mémorisé entre les lancements et ne contourne pas les filtres d'état.

## [2026.12.15] - 2026-12-17

### Changed

- Synchro de `pk/app` sur upstream main `07ffd544` (302 commits, incluant les releases officielles `v20261215.266` et `v20261216.286`) : tous les correctifs et features upstream récents sont dans le build PK tout en conservant toutes les features PK (groupes/Today/recherche/filtres de statut Spaces, volet Details et icône, pastille de taille du projet, graphe de commits et lien GitHub, barre d'état PK, thème/profil créateur PK, profil/état/socket/fichiers isolés PK).
- Le mod Spaces PK est conservé face à la réécriture upstream du header `worktrees`, afin de garder l'interface et les filtres PK.

### Fixed

- Toutes les features PK sont conservées après résolution des conflits de synchro (filtres de statut/Today Spaces, champs `workspace_status_filter` et `project_size` du Stamp, traductions MB, tests).

## [2026.12.14] - 2026-12-17

### Fixed

- L'icône du projet en bas du volet Details se met à jour quand `icon.png` change : le provider `gitcounts` copie désormais l'icône dans le cache d'images sous un nom versionné par son contenu. L'app gardant en mémoire chaque image déjà dessinée sous son chemin, remplacer le fichier au même chemin laissait l'ancienne icône affichée jusqu'au redémarrage ; un nouveau chemin fait charger la nouvelle icône tout de suite.

## [2026.12.13] - 2026-12-15

### Fixed

- Les raccourcis projet précédent/suivant (Cmd+Opt+↑/↓) restent désormais dans le filtre Today de Spaces : quand Today est affiché, ils ne parcourent que les projets d'aujourd'hui au lieu d'en focaliser un autre et de le marquer comme utilisé aujourd'hui. Une recherche continue de parcourir toutes les sessions, donc le périmètre suit la liste affichée.

## [2026.12.12] - 2026-12-15

### Changed

- Synchro de `pk/app` sur upstream main `537f85ba8` (1 821 commits, incluant la stable officielle `20261211.129` et la ligne beta jusqu'à `20261214.249`) : tous les correctifs et features upstream sont dans le build PK (CI sur la branche par défaut dans Details, nouveaux layouts Moonframe, annonces/review/remote-signing, etc.).
- Les apports upstream intégrés au passage : déplacement directionnel des panes (`#1816`), split Details par côté (`#2066`), provider d'icônes Material (désormais natif Rust, sans `material.py`), refactor du store navigateur et nouvel À propos.

### Fixed

- Toutes les features PK sont conservées après la synchro : groupes/Today/recherche/filtres de statut Spaces et pastilles de version PK, icône du projet en bas de Details, onglet Sessions, pastille de taille du projet, graphe de commits et lien GitHub, Details redimensionnable (240–640 px) avec bouton fixe, thème/profil créateur PK, profil/état/socket/fichiers isolés PK, cmd-clic HTML rendu, sonde Edge Light, keep-awake au lancement et clic version PK séparé.
- Le profil Moonframe local ne surcharge plus le provider `material` avec `material.py` : le provider natif de l'app lit directement `~/.config/sheprd-moonframe/material`.

## [2026.12.11] - 2026-12-11

### Fixed

- Un clic sur le numéro de version officielle à droite de la barre indique si l'app est à jour, ou nomme la nouvelle release, au lieu d'ouvrir la page GitHub des releases.

### Added

- La recherche de Spaces parcourt toutes les sessions, pas seulement celles gardées par les filtres Today/statut actifs : un projet hors Today peut être trouvé puis ouvert ; effacer la recherche rétablit le filtre.

## [2026.12.10] - 2026-12-11

### Fixed

- Le volet Details (Files/Git/Sessions) monte à nouveau : le composant `commit-graph` du toolkit manquait après la synchro Moonframe, ce qui faisait échouer tout le panneau. Une copie est désormais embarquée dans les composants de l'app.

## [2026.12.09] - 2026-12-10

### Added

- Une **preview de l'icône du projet** apparaît en bas du volet Details : `icon.png` à la racine du checkout (ou du dépôt/worktree principal quand un worktree lié n'en a pas) est copié dans le cache d'images par le provider `gitcounts`, puis affiché en `contain` sur le fond de la sidebar.

## [2026.12.08] - 2026-12-09

### Added

- Un **cmd-clic** sur une page HTML imprimée dans un terminal (`report.html`) l'ouvre rendue dans le navigateur du système au lieu de montrer le code dans l'éditeur ; les liens URL s'ouvraient déjà au cmd-clic.

## [2026.12.07] - 2026-12-08

### Changed

- Synchro de `pk/app` sur upstream main `580b8278c` (211 commits) : correctifs de release du 8 décembre, Details enrichi, icônes Git, partage, Cloud et durcissements, tout en conservant les mods PK (Details/Sessions, taille de projet, graphe, lien GitHub, Spaces, Today, `used_today`, thème, groupes, panes et barre d'état).

### Fixed

- La fusion du panneau Details conserve l'onglet Sessions, le lien GitHub, le graphe et la pastille de taille tout en reprenant les icônes, couleurs et badges Git de l'amont ; le split Git reste monté entre les onglets.

## [2026.12.06] - 2026-12-08

### Fixed

- Le volet **Details** (Files, Git, Sessions) se redimensionne en faisant glisser son bord intérieur, comme la barre latérale : sa largeur reste entre 240 et 640 px, il garde la taille choisie quand la fenêtre change, et chaque position (gauche ou droite) a son propre séparateur et garde sa largeur, au lieu de rester bloqué à 300 px.

## [2026.12.05] - 2026-12-08

### Changed

- Deuxième synchronisation de `pk/app` sur upstream main `b3dffdd83` (82 commits) : déploiement cloud, démo, téléport, mobile et durcissements de sécurité, tout en conservant les mods PK (barre d'état, Details, Spaces, Today, `used_today`, thème, groupes de projets et panes).

## [2026.12.04] - 2026-12-07

### Changed

- Le compagnon `herdr-core` du bundle est réinstallé depuis la version épinglée par le fork (0.1.22) à chaque mise à jour, au lieu de rester à 0.1.13.

### Fixed

- Les commandes de déplacement de pane (droite, gauche, haut, bas) fonctionnent à nouveau : Herdr refuse un déplacement dans le même onglet, donc chaque direction échange la pane avec sa voisine immédiate et n'apparaît que lorsque cette voisine existe.

## [2026.12.03] - 2026-12-07

### Changed

- Synchronisation du fork `pk/app` sur upstream main `3689ee169` (594 commits) tout en conservant les profils et mods PK : Details, filtres Spaces, bouton Today, suivi `used_today`, versions PK/officielle, thème, groupes de projets et panneaux déplaçables. Les nouveaux correctifs amont (Details, sidebar, statut, releases) sont inclus.

### Fixed

- La pastille PK affiche le CalVer complet `2026.12.03`, sans raccourci en `26.12.3` ; l'app officielle est mise à jour vers `20261205.1` et la barre d'état affiche désormais `Official 20261205.1`.

## [2026.12.02] - 2026-12-07

### Changed

- La barre d'état sépare les deux applications : la pastille PK garde la version du fork (2026.12.02), et le numéro de droite affiche la version officielle de Sheprd installée ainsi que la dernière release connue (20261201.1 → 20261205.1) quand une mise à jour existe. Un clic ouvre les releases officielles.

## [2026.12.01] - 2026-12-07

### Added

- Bouton **Today** dans la barre Spaces : un clic montre les sessions utilisées aujourd'hui, quel que soit leur état.

### Fixed

- La barre d'état et **À propos** affichent la version PK réelle (2026.12.01) au lieu de « dev » ; la pastille PK reste toujours visible.

### Changed

- CalVer de décembre corrigé : les versions publiées depuis le 3 décembre étaient restées en 2026.11, la série repart à 2026.12.01.

## [2026.11.67] - 2026-12-07

### Added

- Spaces retient les sessions mises au premier plan pendant la journée dans `workspace-usage.json`, y compris après un redémarrage de l'app. Le filtre « Today · any status » inclut donc les sessions réellement utilisées, même sans changement d'état d'agent.

## [2026.11.66] - 2026-12-07

### Changed

- Les filtres Spaces séparent les états du travail récent : « Today · any status » montre les sessions travaillées aujourd'hui quel que soit leur état, choisir un état retire Today, ouvrir le panneau n'applique plus la dernière sélection, et le point d'un groupe suit les sessions affichées.

### Fixed

- Un filtre ne garde plus la session focalisée lorsqu'elle ne correspond pas.

## [2026.11.65] - 2026-12-06

### Fixed

- Le volet History du panneau Details garde la hauteur choisie quand on change d'onglet ou de session : le split Git reste monté au lieu d'être recréé à sa taille initiale.

## [2026.11.64] - 2026-12-05

### Fixed

- Le graphe de History retrouve les lignes de branches et les couleurs stables de Moonframe : la surcharge locale simplifiée de `commit-graph`, qui donnait une couleur différente à chaque commit, est retirée.

## [2026.11.63] - 2026-12-04

### Fixed

- Le panneau Details s'ouvre sur le dossier de la session qui l'a déclenché lorsqu'elle n'a pas de dossier local enregistré, au lieu d'afficher « aucun checkout ».

## [2026.11.62] - 2026-12-04

### Changed

- Synchronisation du fork avec upstream main (450 commits) : sessions endormies grisées dans Spaces (#1869), thème PK intégré en amont (#1870), et correctifs fenêtre, iOS et distant de l'amont.
- Le panneau Details reprend l'avertissement de checkout partagé de l'amont et embarque le composant commit-graph qu'il dessine.
- La pastille de version PK s'efface quand le pied de page des quotas affiche ses chiffres ou quand la fenêtre est étroite, pour laisser la place aux contrôles.

## [2026.11.61] - 2026-12-03

### Fixed

- Donner plus de place aux noms de sessions Spaces : suppression de l'espaceur superflu, badge lead placé dans l'en-tête du groupe et nom complet disponible au survol.

## [2026.11.60] - 2026-12-03

### Fixed

- Garder le bouton Details au bord droit de la fenêtre lorsque le volet est à droite, à gauche ou masqué.

## [2026.11.59] - 2026-12-03

### Fixed

- « Restore previous » retrouve bien les réglages d’avant le profil : une seconde application ne remplace plus l’instantané, et l’instantané n’est retiré qu’après une restauration réussie.

## [2026.11.58] - 2026-12-03

### Fixed

- Le profil PK ouvre automatiquement le volet Details ; « Restore previous » rétablit les réglages modifiés et la position précédente du volet.

## [2026.11.57] - 2026-12-03

### Added

- Ajouter dans Labs un profil créateur PK expérimental : un bouton applique les couleurs, la disposition et les indicateurs PK, puis active la fenêtre Moonframe au prochain lancement.

## [2026.11.56] - 2026-12-03

### Added

- Thème **PK** intégré aux réglages : palette MonoCode sombre (#171717, encre #ebebeb, accent bleu #4da3f5), sélectionnable dans Réglages > Thème. Le reste du look PK : layout compact-rounded, icônes de statut Orca, textes à 11 pt.

## [2026.11.55] - 2026-12-03

### Fixed

- Remettre le badge « lead » au bout de la ligne, avant l'étoile : il ne tronque plus le nom de session. L'étoile du lead est pleine et accentuée.

## [2026.11.54] - 2026-12-03

### Changed

- Retirer le badge texte « lead » : le nom de session n'est plus tronqué ; la ligne épinglée et son étoile accentuée suffisent.
- Donner aux devices de vraies en-têtes : bandeau avec icône (laptop/serveur), nom et compteur, séparés par un espace.
- Utiliser un calendrier pour « Work today », l'étoile restant réservée au lead.

## [2026.11.53] - 2026-12-03

### Fixed

- Restaurer la dernière combinaison au clic sur Filtre, avec Working + Blocked proposés au premier usage ; le clic suivant suspend la sélection sans l'oublier.
- Tester les vrais boutons : Work today fonctionne, les filtres Orca tiennent sur une seule ligne avec leurs noms et compteurs en info-bulle, et un lead ne contourne pas le filtre du jour.
- Séparer les groupes par hôte en vue multi-device, conserver les chemins distants et reconnaître la racine `/` ; plis et leads de deux hôtes utilisant le même chemin restent indépendants.
- Inclure les workspaces Working/Blocked dans Work today même sans fiche agent séparée. L'historique du jour reste limité à l'activité observée par l'app.

## [2026.11.52] - 2026-12-02

### Fixed

- Se souvenir de la dernière sélection de filtres : un clic sur le bouton défiltre, le clic suivant restaure la sélection précédente.
- Brancher le filtre « Work today » (le clic ne faisait rien) et afficher tous les filtres sur une seule ligne de puces icônes avec info-bulles.
- Regrouper les sessions par device en vue « All devices » (en-tête par device) ; une session distante se groupe par le dossier parent de son propre chemin, plus « Sans dossier ».

## [2026.11.51] - 2026-12-02

### Fixed

- Marquer l'onglet actif (Files / Git / Sessions) du panneau Details.
- Icône de dossier générique pour les dossiers sans icône thème (fini les ronds concentriques).
- Comptes de lignes en vert/rouge dans Files et Git ; dans Spaces, afficher « +414 −151 » une seule fois (les valeurs arrivent déjà signées) et colorer les ajouts/suppressions.

## [2026.11.50] - 2026-12-02

### Fixed

- Appliquer la couleur par dossier aux en-têtes de groupe Spaces : icône et nom colorés, fond légèrement teinté — la teinte existait mais n'était pas reliée à l'en-tête.

## [2026.11.49] - 2026-12-02

### Added

- Griser les sessions Spaces endormies : aucun commit ni activité depuis sept jours, hors session focalisée ou agent actif.
- Colorer les en-têtes de groupe Spaces avec une teinte stable par dossier.
- Colorer la pastille de poids du projet selon des seuils réglables (gris/vert/jaune/orange/rouge, 100/500/1000/2000 Mo par défaut).

## [2026.11.48] - 2026-12-02

### Added

- Afficher le poids du projet en pastille à côté du nom dans le panneau Details, mesuré en arrière-plan et mis en cache deux minutes.

## [2026.11.47] - 2026-12-02

### Added

- Filtre « Work today » cumulable dans Spaces : ne garde que les sessions ayant travaillé depuis minuit (activité vue ou agent actif), avec compteur.

### Tooling

- Nettoyage automatique des artefacts de build après chaque installation via `patch/clean-builds.sh` (modes `incremental`, `debug`, `all`) ; le release est conservé par défaut et `vendor/target` n'est jamais supprimé.

## [2026.11.46] - 2026-12-02

### Changed

- Compacter la colonne Spaces : en-têtes de groupe de 20 px, lignes de session resserrées avec la branche visible seulement sur la session focalisée, barre d'outils et filtres réduits.

## [2026.11.45] - 2026-12-02

### Fixed

- Une session cliquée pendant un filtre reste visible avec son groupe même si son état change en se focalisant ; la session ouverte est conservée, les autres restent filtrées.

## [2026.11.44] - 2026-12-02

### Added

- Regrouper automatiquement les sessions Spaces par dossier parent, sans création manuelle de groupe.
- Épingler une session comme **lead** du groupe : elle apparaît en tête avec un badge lead, et son état compte dans le statut du groupe.
- Afficher les tags Git en pastilles colorées dans Git → History.
- Remplacer l'onglet Agents par un onglet **Sessions** : sessions enregistrées du dossier avec leur date, y compris les métadonnées locales d'OpenCode.

### Changed

- Les filtres d'état masquent désormais les groupes sans session correspondante ; un pied de liste « N groupes masqués — Tout afficher » permet de les révéler.
- Prototypes de la colonne Spaces (A arborescence, B cartes projet, C hybride) dans `patch/mockups/spaces/` ; la variante C est retenue.

### Fixed

- Le filtre ne laisse plus de groupes vides visibles et les sessions sans dossier restent dans un groupe « Sans dossier ».

## [2026.11.43] - 2026-12-02

### Fixed

- Rétablir le bouton GitHub dans Git → History, lié au remote `origin` du dépôt sélectionné et visible même quand son historique est vide.
- Conserver toutes les lignes de l'en-tête Git (dépôt, Reveal et branche) au-dessus des sections Changes/History.

## [2026.11.42] - 2026-12-02

### Fixed

- Afficher toutes les lignes Spaces : un `table.unpack` suivi d'un autre élément ne conservait que la première ligne (Local ou un groupe), malgré un compteur correct.
- Ajouter une régression vérifiant les noms de 46 sessions locales, groupées ou non, ainsi qu'une session distante dans l'arbre réellement rendu.

## [2026.11.41] - 2026-12-02

### Changed

- La barre Spaces repliée affiche un rail compact : pastille du projet et indicateur d'état de l'agent, plus un bouton pour rouvrir la barre.

## [2026.11.40] - 2026-12-02

### Changed

- Afficher les groupes directement parmi les sessions Spaces ; la création d'un groupe ne bascule plus vers une vue séparée.
- Réunir Nouvelle session, Nouveau groupe, menu, recherche, repli et filtres sur la même barre, avec des icônes seules pour les actions de création.
- Rendre les filtres multi-sélectionnés sur les mêmes lignes Spaces et garder leurs indicateurs tournants et badges.

## [2026.11.39] - 2026-12-02

### Changed

- Afficher les groupes dans la liste Spaces avec les sessions, en gardant les lignes Spaces et leurs indicateurs natifs.
- Réunir Nouvelle session, Nouveau groupe, le menu, la recherche, le repli et les filtres dans la même barre ; les filtres Working/Blocked/Done/Idle/Unknown se cumulent et filtrent la liste en place.

### Fixed

- Remplacer les icônes Moonframe non disponibles de Nouveau groupe et du repli par des glyphes valides ; l'ancien pictogramme d'avertissement empêchait le clic sur Nouveau groupe.

## [2026.11.38] - 2026-12-02

### Changed

- Les états Working, Blocked, Done, Idle et Unknown sont cumulables et filtrent la liste native Spaces, sans recréer ses lignes ni perdre leurs indicateurs.
- Un second clic sur Filtre efface tous les états sélectionnés.

## [2026.11.37] - 2026-12-02

### Changed

- Remplacer les libellés Nouvelle session / Nouveau groupe par des boutons icône uniquement : plus et dossier-plus.

## [2026.11.36] - 2026-12-02

### Fixed

- Le message « No … spaces » d'un filtre d'état sans correspondance s'affichait comme un triangle d'avertissement : `ui.text` n'accepte pas `padding`. Le message est désormais posé dans une rangée paddée, couvert par un test de non-régression.

## [2026.11.35] - 2026-12-02

### Changed

- Conserver la liste native Spaces comme affichage par défaut ; Spaces et Groups restent accessibles depuis la même barre d'outils.
- Placer Nouvelle session, Nouveau groupe et les filtres par état dans la barre Spaces. « All » restaure la liste native complète.

### Fixed

- Ne plus masquer les workspaces au chargement du mod ; le filtre d'état ne s'applique qu'après le choix explicite d'un état.

## [2026.11.34] - 2026-12-01

### Added

- Spaces et Groups réunis dans une seule liste, avec recherche, création de session/groupe et repli global.
- Filtres par état d'agent (Working, Blocked, Done, Idle, Unknown), appliqués aux états des espaces et des agents associés.

### Changed

- Le bouton Details reste dans un emplacement fixe en haut à droite et son pictogramme montre si le panneau est masqué, à droite ou à gauche.

### Fixed

- Le filtre Spaces ne se limite plus aux espaces actifs ou récemment actifs : chaque état peut être sélectionné directement.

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
