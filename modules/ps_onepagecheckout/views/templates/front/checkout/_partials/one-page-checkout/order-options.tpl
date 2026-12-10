{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}

{**
 * OPC: opcje zamówienia (uwagi, opakowanie z recyklingu, prezent). Wersja motywu.
 * Mirrors the order-options block from shipping.tpl for ISO UX.
 *
 * Variables: $delivery_message, $recyclablePackAllowed, $recyclable, $gift, $has_carriers
 *
 * Gated like the carrier/payment options: this block (order comment / recyclable / gift wrapping)
 * stays hidden until a valid delivery address reveals the carriers. Initial render is hidden unless
 * carriers are already available server-side (avoids a flash); opc-carrier-list.js then toggles
 * `d-none` in sync with the carrier readiness state.
 *}

<div class="order-options mt-3 js-opc-order-options{if !$has_carriers|default:false} d-none{/if}">
  {* Makieta kasa.html, krok 3: uwagi to czynność drugiego planu, więc
     najpierw „+ Dodaj uwagi do zamówienia”, a pole dopiero po kliknięciu
     (checkout-option-click.js, `data-q-reveal`). Zapisane uwagi otwierają
     pole od razu. Ten sam wzór co w kasie krokowej (steps/shipping.tpl). *}
  <div class="mb-3">
    <button type="button" class="q-linkbtn" data-q-reveal="opc-delivery-message-field"{if $delivery_message} hidden{/if}>+ {l s='Add a comment about this order' d='Shop.Theme.Checkout'}</button>
    <div id="opc-delivery-message-field"{if !$delivery_message} hidden{/if}>
      <label for="delivery_message" class="form-label">
        {l s='Write a comment about this order' d='Modules.Onepagecheckout.Shop'}
      </label>
      <textarea
        class="form-control"
        rows="3"
        id="delivery_message"
        name="delivery_message"
        placeholder="{l s='Write your comment...' d='Modules.Onepagecheckout.Shop'}"
      >{$delivery_message|escape:'html'}</textarea>
    </div>
  </div>

  {if $recyclablePackAllowed}
    <div class="form-check mb-3">
      <input
        class="form-check-input"
        type="checkbox"
        id="input_recyclable"
        name="recyclable"
        value="1"
        {if $recyclable}checked{/if}
      >
      <label class="form-check-label" for="input_recyclable">
        {l s='I would like to receive my order in recycled packaging.' d='Modules.Onepagecheckout.Shop'}
      </label>
    </div>
  {/if}

  {if $gift.allowed}
    <div class="form-check mb-2">
      <label class="form-check-label" for="input_gift" data-bs-toggle="collapse" data-bs-target="#opc-gift-message">
        <input
          class="form-check-input js-gift-checkbox"
          type="checkbox"
          id="input_gift"
          name="gift"
          value="1"
          {if $gift.isGift}checked{/if}
        >
        {$gift.label}
      </label>
    </div>

    <div id="opc-gift-message" class="collapse{if $gift.isGift} show{/if} mb-3">
      <label for="gift_message" class="form-label">
        {l s="If you'd like, you can add a note to the gift:" d='Modules.Onepagecheckout.Shop'}
      </label>
      <textarea
        class="form-control"
        rows="2"
        id="gift_message"
        name="gift_message"
      >{$gift.message}</textarea>
    </div>
  {/if}
</div>
