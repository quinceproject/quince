{**
 * For the full copyright and license information, please view the
 * LICENSE.md file that was distributed with this source code.
 *}
{* Własna klasa zamiast `ps-emailsubscription`: od wersji 3.0.2 moduł przejmuje
   wysyłkę formularzy w `.ps-emailsubscription` i `.block_newsletter` i wysyła je
   w tle. Formularz motywu ma iść zwykłym POST-em: wtedy pokazuje komunikat
   o potwierdzeniu zapisu (Quince CMP), a strażnik formularza zdąży dodać pola. *}
<section class="q-newsletter bg-body-tertiary py-3 py-lg-4" id="emailsubscription_anchor_{$hookName}">
  <div class="container">
    <div class="row justify-content-center">
      <p class="h3 col-lg-4">
        {l s='Get our latest news and special sales' d='Shop.Theme.Global'}
      </p>

      <form class="col-lg-6" action="{$urls.current_url}#emailsubscription_anchor_{$hookName}" method="post">
        {if $msg}
          <div class="alert {if $nw_error}alert-danger{else}alert-success{/if} alert-dismissible fade show mb-2" role="alert" tabindex="0">
            {* Zapis czeka na kliknięcie w link z maila (Quince CMP): komunikat
               modułu „zapisano” byłby nieprawdą. *}
            {if !$nw_error && !empty($qcmp_confirm_newsletter)}
              {l s='Check your inbox: we have sent you a link to confirm your newsletter subscription.' d='Shop.Theme.Global'}
            {else}
              {$msg}
            {/if}
            <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
          </div>
        {/if}
        <div class="d-flex gap-2 align-items-center mb-2">
          <label for="emailsubscription_input" class="visually-hidden">{l s='Your email address' d='Modules.Emailsubscription.Shop'}</label>
          <input class="form-control flex-grow-1" type="email" name="email" value="{$value}" placeholder="{l s='Your email address' d='Modules.Emailsubscription.Shop'}" id="emailsubscription_input" autocomplete="email" required />
          <input class="btn btn-primary" type="submit" name="submitNewsletter" value="{l s='Subscribe' d='Shop.Theme.Actions'}" aria-label="{l s='Subscribe to our newsletter' d='Modules.Emailsubscription.Shop'}" />
        </div>
        {capture name="display_gdpr_consent"}{hook h='displayGDPRConsent' id_module=$id_module}{/capture}
        {if isset($smarty.capture.display_gdpr_consent) && $smarty.capture.display_gdpr_consent}
          <div class="fs-6 mb-2">
            {$smarty.capture.display_gdpr_consent nofilter}
          </div>
        {/if}

        {if $conditions}
          <p class="fs-6 text-body-secondary mb-0">{$conditions}</p>
        {/if}

        {hook h='displayNewsletterRegistration'}

        {include file='_partials/form-guard.tpl' form_id='newsletter'}

        <input type="hidden" value="{$hookName}" name="blockHookName" />
        <input type="hidden" name="action" value="0" />
      </form>
    </div>
  </div>
</section>
