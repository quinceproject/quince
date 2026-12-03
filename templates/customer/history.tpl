{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}
{extends 'customer/page.tpl'}

{* Własny nagłówek zamiast domyślnego `page-title-section.tpl`, z tego samego
   powodu co w `order-detail.tpl`: makieta stawia link powrotu NAD tytułem,
   domyślny układ bloków w `page.tpl` rysuje je w odwrotnej kolejności. *}
{block name='page_header_container'}
  <div class="q-order-header">
    <a class="q-order-back" href="{$urls.pages.my_account}">
      <svg class="q-order-back__icon" width="16" height="16" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" aria-hidden="true"><path d="M11 13 6 8l5-5"/></svg>
      {l s='Back to your account' d='Shop.Theme.Customeraccount'}
    </a>
    <h1 class="q-order-header__title" tabindex="-1">{l s='Order history' d='Shop.Theme.Customeraccount'}</h1>
  </div>
{/block}

{block name='page_content'}
  {if $orders}
    <div class="q-account-section q-card">
      <div class="q-order-table-wrap">
        <table class="q-order-table" aria-describedby="order_history_description">
          <caption class="visually-hidden" id="order_history_description">
            {l s='Here are the orders you\'ve placed since your account was created.' d='Shop.Theme.Customeraccount'}
          </caption>
          <thead>
            <tr>
              <th scope="col">{l s='Order reference' d='Shop.Theme.Checkout'}</th>
              <th scope="col">{l s='Date' d='Shop.Theme.Checkout'}</th>
              <th scope="col">{l s='Products' d='Shop.Theme.Customeraccount'}</th>
              <th scope="col">{l s='Total price' d='Shop.Theme.Checkout'}</th>
              <th scope="col">{l s='Status' d='Shop.Theme.Checkout'}</th>
              <th scope="col">{l s='Payment' d='Shop.Theme.Checkout'}</th>
              <th scope="col"><span class="visually-hidden">{l s='Actions' d='Shop.Theme.Checkout'}</span></th>
            </tr>
          </thead>
          <tbody>
            {foreach from=$orders item=order}
              {assign var='qTone' value=$order.history.current.id_order_state|qstatustone}
              <tr>
                <td class="q-order-table__cell--ref" data-label="{l s='Order reference' d='Shop.Theme.Checkout'}">
                  <span class="q-order-table__ref">
                    <a href="{$order.details.details_url}">{$order.details.reference}</a>
                  </span>
                </td>
                <td class="q-order-table__cell--date" data-label="{l s='Date' d='Shop.Theme.Checkout'}">{$order.details.order_date}</td>
                <td class="q-order-table__cell--products" data-label="{l s='Products' d='Shop.Theme.Customeraccount'}">{$order.products|count}</td>
                <td class="q-order-table__cell--price" data-label="{l s='Total price' d='Shop.Theme.Checkout'}"><strong>{$order.totals.total.value}</strong></td>
                <td class="q-order-table__cell--status" data-label="{l s='Status' d='Shop.Theme.Checkout'}">
                  <span class="q-recent-order__status{if $qTone} q-recent-order__status--{$qTone}{/if}">
                    {if $qTone}<span class="q-recent-order__status-dot"></span>{/if}
                    {$order.history.current.ostate_name}
                  </span>
                </td>
                <td class="q-order-table__cell--payment" data-label="{l s='Payment' d='Shop.Theme.Checkout'}">{$order.details.payment}</td>
                <td class="q-order-table__cell--actions" data-label="">
                  <div class="q-order-table__actions">
                    {* Ten sam adres co przycisk w szczegółach zamówienia. Pusty,
                       gdy sklep wyłączył ponowne zamawianie (PS_DISALLOW_HISTORY_REORDERING). *}
                    {if $order.details.reorder_url}
                      <a class="btn btn-outline-primary btn-sm" href="{$order.details.reorder_url}">
                        {l s='Reorder' d='Shop.Theme.Actions'}
                      </a>
                    {/if}
                    <a class="btn btn-outline-primary btn-sm" href="{$order.details.details_url}" data-link-action="view-order-details">
                      {l s='Details' d='Shop.Theme.Customeraccount'}
                    </a>
                  </div>
                </td>
              </tr>
            {/foreach}
          </tbody>
        </table>
      </div>
    </div>
  {else}
    <div class="alert alert-info" role="alert">{l s='You have not placed any orders.' d='Shop.Notifications.Warning'}</div>
  {/if}
{/block}
