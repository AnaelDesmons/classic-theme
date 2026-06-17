# Madime — Ressources de design (à fournir)

Pour intégrer la maquette **fidèlement**, dépose ici les exports issus de Figma.
Sans ces éléments, l'intégration visuelle ne peut pas être faite au pixel.

## 1. Exports d'écrans (PNG ou JPG, @2x si possible)

Nommage conseillé : `desktop-<page>.png` et `mobile-<page>.png`.

- [ ] `home`            — page d'accueil
- [ ] `category`        — listing catégorie + filtres
- [ ] `product`         — fiche produit
- [ ] `cart`            — panier
- [ ] `checkout`        — tunnel de commande
- [ ] `account`         — compte client
- [ ] `cms`             — page CMS / contenu
- [ ] `header-footer`   — header, méga-menu, footer

## 2. Design tokens

À reporter dans `_dev/scss/_tokens.scss` :

- **Couleurs** : tous les hex (marque, neutres, états)
- **Typographie** : familles + graisses + tailles (h1…h6, corps, petits textes)
- **Espacements** : l'échelle utilisée
- **Rayons / ombres**
- **Breakpoints** responsive

## 3. Assets exportés

- Logo (SVG de préférence), favicon
- Icônes spécifiques (SVG)
- Images / illustrations de fond

> Astuce : le **Dev Mode** de Figma donne directement tailles, marges et hex,
> ce qui accélère beaucoup l'intégration.
