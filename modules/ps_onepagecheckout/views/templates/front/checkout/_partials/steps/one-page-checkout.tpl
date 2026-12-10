{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}

{**
 * Szkielet całej kasy jednostronicowej. Sekcje renderuje moduł, nowe tutaj
 * jest tylko to, czego moduł nie przewiduje: zgoda na newsletter i oferty
 * partnerów (tylko gość) oraz przeniesienie zgody na regulamin
 * i przycisku zamówienia do kolumny. Robi to `checkout-summary.js`, ten sam
 * skrypt, co w kasie krokowej, po węźle `#conditions-to-approve` i po
 * `#opc-payment-confirmation-wrap` (OPC ma własny id tego węzła, patrz
 * niżej przy jego znaczniku).
 *}

<form id="opc-form" class="one-page-checkout" method="POST" action="{$urls.pages.order}" data-ps-action="form-validation">
  {include file='_partials/form-errors.tpl' errors=$errors['']}
  {include file='_partials/form-errors.tpl' errors=$validation_error_messages|default:[]}

  <div class="js-opc-contact-section">
    {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/contact-section.tpl'}
  </div>

  <div class="js-opc-addresses-section">
    {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/addresses-section.tpl'}
  </div>

  {if !$is_virtual_cart}
    {include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/delivery-section.tpl'
      delivery_options=$delivery_options
      delivery_option=$delivery_option
      id_address_delivery=$cart.id_address_delivery|intval
      hookDisplayBeforeCarrier=$hookDisplayBeforeCarrier|default:null
      hookDisplayAfterCarrier=$hookDisplayAfterCarrier|default:null
      delivery_message=$delivery_message|default:''
      recyclablePackAllowed=$recyclablePackAllowed|default:false
      recyclable=$recyclable|default:false
      gift=$gift|default:[]
    }
  {/if}
</form>

{* Szuflada logowania, ta sama co w kasie krokowej (makieta kasa.html,
   `drawer()`, i checkout/_partials/steps/personal-information.tpl):
   otwiera ją „Zaloguj się” w sekcji kontaktu (`data-q-login-open`), obsługa
   w checkout-login.js. Stoi POZA `#opc-form`: formularz w formularzu
   przeglądarka gubi i wysłałaby wtedy całą kasę. W OPC nie ma formularza
   logowania rdzenia (`$login_form`), więc pola są złożone tymi samymi
   znacznikami, a logowanie idzie przez stronę logowania z powrotem do kasy
   (`back=order`). Pola strażnika `login`: bez nich silnik odrzuca logowanie. *}
{if !$customer.is_logged}
  <dialog class="q-modal q-modal--drawer q-login-drawer" data-q-login-drawer aria-labelledby="q-opc-login-title">
    <div class="q-modal__head">
      <h2 class="q-modal__title" id="q-opc-login-title">{l s='Sign in' d='Shop.Theme.Actions'}</h2>
      <button class="q-modal__close" type="button" data-q-login-close aria-label="{l s='Close' d='Shop.Theme.Global'}">
        <svg width="16" height="16" viewBox="0 0 16 16" fill="none" stroke="currentColor" stroke-width="1.8" stroke-linecap="round" aria-hidden="true"><path d="M4 4l8 8M12 4l-8 8"/></svg>
      </button>
    </div>

    <div class="q-modal__body">
      <p class="q-checkout2__sub">{l s='We will load your details and addresses. Your order stays where you left it.' d='Shop.Theme.Checkout'}</p>

      <form id="q-opc-login-form" action="{$urls.pages.authentication}" method="post" data-ps-action="form-validation">
        <input type="hidden" name="back" value="order">

        <div class="mb-3 q-float">
          <label class="form-label required" for="q-opc-login-email">{l s='Email' d='Shop.Forms.Labels'}</label>
          <input class="form-control" name="email" id="q-opc-login-email" type="email" value="" autocomplete="username" placeholder=" " required>
        </div>

<div class="mb-3 q-float q-float--action q-float--eye">
          <label class="form-label required" for="q-opc-login-password">
                  {l s='Password' d='Shop.Forms.Labels'}
              </label>
                <input class="form-control" name="password" id="q-opc-login-password" type="password" placeholder=" " autocomplete="current-password" value="" spellcheck="false" required="">
        <button class="q-float__action q-float__eye" type="button" data-q-eye="" data-text-show="{l s='Show password' d='Shop.Theme.Actions'}" data-text-hide="{l s='Hide password' d='Shop.Theme.Actions'}" aria-label="{l s='Show password' d='Shop.Theme.Actions'}" aria-controls="q-opc-login-password">
          <svg class="q-float__eye-on" width="18" height="18" viewBox="0 0 16 16" fill="currentColor" aria-hidden="true"><path d="M16 8s-3-5.5-8-5.5S0 8 0 8s3 5.5 8 5.5S16 8 16 8M1.173 8a13 13 0 0 1 1.66-2.043C4.12 4.668 5.88 3.5 8 3.5s3.879 1.168 5.168 2.457A13 13 0 0 1 14.828 8q-.086.13-.195.288c-.335.48-.83 1.12-1.465 1.755C11.879 11.332 10.119 12.5 8 12.5s-3.879-1.168-5.168-2.457A13 13 0 0 1 1.172 8z"></path><path d="M8 5.5a2.5 2.5 0 1 0 0 5 2.5 2.5 0 0 0 0-5M4.5 8a3.5 3.5 0 1 1 7 0 3.5 3.5 0 0 1-7 0"></path></svg>
          <svg class="q-float__eye-off" width="18" height="18" viewBox="0 0 16 16" fill="currentColor" aria-hidden="true"><path d="M13.359 11.238C15.06 9.72 16 8 16 8s-3-5.5-8-5.5a7 7 0 0 0-2.79.588l.77.771A6 6 0 0 1 8 3.5c2.12 0 3.879 1.168 5.168 2.457A13 13 0 0 1 14.828 8q-.086.13-.195.288c-.335.48-.83 1.12-1.465 1.755q-.247.248-.517.486z"></path><path d="M11.297 9.176a3.5 3.5 0 0 0-4.474-4.474l.823.823a2.5 2.5 0 0 1 2.829 2.829zm-2.943 1.299.822.822a3.5 3.5 0 0 1-4.474-4.474l.823.823a2.5 2.5 0 0 0 2.829 2.829"></path><path d="M3.35 5.47q-.27.24-.518.487A13 13 0 0 0 1.172 8l.195.288c.335.48.83 1.12 1.465 1.755C4.121 11.332 5.881 12.5 8 12.5c.716 0 1.39-.133 2.02-.36l.77.772A7 7 0 0 1 8 13.5C3 13.5 0 8 0 8s.939-1.721 2.641-3.238l.708.709z"></path><path d="m13.646 14.354-12-12 .708-.708 12 12z"></path></svg>
        </button>
  </div>

        {include file='_partials/form-guard.tpl' form_id='login'}

        <input type="hidden" name="submitLogin" value="1" tabindex="-1">
        <div class="buttons-wrapper buttons-wrapper--split buttons-wrapper--invert-mobile">
          <a class="btn btn-basic" href="{$urls.pages.password}" rel="nofollow">{l s='Forgot your password?' d='Shop.Theme.Customeraccount'}</a>
          <button class="q-btn q-btn--primary q-btn--lg q-btn--block" type="submit" data-link-action="sign-in" data-ps-action="form-validation-submit">{l s='Sign in' d='Shop.Theme.Actions'}</button>
        </div>
      </form>
    </div>

    <div class="q-modal__foot">
      <button type="button" class="q-linkbtn" data-q-login-close>{l s='Order without signing in' d='Shop.Theme.Checkout'}</button>
    </div>
  </dialog>
{/if}

{* Płatność poza głównym formularzem (tak jak w module), żeby nie
   zagnieżdżać formularza płatności w formularzu kasy. *}
{include file='module:ps_onepagecheckout/views/templates/front/checkout/_partials/one-page-checkout/payment-section.tpl'
  payment_options=$payment_options|default:[]
  is_free=$is_free|default:false
  selected_payment_module=$selected_payment_module|default:''
  selected_payment_selection_key=$selected_payment_selection_key|default:''
}

{* Stopka: zgoda na regulamin, newsletter/oferty partnerów (gość) i przycisk
   zamówienia. Na szerokim ekranie `checkout-summary.js` przenosi te dwa
   węzły (`#conditions-to-approve`, `#opc-payment-confirmation-wrap`) do
   kolumny zamówienia, więc `data-q-pay-source` chowa ten pasek, gdy
   opustoszeje. *}
<div class="one-page-checkout__footer" data-q-pay-source>
  {if $conditions_to_approve|count}
    <form id="conditions-to-approve" class="js-conditions-to-approve" method="GET">
      {foreach from=$conditions_to_approve item="condition" key="condition_name"}
        <label class="q-choice" for="conditions_to_approve[{$condition_name}]">
          <input id="conditions_to_approve[{$condition_name}]"
                 name="conditions_to_approve[{$condition_name}]"
                 required
                 type="checkbox"
                 value="1"
                 class="q-choice__input"
          >
          <span class="js-terms q-choice__label">{$condition nofilter}</span>
        </label>
      {/foreach}

      {* Newsletter i oferty partnerów: prawdziwy, opcjonalny wybór, więc
         zostają checkboxami. Stoją tutaj, w stopce kolumny, i tylko dla
         gościa: klient zalogowany ustawia to na koncie. Najpierw newsletter,
         potem oferty partnerów. *}
      {if !$customer.is_logged}
        <div class="q-checkout2__optins">
          {foreach from=$additionalCustomerFields|default:[] item="field"}
            {if $field.name == 'newsletter'}
              {form_field field=$field}
            {/if}
          {/foreach}

          {if isset($contactFields['optin'])}
            {form_field field=$contactFields['optin']}
          {/if}
        </div>
      {/if}
    </form>
  {/if}

  {* Id inny niż w kasie krokowej (tam `#payment-confirmation`) naumyślnie:
     rdzeń (`themes/_core/js/checkout-payment.js`, dołączony globalnie,
     na każdej stronie kasy) zarządza przyciskiem WYŁĄCZNIE przez ten id
     (`prestashop.selectors.checkout.confirmationSelector`), bez sprawdzania,
     na którym wariancie kasy stoi. Ten sam id tutaj daje dwa niezależne
     skrypty na jednym przycisku: `opc-submit.js` liczy stan poprawnie,
     a rdzeń chwilę po nim nadpisuje `disabled` swoją logiką
     (`getSelectedOption()`, liczoną pod kasę krokową), więc przycisk
     zostaje zablokowany, mimo że krok jest kompletny.
     Własny id tutaj czyni OPC niewidzialnym dla tego skryptu rdzenia;
     `checkout-summary.js` i tak przenosi węzeł do kolumny, bo szuka
     obu wariantów id (patrz tam). *}
  <div id="opc-payment-confirmation-wrap">
    <div id="opc-payment-confirmation" class="js-opc-payment-confirmation">
      <button class="q-btn q-btn--primary q-btn--lg q-ordersum__pay" type="button" id="opc-pay-button" disabled>
        <span class="spinner-border spinner-border-sm me-2 d-none" aria-hidden="true" data-opc-pay-spinner></span>
        {* Kwota tylko przy aktywnym przycisku, jak w makiecie kasy. `#opc-pay-amount`
           zostaje, bo `opc-submit.js` modułu wpisuje do niego sumę po każdej
           zmianie koszyka; chowa go CSS według klasy `disabled`. *}
        {l s='Order and pay' d='Shop.Theme.Checkout'}<span class="q-ordersum__pay-amount"> · <span id="opc-pay-amount">{$cart.totals.total.value}</span></span>
      </button>
      <p class="q-ordersum__hint">{l s='The button unlocks once you complete the order steps.' d='Shop.Theme.Checkout'}</p>
    </div>

    {* Zgoda na politykę prywatności (`psgdpr`) i klauzula informacyjna
       (`ps_dataprivacy`), pod przyciskiem. Ani jedna,
       ani druga nie jest zgodą do zaznaczenia: przetwarzanie danych do
       realizacji zamówienia nie jest wyborem klienta (RODO art. 6 ust. 1
       lit. b). Treść zostaje widoczna i dalej edytowalna w natywnych
       ekranach ustawień tych modułów; nic tu nie jest dopisane na sztywno.
       W środku `#opc-payment-confirmation-wrap`, bo tylko ten węzeł (i
       `#conditions-to-approve`) `checkout-summary.js` przenosi do kolumny
       zamówienia na szerokim ekranie. *}
    {* `additionalCustomerFields` to płaskie tablice (nie obiekty `FormField`)
       kluczowane `modul_nazwaPola`.
       `name`/`label` to klucze tablicy, nie metody. Kolejność w bloku
       ustalona z nazwy, nie z kolejności w tablicy: najpierw `psgdpr`
       (zgoda na politykę prywatności), potem `customer_privacy` (klauzula). *}
    {assign var="psgdprLabel" value=""}
    {assign var="customerPrivacyLabel" value=""}
    {foreach from=$additionalCustomerFields|default:[] item="field"}
      {if $field.name == 'psgdpr'}
        {assign var="psgdprLabel" value=$field.label}
      {elseif $field.name == 'customer_privacy'}
        {assign var="customerPrivacyLabel" value=$field.label}
      {/if}
    {/foreach}
    {* Klauzula informacyjna z Quince CMP (`hookDisplayCustomerAccountForm`).
       Zawsze, także dla zalogowanego klienta, któremu kasa nie pokazuje
       formularza danych, a więc i hooka formularza. `mod` zawęża wywołanie
       do jednego modułu: inne moduły podpięte pod ten hook dokładają pola
       formularza konta, które tu nie mają czego szukać. *}
    {* Zalogowany klient nie dostaje formularza danych, więc i pola psgdpr
       z tekstem o polityce prywatności. `qcmp_privacy` prosi Quince CMP
       o ten sam tekst nad klauzulą. Gość ma go już wyżej, z pola psgdpr. *}
    {assign var="qPrywatnosc" value=($customer.is_logged && $psgdprLabel == '')}
    {capture name="qKlauzula"}{hook h='displayCustomerAccountForm' mod='quince_cmp' qcmp_privacy=$qPrywatnosc}{/capture}
    {if $psgdprLabel|default:'' || $customerPrivacyLabel|default:'' || $smarty.capture.qKlauzula|trim}
      <div class="q-ordersum__clause">
        {* `div`, nie `p`: treść z panelu bywa własnym akapitem (`<p>`
           z edytora), a akapit w akapicie przeglądarka rozbija i tekst
           wypadał spod stylu klauzuli, pochylony (`<em>` ps_dataprivacy). *}
        {if $psgdprLabel|default:''}<div class="q-ordersum__clause-part">{$psgdprLabel nofilter}</div>{/if}
        {if $customerPrivacyLabel|default:''}<div class="q-ordersum__clause-part">{$customerPrivacyLabel nofilter}</div>{/if}
        {* Klauzula zwinięta do trzech wierszy z „Rozwiń” na końcu: cała
           zajmowała większość wysokości kolumny, przez co kolumna rzadko
           mieściła się w oknie i nie mogła się przyklejać. Bez JavaScriptu
           przycisk zostaje ukryty, a klauzula cała. *}
        {if $smarty.capture.qKlauzula|trim}
          <div class="q-ordersum__clamp" data-q-clamp>{$smarty.capture.qKlauzula nofilter}</div>
          <button type="button" class="q-linkbtn q-ordersum__more" data-q-clamp-toggle hidden
                  data-more="{l s='Expand' d='Shop.Theme.Actions'}"
                  data-less="{l s='Collapse' d='Shop.Theme.Actions'}">{l s='Expand' d='Shop.Theme.Actions'}</button>
        {/if}
      </div>
    {/if}
  </div>

  {hook h='displayPaymentByBinaries'}
</div>
