# SheprdPK

Version **2026.12.20** · [English](README_en.md) · [Changelog](CHANGELOG.md)

SheprdPK : le client [Sheprd](https://github.com/sheprd-labs/sheprd) et les profils locaux qui l'accompagnent. Le dépôt réunit les deux : le code du fork en submodule, les fichiers de configuration et les scripts à côté.

| Dossier | Rôle |
| --- | --- |
| `vendor/` | Source de Sheprd, submodule vers le fork [mondary/sheprd](https://github.com/mondary/sheprd) — modifications du fork et PR amont |
| `patch/` | Profils locaux, surcharges d'interface, liens de configuration et mise à jour de l'app |

## Installer

```sh
git clone --recurse-submodules https://github.com/mondary/Macos_SheprdPK
cd Macos_SheprdPK
./patch/link-configs.sh
```

## Profils locaux

| Modifier ici | Chemin lu par Sheprd |
| --- | --- |
| `patch/sheprd/` | Ancien profil conservé ; non installé dans Sheprd officiel |
| `patch/sheprd-moonframe/` | `${XDG_CONFIG_HOME:-$HOME/.config}/sheprd-moonframe` |
| `patch/.local/config-gpui.local.toml` | `${XDG_CONFIG_HOME:-$HOME/.config}/herdr/config-gpui-pk.local.toml` |

`./patch/link-configs.sh` installe les liens PK sans écraser les fichiers existants. Il archive les anciens liens qui injectaient le profil PK dans Sheprd officiel. Les deux apps gardent des profils Moonframe, préférences, fenêtres et fichiers d'onglets distincts ; elles peuvent rester ouvertes ensemble.

Le TOML local contient des identifiants et reste hors Git. Les ressources installées du Material Icon Theme (`material/icons/`, `material/png/`, `material/material-icons.json`) restent également hors Git : les recopier depuis l'installation existante pour retrouver les icônes sur une autre machine.

## L'application

Dans **Réglages → Labs → Creator profiles**, « Apply PK » applique le thème, la disposition compacte et les indicateurs Orca, et ouvre Details. Si nécessaire, relancer l'app active sa fenêtre Moonframe Spaces/Details. « Restore previous » rétablit les réglages et la position Details enregistrés avant la première application ; les autres préférences, appareils et identifiants sont conservés.

Les filtres Spaces séparent deux choix : les états Working, Blocked, Done, Idle et Unknown se cumulent, tandis que « Today · any status » montre les sessions utilisées aujourd'hui quel que soit leur état. Choisir un état retire Today, et inversement ; « All » efface les deux et ouvrir le panneau n'applique rien. Le point d'un groupe reflète les sessions affichées. En vue multi-device, chaque hôte garde sa section et ses dossiers distants, y compris `/`.

La barre **Spaces** regroupe automatiquement les sessions par dossier parent, sans créer de groupe à la main. Les libellés de Spaces sont localisés en français et en anglais (catalogues `locales/{fr,en-US}/worktrees.ftl`) selon la langue système ; le français est aussi sélectionnable dans **Réglages > Langue** avec les libellés principaux des Réglages et de la page Général. Chaque groupe peut avoir plusieurs **leads** : clique l'étoile d'une session pour l'ajouter aux leads du groupe, qui restent en tête ; son étoile devient pleine et le badge lead apparaît dans l'en-tête du groupe. Cliquer une étoile pleine retire cette session des leads. L'épingle de l'en-tête d'un groupe garde son projet visible dans Today même si aucune de ses sessions n'a été lancée dans la journée ; elle est mémorisée entre les lancements et ne contourne pas les filtres d'état. Les filtres d'état Working, Blocked, Done, Idle et Unknown se cumulent et masquent les groupes sans session correspondante ; « Tout afficher » les révèle. La recherche filtre sessions et groupes, et la barre repliée garde les pastilles de projet avec leur état. Une session laissée sans activité depuis une semaine s’atténue automatiquement, sans disparaître. Dans le panneau droit, **Git → Repositories** permet de choisir un dépôt local dans un dossier parent et de voir sa branche, ses modifications et ses derniers commits ; **Sessions** liste les sessions enregistrées du dossier avec leur date, et les tags Git apparaissent en pastilles colorées dans History. Quand le terminal a le focus, Tab et Maj+Tab sont transmis à OpenCode ou au programme actif.

En bas de la fenêtre, la barre affiche les quotas disponibles des fournisseurs et les ressources détectées de la machine. Les rafraîchissements d'arrière-plan sont espacés (charge 5 s, ports 10 s, Details 10 s/30 s, Git 10 s/60 s) et les animations plafonnées à 20 i/s pour réduire CPU et GPU sans changer les fonctionnalités. La tasse fumante indique que la veille est suspendue. Clique sur le numéro de version pour afficher À propos ou rechercher des mises à jour. La build locale peut consulter les versions officielles sans les installer. Le bouton **Details** reste en haut à droite ; son icône indique le panneau masqué, à droite des onglets ou à gauche entre les workspaces et les onglets. Le clic fait défiler ces trois états, conservés au prochain lancement. Le bord intérieur du volet se fait glisser pour l'élargir ou le réduire, comme la barre latérale.

Dans **Git → History**, le bouton **GitHub** ouvre le dépôt sélectionné à partir de son remote `origin` GitHub, configuré en HTTPS ou SSH.

## Mettre à jour SheprdPK sur ce Mac

Les [patches par fonctionnalité](patch/FEATURES.md) se vérifient sur la base amont avant de construire. Pour une nouvelle release, tester les patches un par un et contrôler l’interface PK avant de remplacer le bundle.

Depuis `vendor/target/pk-app/` (checkout `pk/app`), compiler l’app et ses compagnons :

```sh
cargo build --locked --release -p sheprd-gpui -p sheprd-acp -p sheprd-remote-control -p sheprd-automate --features sheprd-gpui/moonframe
target=$(rustc --print host-tuple)
python3 scripts/release/fetch-herdr-core.py "$target" target/release
nearby=$(bash scripts/release/build-nearby.sh "$target")
../../../patch/update-app.sh target/release/sheprd "$nearby"
```

Le script met à jour `~/Applications/SheprdPK.app`, conserve une copie de l'ancienne version et relance l'app et son service distant sans fermer les terminaux. Il lance ensuite `patch/clean-builds.sh` pour libérer les artefacts de build (environ 6 Go d'incrémental) ; `debug` supprime tous les artefacts dev en gardant le release, `all` supprime aussi le release. Ne jamais lancer `cargo clean` depuis `vendor/` : `vendor/target` contient aussi les checkouts `pk-app` et `pr-*`.

Soutenir ce projet sur [Ko-fi](https://ko-fi.com/pouark).
