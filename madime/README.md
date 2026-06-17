# Thème Madime (PrestaShop)

Thème **enfant de Classic** pour PrestaShop 9.x, pensé pour être piloté au
maximum via le page builder **PrettyBlocks**. L'objectif : un thème propre,
responsive et facilement éditable par le marchand.

> ⚠️ **État actuel : scaffold technique.** L'ossature (structure, pipeline,
> tokens, architecture PrettyBlocks) est en place. L'**intégration visuelle**
> de la maquette Figma « Madime » reste à faire : elle nécessite les exports
> Figma (voir `design/README.md`) et un PrestaShop de test pour valider le rendu.

## Pourquoi un thème enfant ?

- On **n'écrase pas** Classic : seuls les écarts sont surchargés.
- On **conserve les mises à jour** du thème parent.
- `config/theme.yml` déclare `parent: classic` + `use_parent_assets: true`,
  puis charge par-dessus `assets/css/madime.css` et `assets/js/madime.js`.

## Structure

```
madime/
├── config/theme.yml         # déclaration du thème enfant + assets
├── assets/                  # livrables chargés par PrestaShop (CSS/JS/img)
│   ├── css/madime.css       # build de _dev/scss (ne pas éditer à la main)
│   └── js/madime.js
├── _dev/                    # sources
│   ├── package.json         # scripts build/watch/lint (sass)
│   ├── scss/                # tokens, mixins, base, composants
│   └── js/
├── prettyblocks/            # blocs custom du page builder (voir son README)
├── templates/               # surcharges Smarty (vide tant que non nécessaire)
├── modules/                 # surcharges de templates de modules
└── design/                  # exports Figma à fournir (voir son README)
```

## Développement

Prérequis : Node ≥ 18.

```bash
cd madime/_dev
npm install
npm run watch     # recompile le SCSS pendant le dev
npm run build     # build minifié de production -> ../assets/css/madime.css
npm run lint      # stylelint
```

Les **design tokens** (couleurs, typo, espacements, breakpoints) sont
centralisés dans `_dev/scss/_tokens.scss`. Ce sont aujourd'hui des
**placeholders** alignés sur Classic, à remplacer par les valeurs Figma.

## Déploiement sur la boutique

1. Copier le dossier `madime/` dans `themes/madime/` de la boutique
   (le thème `classic` doit être présent dans `themes/classic/`).
2. Installer / activer le module **PrettyBlocks**.
3. Activer le thème **Madime** dans BO > Apparence > Thème.
4. Implémenter le module compagnon des blocs (`prettyblocks/README.md`).

## Reste à faire (intégration)

- [ ] Reporter les tokens Figma dans `_dev/scss/_tokens.scss`
- [ ] Intégrer header / méga-menu / footer
- [ ] Home + blocs PrettyBlocks (hero, grille, mises en avant, newsletter…)
- [ ] Listing catégorie + filtres, fiche produit
- [ ] Panier + tunnel de commande, compte client, pages CMS
- [ ] QA responsive (mobile/tablette/desktop) + cross-browser
