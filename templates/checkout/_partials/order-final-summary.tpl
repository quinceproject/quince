{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}

{* Końcowe podsumowanie w kroku płatności (opcja PrestaShopa „Włącz końcowe
   podsumowanie”, `$show_final_summary`). Makieta:
   quince/makiety/kasa-krokowa-4-podsumowanie.html.

   Tylko istniejące komponenty motywu: szara ramka z kasy
   (`.q-checkout2__sub-box`), siatka „Szczegóły zamówienia” ze strony
   potwierdzenia (`.q-checkout2__detail-grid`) i lista produktów z kwotami
   (`.q-ordersum__*`, przez order-confirmation-table.tpl).

   Bez przycisków „Edytuj” i „Usuń” z szablonu PrestaShopa: adresy i dostawę
   zmienia się „Zmień” przy krokach 2 i 3, koszyk „Powrót do koszyka”
   w nagłówku kasy. *}

<hr>

<section id="order-summary-content" class="final-summary q-checkout2__sub-box">
  <b>{l s='Please check your order before payment' d='Shop.Theme.Checkout'}</b>

  <div class="q-checkout2__detail-grid">
    <div>
      <b>{l s='Delivery address' d='Shop.Theme.Customeraccount'}</b>
      <span>{$customer.addresses[$cart.id_address_delivery]['formatted'] nofilter}</span>
    </div>

    <div>
      <b>{l s='Invoice address' d='Shop.Theme.Checkout'}</b>
      <span>{$customer.addresses[$cart.id_address_invoice]['formatted'] nofilter}</span>
    </div>

    {if !$cart.is_virtual && !($is_multishipment_enabled|default:false)}
      <div>
        <b>{l s='Shipping Method' d='Shop.Theme.Checkout'}</b>
        <span>{$selected_delivery_option.name}</span>
        <span>{$selected_delivery_option.price}</span>
      </div>
    {/if}
  </div>

  {block name='order_confirmation_table'}
    <div>
      {if isset($is_multishipment_enabled) && $is_multishipment_enabled}
        {include file='checkout/_partials/order-final-summary-table-multishipment.tpl'
          products=$products_carrier_mapping
          products_count=$cart.products_count
          subtotals=$cart.subtotals
          totals=$cart.totals
          labels=$cart.labels
          add_product_link=true
        }
      {else}
        {include file='checkout/_partials/order-final-summary-table.tpl'
          products=$cart.products
          products_count=$cart.products_count
          subtotals=$cart.subtotals
          totals=$cart.totals
          labels=$cart.labels
          add_product_link=true
        }
      {/if}
    </div>
  {/block}
</section>
