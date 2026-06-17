{*
  Madime — Bloc PrettyBlocks "Hero"
  Les variables {$block.states.*} sont injectées par PrettyBlocks d'après la
  config du bloc (cf. block.json). Rendu responsive géré dans .mdm-hero.
*}
<section class="mdm-hero"
         {if $block.states.background_image}style="background-image:url('{$block.states.background_image|escape:'html':'UTF-8'}')"{/if}>
  <div class="mdm-hero__inner container">
    {if $block.states.title}
      <h2 class="mdm-hero__title">{$block.states.title nofilter}</h2>
    {/if}
    {if $block.states.subtitle}
      <p class="mdm-hero__subtitle">{$block.states.subtitle nofilter}</p>
    {/if}
    {if $block.states.cta_label && $block.states.cta_link}
      <a class="btn btn-primary mdm-hero__cta"
         href="{$block.states.cta_link|escape:'html':'UTF-8'}">
        {$block.states.cta_label|escape:'html':'UTF-8'}
      </a>
    {/if}
  </div>
</section>
