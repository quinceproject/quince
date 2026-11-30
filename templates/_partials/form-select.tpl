{**
 * Quince: lista rozwijana w formularzu (kraj, województwo i każde pole typu
 * `select` z formularzy rdzenia).
 *
 * Wygląda i działa jak sortowanie na listingu (`catalog/_partials/sort-orders.tpl`):
 * przycisk w kształcie pola i lista motywu. Natywna lista przeglądarki wygląda
 * inaczej w każdej przeglądarce i nie da się jej podpiąć pod tokeny.
 *
 * Prawdziwy `<select>` zostaje w środku, schowany: to on idzie z formularzem
 * i na nim działa rdzeń (`.js-country`: po zmianie kraju przeładowuje pola
 * adresu). Wybór z listy wpisuje wartość do niego i wywołuje `change`
 * (`assets/js/islands/select.js`). Bez JavaScriptu lista się nie otworzy,
 * więc pole kraju przestałoby działać; formularza adresu i tak nie da się
 * bez niego wysłać, bo rdzeń składa kasę skryptem.
 *
 * Parametry: field (pole formularza), qSelectClass (dodatkowa klasa selecta).
 *}
{assign var=qWybrana value=''}
{foreach from=$field.availableValues item="label" key="value"}
  {if $value eq $field.value}{assign var=qWybrana value=$label}{/if}
{/foreach}
<div class="q-select" data-q-select>
  <select
    class="form-select visually-hidden{if !empty($qSelectClass)} {$qSelectClass}{/if}"
    name="{$field.name}"
    id="field-{$field.name}"
    tabindex="-1"
    aria-hidden="true"
    data-q-select-native
    {if $field.required}required{/if}
  >
    <option value disabled{if $qWybrana === ''} selected{/if}>{l s='-- please choose --' d='Shop.Forms.Labels'}</option>
    {foreach from=$field.availableValues item="label" key="value"}
      <option value="{$value}" {if $value eq $field.value} selected {/if}>{$label}</option>
    {/foreach}
  </select>

  <button class="q-select__button" type="button" id="field-{$field.name}-button" data-q-select-button
          aria-expanded="false" aria-haspopup="listbox">
    {capture assign='qNapis'}{if $qWybrana !== ''}{$qWybrana}{else}{l s='-- please choose --' d='Shop.Forms.Labels'}{/if}{/capture}
    <span data-q-select-label title="{$qNapis|escape:'html':'UTF-8'}">{$qNapis}</span>
    <svg class="q-select__chev" width="12" height="12" viewBox="0 0 16 16" fill="none"
         stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"
         aria-hidden="true"><path d="m4 6 4 4 4-4"/></svg>
  </button>

  <div class="q-dropdown q-dropdown--attached q-dropdown--scroll" role="listbox"
       aria-labelledby="field-{$field.name}-button" data-q-select-list hidden>
    {foreach from=$field.availableValues item="label" key="value"}
      <button class="q-dropdown__option" type="button" role="option"
              data-q-select-option data-value="{$value|escape:'html':'UTF-8'}"
              aria-selected="{if $value eq $field.value}true{else}false{/if}">{$label}</button>
    {/foreach}
  </div>
</div>
