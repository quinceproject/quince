(function () {
    'use strict';

    /* Kursor "pointer" ze stylu obejmuje całą kartę, ale klikalny `<label>`
       rdzenia mniej. Dla płatności owija samą nazwę metody, pomijając
       resztę karty. Dla przewoźnika owija treść, ale nie dopełnienie wokół
       niej (karta ma padding, którego label nie wypełnia), więc brzegi karty
       też nie reagują na klik. */
    document.addEventListener('click', function (zdarzenie) {
        var karta = zdarzenie.target.closest('.payment-option, .delivery-option__item');
        if (!karta) return;

        if (zdarzenie.target.closest('label, input, a, button, textarea, select')) return;

        var radio = karta.querySelector('input[type="radio"]');
        if (radio && !radio.checked) radio.click();
    });

    /* Pole, którego zmiana to przejście pod adres rdzenia (np. „Faktura na inne
       dane”: rdzeń przełącza to parametrem `use_same_address` adresu kasy).
       Pole wygląda jak w makiecie, a działa jak dawny odnośnik; adres w polu
       to stan po zmianie, więc przejście w obie strony. */
    document.addEventListener('change', function (zdarzenie) {
        var pole = zdarzenie.target.closest('input[data-q-navigate]');
        if (!pole) return;

        window.location.href = pole.getAttribute('data-q-navigate');
    });

    /* Pole o znaczeniu odwrotnym do ukrytego pola modułu (OPC: widoczne
       „Faktura na inne dane”, ukryte `use_same_address` = ten sam adres).
       Zmiana widocznego ustawia ukryte na wartość przeciwną i wysyła
       `change`, którego moduł słucha na `body`. Moduł po przeładowaniu sekcji
       sam przywraca stan swojego pola, więc po każdej podmianie treści
       widoczne pole dostaje stan odwrotny do ukrytego. */
    document.addEventListener('change', function (zdarzenie) {
        var pole = zdarzenie.target.closest('input[data-q-invert]');
        if (!pole) return;

        var ukryte = document.getElementById(pole.getAttribute('data-q-invert'));
        if (!ukryte) return;

        ukryte.checked = !pole.checked;
        ukryte.dispatchEvent(new Event('change', { bubbles: true }));
    });

    var zsynchronizujOdwrotne = function () {
        document.querySelectorAll('input[data-q-invert]').forEach(function (pole) {
            var ukryte = document.getElementById(pole.getAttribute('data-q-invert'));
            if (ukryte) pole.checked = !ukryte.checked;
        });
    };

    var sekcjaAdresow = document.querySelector('.js-opc-addresses-section');
    if (sekcjaAdresow && typeof MutationObserver === 'function') {
        new MutationObserver(zsynchronizujOdwrotne).observe(sekcjaAdresow, { childList: true, subtree: true });
    }

    /* OPC, okno nowego adresu: moduł przy otwarciu czyści wszystkie pola, także
       kraj (`resetModalFields`), a panel przy pierwszym zamówieniu ma kraj
       sklepu już wybrany. Zapamiętujemy kraj, który serwer wyrenderował
       w oknie, i po otwarciu PUSTEGO okna wstawiamy go z powrotem, ze zmianą
       przez jQuery: moduł odświeża wtedy pola kraju tak jak przy ręcznym
       wyborze. Okno edycji ma własny kraj z adresu i tu nic nie zmieniamy. */
    var krajeOkien = {};
    document.querySelectorAll('#modal-delivery, #modal-invoice').forEach(function (okno) {
        var kraj = okno.querySelector('select[name$="id_country"]');
        if (kraj && kraj.value) krajeOkien[okno.id] = kraj.value;
    });

    if (window.jQuery) {
        window.jQuery(document).on('shown.bs.modal', '#modal-delivery, #modal-invoice', function () {
            var kraj = this.querySelector('select[name$="id_country"]');
            var domyslny = krajeOkien[this.id];
            if (!kraj || kraj.value || !domyslny) return;

            window.jQuery(kraj).val(domyslny).trigger('change');
        });

        /* Tytuł okna: moduł podmienia go tylko w `.modal-header h2`, a nasze
           okno ma nagłówek `q-modal__head`. Ustawiamy go sami z `data-title-*`
           okna, według `data-type` przycisku, który je otworzył. */
        window.jQuery(document).on('show.bs.modal', '#modal-delivery, #modal-invoice', function (zdarzenie) {
            var tytul = this.querySelector('.q-modal__title');
            var przycisk = zdarzenie.relatedTarget;
            if (!tytul || !przycisk) return;

            var tekst = this.getAttribute(przycisk.getAttribute('data-type') === 'edit' ? 'data-title-edit' : 'data-title-new');
            if (tekst) tytul.textContent = tekst;
        });
    }

    /* Odnośnik odsłaniający pole (np. „+ Dodaj uwagi do zamówienia”): pokazuje
       wskazany blok, sam znika i przenosi kursor do pierwszego pola w bloku. */
    document.addEventListener('click', function (zdarzenie) {
        var przycisk = zdarzenie.target.closest('[data-q-reveal]');
        if (!przycisk) return;

        var blok = document.getElementById(przycisk.getAttribute('data-q-reveal'));
        if (!blok) return;

        blok.hidden = false;
        przycisk.hidden = true;

        var pole = blok.querySelector('textarea, input, select');
        if (pole) pole.focus();
    });
}());
