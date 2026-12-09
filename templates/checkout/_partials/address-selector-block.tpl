{**
 * Quince: wybór zapisanego adresu w kasie krokowej.
 *
 * Makieta: quince/makiety/kasa.html (wariant krokowy, klient zalogowany),
 * funkcja `addrCard`: karta `q-wybor__poz` z krążkiem, nazwą adresu, wierszem
 * „firma, NIP · imię nazwisko”, wierszem „ulica, kod miasto · tel.” i „Edytuj”
 * przy prawej krawędzi. W motywie te same reguły pod nazwą `q-option`
 * (assets/css/components/checkout.css); zaznaczoną kartę styl rozpoznaje po
 * zaznaczonym polu (`:has()`).
 *
 * Zostają zaczepy rdzenia (core.js, `checkout.addresses`):
 * - `js-address-item` i `selected`: rdzeń przestawia `selected` przy zmianie;
 * - identyfikator `id-address-delivery-address-{id}` i link `a.edit-address`:
 *   po nich rdzeń oznacza adres niekompletny;
 * - pole w `#delivery-addresses` / `.js-address-selector`.
 *
 * Usuwania adresu w makiecie kasy nie ma: adresy usuwa się na koncie klienta.
 *}
{block name='address_selector_blocks'}
  <div class="q-option">
    {foreach $addresses as $address}
      <label id="{$name|classname}-address-{$address.id}" class="q-option__item js-address-item{if $address.id == $selected} selected{/if}" for="{$name|classname}-{$address.id}" data-id-address="{$address.id}">
        <input
          type="radio"
          class="q-choice__input"
          id="{$name|classname}-{$address.id}"
          name="{$name}"
          value="{$address.id}"
          {if $address.id == $selected}checked{/if}
          aria-describedby="address-{$address.id}"
        >

        <span class="q-option__content" id="address-{$address.id}">
          <b class="q-option__name">{$address.alias}</b>
          <small class="q-option__description">{if $address.company}{$address.company}{if $address.vat_number}, {l s='VAT ID %vat%' sprintf=['%vat%' => $address.vat_number] d='Shop.Theme.Checkout'}{/if} · {/if}{$address.firstname} {$address.lastname}</small>
          <small>{$address.address1}{if $address.address2}, {$address.address2}{/if}, {$address.postcode} {$address.city}{if $address.phone} · {l s='tel. %phone%' sprintf=['%phone%' => $address.phone] d='Shop.Theme.Checkout'}{/if}</small>
        </span>

        {block name='address_block_item_actions'}
          {if $interactive}
            <a
              class="q-linkbtn edit-address"
              data-link-action="edit-address"
              href="{url entity='order' params=['id_address' => $address.id, 'editAddress' => $type, 'token' => $token]}"
              aria-label="{l s='Edit address: %addressAlias%' sprintf=['%addressAlias%' => $address.alias|lower] d='Shop.Theme.Actions'}"
            >{l s='Edit' d='Shop.Theme.Actions'}</a>
          {/if}
        {/block}
      </label>
    {/foreach}
  </div>

  {if $interactive}
    <div class="d-none">
      <button class="ps-hidden-by-js form-control-submit center-block" type="submit">{l s='Save' d='Shop.Theme.Actions'}</button>
    </div>
  {/if}
{/block}
