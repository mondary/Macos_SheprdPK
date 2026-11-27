# Patches SheprdPK

Base vérifiée : Sheprd **v20261123.1** (`7eafcb138`). Les patches concernent les sources de `vendor/`. Le profil actif de SheprdPK et ses ressources restent dans `patch/sheprd-moonframe/`; `patch/sheprd/` est archivé et n'est jamais lié à l'app officielle.

- `01` : isolation du lancement et du contrôle de SheprdPK.
- `02`–`05` : groupes de projets, dossiers et compteurs Git, panneau Changed, cycle de vie des projets et Finder.
- `06`–`07` : bordure lumineuse et indicateurs Orca.
- `08`–`09` : Multi-Git, Material Icons, panneau Details mobile et barre d’état.
- `10`–`11` : À propos, vérification des releases et raccordement des points d’entrée partagés.

```sh
python3 patch/features.py check
python3 patch/features.py trial --base v20261123.1 --feature 02-project-groups.patch
python3 patch/features.py trial --base <nouveau-tag>
```

`trial` utilise un index temporaire : il indique le premier patch qui ne s’applique pas, sans changer le checkout. `check` vérifie que la série reconstitue **exactement** les sources PK, y compris les fichiers ajoutés suivis. `export` régénère la série après modification des sources suivies de `vendor/` (ajouter les nouveaux fichiers à l’index de `vendor/` avant l’export).

Pour porter une release, utiliser un worktree propre sur le nouveau tag et appliquer les fichiers de `features/series` dans l’ordre avec `git apply --index`. Corriger et tester chaque fonctionnalité avant de poursuivre. Pour un PR, partir du tag amont, appliquer le patch de la fonctionnalité et reprendre ses raccordements nécessaires dans `11-shared-integration.patch`. Les fichiers sont applicables séparément sur la base épinglée ; les fonctionnalités qui partagent du code Rust ou Luau peuvent nécessiter ces raccordements pour compiler ou fonctionner.

Avant l’installation, contrôler les groupes et leur repli à gauche, les quotas et le menu de version dans la barre du bas, ainsi que le cycle de Details, les icônes et la sélection de plusieurs dépôts. Les tests de rejeu et de compilation ne remplacent pas ces vérifications visuelles.
