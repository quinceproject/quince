{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}

{**
 * Adres dostawy + opcjonalny adres rozliczeniowy: wbudowany mechanizm
 * modułu (`#opc-use-same-address`, `#opc-billing-section`), tylko
 * ostylowany. W module panel rozliczeniowy jest OSOBNĄ, ponumerowaną
 * sekcją (`one-page-checkout__section`) obok sekcji dostawy; tu stoi jako
 * szary panel WEWNĄTRZ tej samej karty, bez numeracji. Identyfikatory
 * zostają, bo JS modułu (`opc-address.bundle.js`) szuka ich po `id`,
 * nie po miejscu w drzewie ani klasie.
 *}

{include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/delete-address-modal.tpl'}

{assign var="_addresses_count" value=$customer.addresses|count}
{assign var="_delivery_selected_address" value=$deliveryFields.id_address_delivery.value|default:($cart.id_address_delivery|default:0)}
{assign var="_billing_selected_address" value=$invoiceMetaFields.id_address_invoice.value|default:($cart.id_address_invoice|default:0)}
{assign var=qFirma value=(!empty($deliveryFields.company.value) || !empty($deliveryFields.vat_number.value))}

<template id="opc-delivery-address-loader">
  {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/opc-loader.tpl'
    message={l s='Loading addresses...' d='Modules.Onepagecheckout.Shop'}
  }
</template>

<template id="opc-delivery-address-error">
  {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/opc-error.tpl'
    message={l s='An error occurred while loading addresses. Please try again.' d='Modules.Onepagecheckout.Shop'}
    retry_label={l s='Retry' d='Modules.Onepagecheckout.Shop'}
    retry_action='retry-addresses'
  }
</template>

<template id="opc-billing-address-loader">
  {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/opc-loader.tpl'
    message={l s='Loading addresses...' d='Modules.Onepagecheckout.Shop'}
  }
</template>

<template id="opc-billing-address-error">
  {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/opc-error.tpl'
    message={l s='An error occurred while loading addresses. Please try again.' d='Modules.Onepagecheckout.Shop'}
    retry_label={l s='Retry' d='Modules.Onepagecheckout.Shop'}
    retry_action='retry-addresses'
  }
</template>

<section class="one-page-checkout__section">
  {* Makieta kasa.html, one page: tytuł zawsze „2. Adres”. Rolę adresu mówi
     nagłówek pod nim: nad kartami zapisanych adresów (address-list.tpl)
     albo za „Kupuję jako” w formularzu gościa (address-fields.tpl). *}
  <h2 class="one-page-checkout__title">{l s='Address' d='Shop.Theme.Checkout'}</h2>

  <section id="opc-delivery-address" class="form-fields">
    <div id="opc-delivery-address-content">
        <div id="opc-delivery-address-content-list" class="{if $_addresses_count <= 0}d-none{/if}">
          {if $_addresses_count > 0}
          {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/address-list.tpl'
            prefix=''
            selected_address=$_delivery_selected_address
          }
          {/if}
        </div>

      <div id="opc-delivery-address-fields" class="{if $_addresses_count > 0}d-none{/if}">
        {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/address-fields.tpl'
          formFields=$deliveryFields
          fieldRows=$deliveryFieldRows
          prefix=''
        }
      </div>
    </div>

    {* Formularz nowego/edytowanego adresu dostawy: w stronie, pod listą
       zapisanych adresów, w szarym polu jak „Dane do faktury”, z „Zapisz”
       i „Anuluj” w tym polu (decyzja Marcina 2026-12-14). Lista zostaje
       widoczna, chowa się tylko „+ Dodaj nowy adres” (checkout.css). *}
    {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/address-modal.tpl'
      modal_id='modal-delivery'
      in_page=true
      formFields=$deliveryFields
      fieldRows=$deliveryFieldRows
      title_new={l s='New delivery address' d='Modules.Onepagecheckout.Shop'}
      title_edit={l s='Edit delivery address' d='Modules.Onepagecheckout.Shop'}
      address_type='delivery'
      prefix=''
    }

    {* Koszyk bez wysyłki nie ma sekcji faktury niżej, a skrypt modułu szuka
       `#modal-invoice` po `id`, więc formularz faktury stoi wtedy tutaj. *}
    {if $is_virtual_cart}
      {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/address-modal.tpl'
        modal_id='modal-invoice'
        in_page=true
        formFields=$invoiceFields
        fieldRows=$invoiceFieldRows
        title_new={l s='New billing address' d='Modules.Onepagecheckout.Shop'}
        title_edit={l s='Edit billing address' d='Modules.Onepagecheckout.Shop'}
        address_type='invoice'
        prefix='invoice_'
      }
    {/if}

    {* Makieta: „Faktura na inne dane” (dla firmy „Dostawa pod inny adres”),
       zaznaczone = drugi adres, tak samo jak w kasie krokowej. Pole modułu
       (`use_same_address`, zaznaczone = ten sam adres) zostaje, bo czyta je
       skrypt modułu, ale niewidoczne; widoczne pole ustawia je na wartość
       odwrotną (checkout-option-click.js, `data-q-invert`). *}
    {if !$is_virtual_cart}
      <input class="d-none" type="checkbox" id="opc-use-same-address" name="use_same_address" value="1" {if $useSameAddressField.value}checked{/if}>
      <label class="q-choice q-checkout2__other" for="opc-other-address">
        <input class="q-choice__input" type="checkbox" id="opc-other-address" data-q-invert="opc-use-same-address" {if !$useSameAddressField.value}checked{/if}>
        {* Klient z zapisanymi adresami: pierwsza lista to zawsze adresy
           dostawy, więc napis zawsze „Faktura na inne dane” (makieta), bez
           zaczepu `data-q-other-label`, którym checkout-buyer.js przełącza
           go na wersję dla firmy w formularzu gościa. *}
        {if $customer.is_logged && $_addresses_count > 0}
          <span class="q-choice__label">{l s='Invoice with different details' d='Shop.Theme.Checkout'}</span>
        {else}
          <span
            class="q-choice__label"
            data-q-other-label
            data-text-priv="{l s='Invoice with different details' d='Shop.Theme.Checkout'}"
            data-text-firm="{l s='Deliver to a different address' d='Shop.Theme.Checkout'}"
          >{if $qFirma}{l s='Deliver to a different address' d='Shop.Theme.Checkout'}{else}{l s='Invoice with different details' d='Shop.Theme.Checkout'}{/if}</span>
        {/if}
      </label>
    {/if}

    {if !$is_virtual_cart}
      <section class="q-checkout2__sub-box" id="opc-billing-section" style="display: none;">
        {if $customer.is_logged && $_addresses_count > 0}
          <h3 class="q-checkout2__h3">{l s='Invoice details' d='Shop.Theme.Checkout'}</h3>
        {else}
          <h3
            class="q-checkout2__h3"
            data-q-other-heading
            data-text-priv="{l s='Invoice details' d='Shop.Theme.Checkout'}"
            data-text-firm="{l s='Shipping Address' d='Shop.Theme.Checkout'}"
          >{if $qFirma}{l s='Shipping Address' d='Shop.Theme.Checkout'}{else}{l s='Invoice details' d='Shop.Theme.Checkout'}{/if}</h3>
        {/if}

        <div id="opc-billing-address-content">
            <div id="opc-billing-address-content-list" class="{if $_addresses_count <= 1}d-none{/if}">
              {if $_addresses_count > 1}
              {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/address-list.tpl'
                prefix='invoice_'
                selected_address=$_billing_selected_address
              }
              {/if}
            </div>

          <div id="opc-billing-address-fields" class="{if $_addresses_count > 1}d-none{/if}">
            {if isset($invoiceMetaFields.id_address_invoice)}
              <input type="hidden" name="{$invoiceMetaFields.id_address_invoice.name}" value="{$invoiceMetaFields.id_address_invoice.value}">
            {/if}

            {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/address-fields.tpl'
              formFields=$invoiceFields
              fieldRows=$invoiceFieldRows
              prefix='invoice_'
              invoice_company=($customer.is_logged && $_addresses_count > 0)
            }
          </div>
        </div>

        {* Formularz adresu do faktury: tak samo w stronie, pod listą adresów. *}
        {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/address-modal.tpl'
          modal_id='modal-invoice'
          in_page=true
          formFields=$invoiceFields
          fieldRows=$invoiceFieldRows
          title_new={l s='New billing address' d='Modules.Onepagecheckout.Shop'}
          title_edit={l s='Edit billing address' d='Modules.Onepagecheckout.Shop'}
          address_type='invoice'
          prefix='invoice_'
        }
      </section>
    {/if}
  </section>
</section>

{capture name="address_selector_bottom"}{hook h='displayAddressSelectorBottom'}{/capture}
{if $smarty.capture.address_selector_bottom}
  {block name='address_selector_bottom'}
    <div class="address-selector-bottom mt-3">
      {$smarty.capture.address_selector_bottom nofilter}
    </div>
  {/block}
{/if}
