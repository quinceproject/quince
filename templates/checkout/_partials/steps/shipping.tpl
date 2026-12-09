{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}
{extends file='checkout/_partials/steps/checkout-step.tpl'}

{block name='step_summary'}
  {if isset($qDostawaStreszczenie)}{$qDostawaStreszczenie}{/if}
{/block}

{block name='step_content'}
  <div id="delivery-options__hook">
    {$hookDisplayBeforeCarrier nofilter}
  </div>

  <div class="delivery-options__container">
    {if $delivery_options|count}
      <form
        id="js-delivery"
        data-url-update="{url entity='order' params=['ajax' => 1, 'action' => 'selectDeliveryOption']}"
        method="post"
        class="delivery-options__form"
      >
        {block name='delivery_options'}
          <div class="delivery-options__list">
            {foreach from=$delivery_options item=carrier key=carrier_id name=delivery_options}
              <div class="delivery-option__item js-delivery-option">
                {* Makieta kasa.html, krok 3 (`q-wybor__poz`): krążek, nazwa
                   przewoźnika, pod nią termin dostawy, kwota przy prawej
                   krawędzi. Bez logo przewoźnika: makieta go nie ma. *}
                <label class="delivery-option__label" for="delivery_option_{$carrier.id}">
                  <input type="radio" class="q-choice__input" name="delivery_option[{$id_address}]" id="delivery_option_{$carrier.id}" value="{$carrier_id}"{if $delivery_option == $carrier_id} checked{/if}>

                  <span class="q-option__content">
                    <b class="q-option__name">{$carrier.name}</b>
                    {if $carrier.delay}<small class="q-option__description">{$carrier.delay}</small>{/if}
                  </span>

                  <span class="delivery-option__price">{$carrier.price}</span>
                </label>

                <div class="delivery-option__extra js-carrier-extra" {if $delivery_option == $carrier_id}data-active{/if}>
                  {capture name='delivery_option_extra_content'}{$carrier.extraContent nofilter}{/capture}
                  {if !empty($smarty.capture.delivery_option_extra_content)}
                    <div class="delivery-option__extra-content js-carrier-extra-content">
                      {$smarty.capture.delivery_option_extra_content nofilter}
                    </div>
                  {/if}
                </div>
              </div>
            {/foreach}
          </div>
        {/block}

        <div class="order-options">
          {* Makieta: uwagi to czynność drugiego planu, więc najpierw odnośnik
             „+ Dodaj uwagi do zamówienia”, a pole dopiero po kliknięciu
             (checkout-option-click.js, `data-q-reveal`). Zapisane uwagi
             otwierają pole od razu, żeby klient je widział. *}
          <div id="delivery" class="mb-4">
            <button type="button" class="q-linkbtn" data-q-reveal="delivery-message-field"{if $delivery_message} hidden{/if}>+ {l s='Add a comment about this order' d='Shop.Theme.Checkout'}</button>
            <div id="delivery-message-field"{if !$delivery_message} hidden{/if}>
              <label for="delivery_message" class="form-label">{l s='Write a comment about this order' d='Shop.Theme.Checkout'}</label>
              <textarea class="form-control" rows="3" cols="120" id="delivery_message" placeholder="{l s='Write your comment...' d='Shop.Theme.Checkout'}" name="delivery_message">{$delivery_message}</textarea>
            </div>
          </div>

          {if $recyclablePackAllowed}
            <div class="form-check" for="input_recyclable">
              <label class="form-check-label">
                <input class="form-check-input" type="checkbox" id="input_recyclable" name="recyclable" value="1"{if $recyclable} checked{/if}>
                {l s='I would like to receive my order in recycled packaging.' d='Shop.Theme.Checkout'}
              </label>
            </div>
          {/if}

          {if $gift.allowed}
            <div class="form-check mb-4">
              <label class="form-check-label" for="input_gift" data-bs-toggle="collapse" data-bs-target="#gift">
                <input class="form-check-input js-gift-checkbox" id="input_gift" name="gift" type="checkbox" value="1"{if $gift.isGift} checked="checked"{/if}>
                {$gift.label}
              </label>
            </div>

            <div id="gift" class="collapse{if $gift.isGift} show{/if}">
              <label for="gift_message" class="form-label">{l s='If you\'d like, you can add a note to the gift:' d='Shop.Theme.Checkout'}</label>
              <textarea class="form-control" rows="2" cols="120" id="gift_message" name="gift_message">{$gift.message}</textarea>
            </div>
          {/if}
        </div>

        <div class="buttons-wrapper buttons-wrapper--split mt-3">
          {include file='checkout/_partials/checkout-step-buttons.tpl' submit_name='confirmDeliveryOption' submit_value='1'}
        </div>
      </form>
    {else}
      <p class="alert alert-danger">{l s='Unfortunately, there are no carriers available for your delivery address.' d='Shop.Theme.Checkout'}</p>
    {/if}
  </div>

  <div class="delivery-options__display-after-carrier" id="hook-display-after-carrier">
    {$hookDisplayAfterCarrier nofilter}
  </div>

  <div class="delivery-options__extra-carrier" id="extra_carrier"></div>
{/block}
