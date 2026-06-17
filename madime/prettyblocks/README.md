# Madime — Blocs PrettyBlocks

Ce dossier contient les **blocs personnalisés** du thème Madime, destinés au
page builder [PrettyBlocks](https://github.com/prestarocket-agency/prettyblocks)
(module tiers à installer sur la boutique).

## Principe

PrettyBlocks permet au marchand de **composer ses pages en glisser-déposer** et
d'éditer le contenu des blocs (textes, images, liens) sans toucher au code.
Chaque bloc Madime est défini par :

- un **template Smarty** (`*.tpl`) — le rendu HTML, stylé via les classes
  `.mdm-*` du SCSS (`madime/_dev/scss/components/_home.scss`) ;
- un **`block.json`** — le contrat du bloc (code, onglet, champs éditables).

## Enregistrement des blocs

PrettyBlocks découvre les blocs via le hook `actionRegisterBlock`. Deux options :

1. **Module compagnon** (recommandé pour la maintenance) : un petit module
   `madimeblocks` qui implémente `hookActionRegisterBlock()` et renvoie les
   blocs décrits ici, en pointant `templates` vers ces `.tpl`.
2. **Intégration thème** : déclarer les blocs depuis le thème si l'on préfère
   éviter un module dédié.

> Le format de `block.json` ci-présent est une **convention de scaffold** :
> il sera mappé 1:1 vers le tableau PHP attendu par `actionRegisterBlock`
> au moment de l'implémentation (champs `name`, `description`, `code`, `tab`,
> `templates`, `config.fields` / `config.repeater`).

## Blocs fournis (scaffold)

| Code                    | Rôle                                   | Statut      |
|-------------------------|----------------------------------------|-------------|
| `madime_hero`           | Bannière d'accueil (image+titre+CTA)   | Scaffold    |
| `madime_category_grid`  | Grille de catégories (repeater)        | Scaffold    |

## À faire (dépend de la maquette Figma + d'un PrestaShop de test)

- [ ] Caler le HTML/champs sur les maquettes réelles
- [ ] Créer le module compagnon `madimeblocks` (hook `actionRegisterBlock`)
- [ ] Ajouter les blocs restants (slider, mise en avant produits, bandeau
      réassurance, newsletter, éditorial…)
- [ ] Tester le rendu et l'édition dans l'éditeur PrettyBlocks
