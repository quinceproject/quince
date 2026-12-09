{**
 * Quince: strona pustego koszyka.
 *
 * Ten sam pusty stan, co w szufladzie koszyka (modules/ps_shoppingcart/
 * ps_shoppingcart.tpl, klasa `.q-drawer__empty` z cart-drawer.css, który
 * ładuje się na każdej stronie): ikona torby, napis i przycisk. Na stronie
 * przycisk prowadzi na stronę główną, w szufladzie ją zamyka.
 *
 * Bez kolumny podsumowania: przy pustym koszyku pokazywała 0,00 zł
 * i nieaktywny przycisk przejścia do kasy.
 *}
{extends file='checkout/cart.tpl'}

{block name='content'}
  <main class="q-container q-cart">
    {include file='_partials/breadcrumb.tpl'}

    <div class="q-cart__head">
      <h1 class="q-section-title q-cart__title">{l s='Shopping Cart' d='Shop.Theme.Checkout'}</h1>
    </div>

    <div class="q-drawer__empty">
      <svg width="40" height="40" viewBox="0 0 16 16" fill="currentColor" aria-hidden="true">
        <path d="M5 3a3 3 0 0 1 6 0h2.2l.7 10.1A1.9 1.9 0 0 1 12 15H4a1.9 1.9 0 0 1-1.9-1.9L2.8 3zm1 0h4a2 2 0 0 0-4 0"/>
      </svg>
      <p>{l s='Your cart is empty' d='Shop.Theme.Checkout'}</p>
      <a class="q-btn q-btn--primary q-btn--sm" href="{$urls.pages.index}">{l s='Browse products' d='Shop.Theme.Actions'}</a>
    </div>
  </main>
{/block}
