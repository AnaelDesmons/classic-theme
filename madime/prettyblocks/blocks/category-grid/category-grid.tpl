{*
  Madime — Bloc PrettyBlocks "Grille de catégories"
  {$block.repeater.items} est un repeater PrettyBlocks (liste d'éléments
  éditables). Chaque item expose image, label et link.
*}
<section class="mdm-category-grid container">
  {foreach from=$block.repeater.items item=item}
    <a class="mdm-category-grid__item"
       href="{$item.link|escape:'html':'UTF-8'}">
      {if $item.image}
        <img src="{$item.image|escape:'html':'UTF-8'}"
             alt="{$item.label|escape:'html':'UTF-8'}" loading="lazy">
      {/if}
      <span class="mdm-category-grid__label">{$item.label|escape:'html':'UTF-8'}</span>
    </a>
  {/foreach}
</section>
