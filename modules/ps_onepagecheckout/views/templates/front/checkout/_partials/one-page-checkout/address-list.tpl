{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}

{**
 * One Page Checkout: lista zapisanych adresów.
 *
 * Makieta quince/makiety/kasa.html, wariant one page, klient zalogowany
 * (`addrCard`): karta z krążkiem, nazwą adresu, wierszem „firma, NIP · imię
 * nazwisko”, wierszem „ulica, kod miasto · tel.” i „Edytuj” przy prawej
 * krawędzi (tylko w adresach dostawy; w danych do faktury karta bez
 * czynności). Pod kartami „+ Dodaj nowy adres”. Ten sam wygląd co w kasie
 * krokowej (`q-option`, checkout/_partials/address-selector-block.tpl).
 * Usuwania adresu w makiecie kasy nie ma.
 *
 * Zaczepy skryptów modułu (views/js/selectors.js, opc-address-modal.js)
 * zostają: `.opc-address-item` (kliknięcie w kartę), `.js-opc-address-radio`
 * z nazwą `id_address_delivery` / `id_address_invoice`, `.form-check-label`
 * (moduł pogrubia nią wybraną kartę), `.opc-address-card__actions` (klik
 * w czynność nie zmienia wyboru), atrybuty `data-*` na przycisku edycji
 * (z nich okno wypełnia pola). Okno otwiera `data-bs-toggle="modal"`
 * (bootstrap-modal-shim.js w motywie).
 *}

{assign var="_is_invoice" value=($prefix == 'invoice_')}

{* Nagłówek, karty i „+ Dodaj nowy adres” w jednym stosie z odstępem 20 px,
   jak `q-kasa2__stack` w makiecie. Nagłówek danych do faktury stoi już
   w panelu (`addresses-section.tpl`), więc tu tylko przy adresach dostawy. *}
<div class="q-checkout2__stack">
{if !$_is_invoice}
  <h3 class="q-checkout2__h3">{l s='Shipping Address' d='Shop.Theme.Checkout'}</h3>
{/if}

<div class="q-option">
  {assign var="_selected_address" value=$selected_address|intval}
  {assign var="_address_count" value=$customer.addresses|count}
  {foreach from=$customer.addresses item="address"}
    {assign var="_address_id" value=$address.id|default:$address.id_address|intval}
    {assign var="is_address_selected" value=$_address_id === $_selected_address || ($_selected_address === 0 && $_address_count === 1 && $address@first)}
    <div
      class="opc-address-item q-option__item{if $is_address_selected} selected{/if}"
      role="button"
      data-id-address="{$_address_id}"
    >
      <input
        type="radio"
        class="q-choice__input js-opc-address-radio"
        name="id_address_{if $_is_invoice}invoice{else}delivery{/if}"
        id="opc-address-{if $_is_invoice}invoice{else}delivery{/if}-{$_address_id}"
        value="{$_address_id}"
        {if $is_address_selected}checked{/if}
        aria-label="{l s='Select address: %alias%' sprintf=['%alias%' => $address.alias] d='Modules.Onepagecheckout.Shop'}"
        aria-describedby="opc-address-details-{if $_is_invoice}invoice{else}delivery{/if}-{$_address_id}"
      >

      <span class="q-option__content" id="opc-address-details-{if $_is_invoice}invoice{else}delivery{/if}-{$_address_id}">
        <b class="q-option__name form-check-label">{$address.alias}</b>
        <small class="q-option__description">{if $address.company}{$address.company}{if $address.vat_number}, {l s='VAT ID %vat%' sprintf=['%vat%' => $address.vat_number] d='Shop.Theme.Checkout'}{/if} · {/if}{$address.firstname} {$address.lastname}</small>
        <small>{$address.address1}{if $address.address2}, {$address.address2}{/if}, {$address.postcode} {$address.city}{if $address.phone} · {l s='tel. %phone%' sprintf=['%phone%' => $address.phone] d='Shop.Theme.Checkout'}{/if}</small>
      </span>

      {if !$_is_invoice}
        <span class="opc-address-card__actions">
          <button
            type="button"
            class="q-linkbtn"
            data-bs-toggle="modal"
            data-bs-target="#modal-delivery"
            data-type="edit"
            data-id_address="{$_address_id}"
            data-alias="{$address.alias|escape:'html':'UTF-8'}"
            data-firstname="{$address.firstname|escape:'html':'UTF-8'}"
            data-lastname="{$address.lastname|escape:'html':'UTF-8'}"
            data-company="{$address.company|escape:'html':'UTF-8'}"
            data-vat_number="{$address.vat_number|escape:'html':'UTF-8'}"
            data-address1="{$address.address1|escape:'html':'UTF-8'}"
            data-address2="{$address.address2|escape:'html':'UTF-8'}"
            data-city="{$address.city|escape:'html':'UTF-8'}"
            data-postcode="{$address.postcode|escape:'html':'UTF-8'}"
            data-id_state="{$address.id_state}"
            data-id_country="{$address.id_country}"
            data-phone="{$address.phone|escape:'html':'UTF-8'}"
            data-address="{$address|@json_encode|escape:'htmlall':'UTF-8'}"
          >
            {l s='Edit' d='Modules.Onepagecheckout.Shop'}
          </button>
        </span>
      {/if}
    </div>
  {/foreach}
</div>

{if $customer.addresses|count > 0}
  {* Nowy adres przez okno modułu: tylko ono zapisuje adres klientowi, który
     ma już adresy (zapis z pól w treści moduł robi wyłącznie gościom i klientom
     bez adresów, CheckoutCustomerContextResolver::usesInlineAddressAutosave).
     Okno adresu do faktury ma te same pola co panel przy pierwszym zamówieniu
     (address-fields.tpl, bez aliasu i firmy). *}
  <button
    type="button"
    class="q-linkbtn"
    data-bs-toggle="modal"
    data-type="create"
    data-bs-target="{if $_is_invoice}#modal-invoice{else}#modal-delivery{/if}"
  >+ {l s='Add new address' d='Shop.Theme.Actions'}</button>
{/if}
</div>
