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
