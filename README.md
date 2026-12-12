# Configuration Neovim

Configuration personnelle pour Neovim `0.13+`, gérée avec le gestionnaire de plugins intégré `vim.pack`.

- `Leader` et `localLeader` : `Espace`.
- Dans les tables, `<Leader>` correspond donc à `Espace`.
- Modes : `n` normal, `i` insertion, `v` visuel/select, `x` visuel uniquement, `s` sélection, `o` opérateur en attente, `t` terminal.
- Les mappings marqués « buffer local » ne sont actifs que dans le buffer concerné (LSP, Git, Markdown, explorateur, etc.).

## Préfixes principaux

| Préfixe | Usage |
| --- | --- |
| `<Leader>a` | Harpoon |
| `<Leader>c` | Terminal |
| `<Leader>d` | Débogage / buffers |
| `<Leader>e` | Explorateur de fichiers |
| `<Leader>f` | Formatage |
| `<Leader>g` | Git |
| `<Leader>h1`…`h6` | Titres Markdown |
| `<Leader>l` | LSP |
| `<Leader>m` | Formatage de plage |
| `<Leader>p` | Recherche / fichiers |
| `<Leader>r` | Renommage / redémarrage |
| `<Leader>s` | Splits / recherche-remplacement |
| `<Leader>t` | Onglets / thème |
| `<Leader>u` | UndoTree |
| `<Leader>v` | Code actions / aide |
| `<Leader>w` | Worktrees Git |
| `<Leader>x` | Trouble / Emmet |
| `<Leader>y` | Copie de chemin |
| `<Leader>?` | Keymaps du buffer |

## Général

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `<Leader><Leader>` | `n` | Recharge (`:source`) le fichier courant |
| `J` / `K` | `v` | Déplace la sélection d'une ligne vers le bas / le haut |
| `J` | `n` | Joint la ligne suivante sans déplacer le curseur |
| `<C-d>` / `<C-u>` | `n` | Défile d'une demi-page en gardant le curseur centré |
| `n` / `N` | `n` | Recherche suivante / précédente, résultat centré |
| `<` / `>` | `v` | Indente en conservant la sélection |
| `<Leader>P` | `x` | Colle sans écraser le registre |
| `p` | `v` | Colle sans écraser le registre |
| `<Leader>Y` | `n` | Copie la ligne dans le presse-papier système |
| `<Leader>dd` | `n`, `v` | Supprime sans yanker |
| `x` | `n` | Supprime le caractère sans écraser le registre |
| `<C-c>` | `i` | Quitte le mode insertion |
| `<C-c>` | `n` | Efface le surlignage de recherche |
| `Q` | `n` | Désactivé (`<nop>`) |
| `<Leader>sr` | `n` | Remplace le mot sous le curseur dans tout le fichier |
| `<C-f>` | `n` | Ouvre `tmux-sessionizer` |
| `<Leader>X` | `n` | Rend le fichier courant exécutable (`chmod +x`) |
| `<Leader>yp` | `n` | Copie le chemin du fichier courant |
| `<Leader>f` | `n` | Formate le buffer (conform, repli sur le LSP) |
| `<Leader>mp` | `n`, `v` | Formate le fichier entier ou la sélection (conform) |

## Onglets et fenêtres

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `<Leader>to` | `n` | Ouvre un nouvel onglet |
| `<Leader>tx` | `n` | Ferme l'onglet courant |
| `<Leader>tn` | `n` | Onglet suivant |
| `<Leader>tp` | `n` | Onglet précédent |
| `<Leader>tf` | `n` | Ouvre le fichier courant dans un nouvel onglet |
| `<Leader>sv` | `n` | Split vertical |
| `<Leader>sh` | `n` | Split horizontal |
| `<Leader>se` | `n` | Égalise la taille des splits |
| `<Leader>sx` | `n` | Ferme le split courant |

## Fichiers et recherche

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `<Leader>pf` | `n` | Ouvre le sélecteur de fichiers (fff) |
| `<Leader>pgf` | `n` | Cherche les fichiers à la racine Git |
| `<Leader>pF` | `n` | Cherche les fichiers dans le dossier de config Neovim |
| `<Leader>pc` | `n` | Cherche un fichier de config (dossier `lua/` de la config) |
| `<Leader>ps` | `n` | Grep dans le projet (Snacks picker) |
| `<Leader>pws` | `n`, `x` | Cherche le mot sous le curseur ou la sélection visuelle |
| `<Leader>pk` | `n` | Recherche dans les keymaps |
| `<Leader>pt` | `n` | Tous les commentaires TODO |
| `<Leader>pT` | `n` | TODO principaux (`TODO`, `FORGETNOT`, `FIXME`) |
| `<Leader>pr` | `n` | Fichiers récents (Telescope) |
| `<Leader>pWs` | `n` | Cherche les mots connectés sous le curseur (Telescope) |
| `<Leader>vh` | `n` | Parcourt les pages d'aide |
| `<Leader>?` | `n` | Affiche les keymaps buffer-local (which-key) |
| `-` | `n` | Ouvre le dossier parent avec Oil |
| `<Leader>-` | `n` | Ouvre le dossier parent dans un flottant Oil |
| `<Leader>ee` | `n` | Ouvre/ferme l'explorateur mini.files |
| `<Leader>ef` | `n` | Ouvre mini.files sur le fichier courant |
| `<CR>` | `n` | mini.files : entre dans le dossier/fichier |
| `L` | `n` | mini.files : entre dans le dossier/fichier |
| `-` | `n` | mini.files : remonte au dossier parent |
| `H` | `n` | mini.files : remonte au dossier parent |

> Les touches `mini.files` ci-dessus ne sont actives que dans le buffer de l'explorateur.

## LSP et diagnostics

Mappings buffer-local, disponibles dans les buffers attachés à un client LSP.

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `gR` | `n` | Références LSP (Telescope) |
| `gD` | `n` | Aller à la déclaration |
| `gd` | `n` | Définitions LSP (Telescope) |
| `gi` | `n` | Implémentations LSP (Telescope) |
| `gt` | `n` | Définitions de type LSP (Telescope) |
| `<Leader>vca` | `n`, `v` | Affiche les code actions disponibles |
| `<Leader>rn` | `n` | Renommage intelligent |
| `<Leader>lD` | `n` | Diagnostics du buffer (Telescope) |
| `<Leader>ld` | `n` | Diagnostics de la ligne |
| `K` | `n` | Documentation / hover |
| `<Leader>rs` | `n` | Redémarre le LSP |
| `<C-h>` | `i` | Aide à la signature |
| `<Leader>lx` | `n` | Active/désactive le texte virtuel LSP |
| `<Leader>ll` | `n` | Change le mode d'affichage des diagnostics |
| `<Leader>lt` | `n` | Lance le linting du fichier courant |

## Trouble (diagnostics, quickfix, todos)

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `<Leader>xw` | `n` | Diagnostics du workspace |
| `<Leader>xd` | `n` | Diagnostics du document |
| `<Leader>xq` | `n` | Liste quickfix |
| `<Leader>xl` | `n` | Liste de localisation |
| `<Leader>xt` | `n` | Tous les TODO |

## Complétion (nvim-cmp, mode insertion)

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `<C-e>` | `i` | Annule la complétion |
| `<C-d>` | `i`, `s` | Ferme la documentation |
| `<C-f>` / `<C-b>` | `i` | Fait défiler la documentation vers le bas / le haut |
| `<C-j>` / `<C-n>` | `i` | Élément suivant |
| `<C-k>` / `<C-p>` | `i` | Élément précédent |
| `<Down>` / `<Up>` | `i` | Élément suivant / précédent |
| `<C-y>` | `i`, `s` | Confirme l'élément sélectionné |
| `<CR>` | `i`, `s` | Confirme l'élément sélectionné |
| `<S-Tab>` | `i`, `s` | Élément précédent, retour de snippet ou backspace intelligent |
| `<Tab>` | `i`, `s` | Accepte l'unique proposition, élément suivant, snippet, tabulation intelligente ou déclenche la complétion |

## Git

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `<Leader>gg` | `n` | Ouvre Fugitive dans un onglet plein écran |
| `<Leader>gbr` | `n` | Change de branche Git (Snacks picker) |
| `<Leader>gl` | `n` | Lazygit Logs |
| `<Leader>lg` | `n` | Lazygit |
| `<Leader>wl` | `n` | Liste les worktrees Git |
| `<Leader>wc` | `n` | Crée une branche dans un worktree Git |
| `]h` / `[h` | `n` | Hunk suivant / précédent (gitsigns) |
| `<Leader>gs` | `n`, `v` | Stage le hunk (ou la sélection) |
| `<Leader>gr` | `n`, `v` | Reset le hunk (ou la sélection) |
| `<Leader>gS` | `n` | Stage le buffer |
| `<Leader>gR` | `n` | Reset le buffer |
| `<Leader>gu` | `n` | Annule le stage du hunk |
| `<Leader>gp` | `n` | Prévisualise le hunk |
| `<Leader>gbl` | `n` | Blame de la ligne |
| `<Leader>gB` | `n` | Active/désactive le blame de ligne |
| `<Leader>gd` | `n` | Diff du fichier courant |
| `<Leader>gD` | `n` | Diff du fichier courant contre `~` |
| `ih` | `o`, `x` | Sélectionne le hunk (gitsigns) |
| `<Leader>P` | `n` | Fugitive : `git push` |
| `<Leader>p` | `n` | Fugitive : `git pull --rebase` |
| `<Leader>tu` | `n` | Fugitive : `git push -u origin` |

> Les mappings gitsigns sont buffer-local ; les trois derniers mappings `<Leader>` sont buffer-local dans le buffer Fugitive.

## Débogage

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `<Leader>db` | `n` | Active/désactive un point d'arrêt |
| `<Leader>dc` | `n` | Continue l'exécution |

## Terminal et tmux

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `<Esc><Esc>` | `t` | Quitte le mode terminal |
| `<Leader>c/` | `n`, `t` | Ouvre/ferme le terminal flottant |
| `<C-h>` / `<C-j>` / `<C-k>` / `<C-l>` | `n` | Navigue vers la fenêtre tmux/Neovim à gauche / bas / haut / droite |

## Édition et texte

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `gcc` | `n` | Commente/décommente la ligne |
| `gbc` | `n` | Commente/décommente en bloc |
| `gc` | `n`, `v` | Opérateur de commentaire ligne |
| `gb` | `n`, `v` | Opérateur de commentaire bloc |
| `sa` | `n`, `v` | mini.surround : ajoute un surround |
| `ds` | `n`, `v` | mini.surround : supprime un surround |
| `ca` | `n`, `v` | mini.surround : remplace un surround |
| `sf` / `sF` | `n`, `v` | mini.surround : cherche un surround à droite / à gauche |
| `sh` | `n`, `v` | mini.surround : surligne les surrounds |
| `sn` | `n`, `v` | mini.surround : met à jour le nombre de lignes |
| `sj` | `n`, `x` | mini.splitjoin : joint les arguments |
| `sk` | `n`, `x` | mini.splitjoin : découpe les arguments |
| `<Leader>cw` | `n` | Supprime les espaces en fin de ligne |
| `zR` / `zM` | `n` | Ouvre / ferme tous les replis (nvim-ufo) |
| `]t` / `[t` | `n` | TODO suivant / précédent |
| `<Leader>xe` | `n`, `v` | Emmet : enveloppe avec une abréviation |
| `<Leader>u` | `n` | Ouvre/ferme UndoTree |
| `<Leader>sm` | `n` | Maximise/minimise le split courant |
| `<Leader>pi` | `n` | Colle une image depuis le presse-papier |
| `<Leader>rN` | `n` | Renomme le fichier courant |
| `<Leader>dB` | `n` | Supprime ou ferme le buffer (avec confirmation) |
| `<Leader>th` | `n` | Sélecteur de thème (Snacks) |
| `<Leader>tS` | `n` | Sélecteur de thème avec persistance (Telescope) |

> mini.surround génère aussi des variantes suffixées avec `l` / `n` (par exemple `sfl`, `sfn`).

## Harpoon

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `<Leader>a` | `n` | Ajoute le fichier courant à Harpoon |
| `<C-e>` | `n` | Ouvre/ferme le menu rapide Harpoon |
| `<C-y>` | `n` | Sélectionne le fichier Harpoon 1 |
| `<C-i>` | `n` | Sélectionne le fichier Harpoon 2 |
| `<C-n>` | `n` | Sélectionne le fichier Harpoon 3 |
| `<C-s>` | `n` | Sélectionne le fichier Harpoon 4 |
| `<C-S-P>` | `n` | Fichier Harpoon précédent |
| `<C-S-N>` | `n` | Fichier Harpoon suivant |

## Markdown (buffer local)

| Touche(s) | Mode | Action |
| --- | --- | --- |
| `tn` / `tb` / `tc` / `tt` / `tl` | `n` | Transforme la ligne courante en liste numérotée / à puces / à cases / en tâche / liste intelligente |
| `tn` / `tb` / `tc` / `tt` / `tl` | `v` | Applique la même transformation à la sélection |
| `<Leader>tc` | `n` | Marque toutes les tâches comme faites |
| `<Leader>tu` | `n` | Marque toutes les tâches comme non faites |
| `<Leader>h1` … `<Leader>h6` | `n` | Bascule la ligne courante en titre de niveau 1 à 6 |
