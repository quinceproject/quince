{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}

{**
 * OPC: lista przewoźników (także odświeżana AJAX-em przez moduł).
 *
 * Makieta quince/makiety/kasa.html, „3. Sposób dostawy” (`q-wybor__poz`):
 * krążek, nazwa przewoźnika, pod nią termin dostawy, kwota przy prawej
 * krawędzi, bez logo. Ten sam układ co w kasie krokowej
 * (checkout/_partials/steps/shipping.tpl). Zostają nazwy i klasy, których
 * szuka moduł: pole `delivery_option`, `js-delivery-option`,
 * `js-carrier-extra` i treść doklejana przez moduł przewoźnika.
 *
 * Zmienne: $delivery_options, $delivery_option
 *}

{if $delivery_options|count}
  <div class="delivery-options__list">
    {foreach from=$delivery_options item=carrier key=carrier_id name=delivery_options}
      <div class="delivery-option__item js-delivery-option">
        <label class="delivery-option__label" for="opc_delivery_option_{$carrier.id}">
          <input
            type="radio"
            class="q-choice__input"
            name="delivery_option"
            id="opc_delivery_option_{$carrier.id}"
            value="{$carrier_id}"
            {if $delivery_option == $carrier_id}checked{/if}
          >

          <span class="q-option__content">
            <b class="q-option__name">{$carrier.name}</b>
            {if $carrier.delay}<small class="q-option__description">{$carrier.delay}</small>{/if}
          </span>

          <span class="delivery-option__price">{$carrier.price}</span>
        </label>

        <div class="delivery-option__extra js-carrier-extra" {if $delivery_option == $carrier_id}data-active{/if}>
          {capture name='extra'}{$carrier.extraContent nofilter}{/capture}
          {if !empty($smarty.capture.extra)}
            <div class="delivery-option__extra-content js-carrier-extra-content">
              {$smarty.capture.extra nofilter}
            </div>
          {/if}
        </div>
      </div>
    {/foreach}
  </div>
{else}
  <p class="alert alert-warning mb-0">
    {l s='Unfortunately, there are no carriers available for your delivery address.' d='Modules.Onepagecheckout.Shop'}
  </p>
{/if}
