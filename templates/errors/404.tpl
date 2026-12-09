{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}
{extends file='page.tpl'}

{block name='breadcrumb'}{/block}

{* Bez komunikatów rdzenia. Kontroler, który oddaje 404, dokłada swój
   („Ta kategoria nie jest już dostępna”, „Ten produkt nie jest już
   dostępny”), a strona mówi to samo. Do tego rdzeń dopasowuje ucięty adres
   produktu jako kategorię, więc komunikat bywa wprost mylący. *}
{block name='notifications'}{/block}

{block name='container_class'}container container--limited-md text-center{/block}

{block name='page_header_container'}
  {block name='page_title'}
    <p class="q-cms-notfound-code">{l s='404' d='Shop.Theme.Catalog'}</p>
  {/block}
{/block}

{capture assign="errorContent"}
  <h1 class="q-listing__empty-title">{$page.title}</h1>

  <p class="q-listing__empty-text">
    {l
      s='If this is a recurring problem, please [1]contact us[/1].'
      d='Shop.Theme.Catalog'
      sprintf=[
        '[1]' => '<a href="'|cat:{$urls.pages.contact|escape:'htmlall'}|cat:'">',
        '[/1]' => '</a>'
      ]
    }
  </p>
{/capture}

{block name='page_content_container'}
  {include file='errors/not-found.tpl' errorContent=$errorContent}
{/block}
