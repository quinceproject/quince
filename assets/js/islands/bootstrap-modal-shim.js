/* ===================================================================
   Quince: zamiennik okna modalnego Bootstrapa

   Kilka szablonów przychodzących z rdzenia i z modułów (personalizacja
   produktu, zwrot zamówienia, adres w kasie jednostronicowej) rysuje okno
   znacznikami Bootstrapa (`data-bs-toggle="modal"`, `data-bs-dismiss="modal"`,
   czasem wprost `window.bootstrap.Modal`), bo tak wygląda ich oryginalny
   szablon. Quince nie ładuje JS Bootstrapa, ma własne okno na `<dialog>`
   (`.q-modal`, patrz `checkout-login.js` dla tej samej obsługi w szufladzie
   logowania). Zamiast przerabiać każdy szablon, podstawiamy pod te same
   zaczepy nasz mechanizm: okno samo musi być w znacznikach `<dialog
   class="q-modal">`, a tu tylko dopinamy otwieranie, zamykanie i obiekt
   `window.bootstrap.Modal`, którego niektóre moduły (np. ps_onepagecheckout)
   wprost sprawdzają przed użyciem jQuery.

   Wyspa: bez JavaScriptu przycisk nic nie robi. To nie jest awaria okna:
   samo okno w znacznikach `<dialog>` i tak nie ma jak się otworzyć bez JS,
   tak samo jak żadne inne okno w motywie.
   =================================================================== */

(function () {
    'use strict';

    var wyzwalacze = new WeakMap();

    /* Zdarzenia Bootstrapa: `show.bs.modal` (z `relatedTarget`, czyli przyciskiem,
       który otworzył okno), `shown.bs.modal`, `hide.bs.modal`, `hidden.bs.modal`.
       Moduły słuchają ich przez jQuery, np. ps_onepagecheckout dopiero po nich
       włącza pola okna adresu, rozpoznaje „nowy”/„edycja” i wypełnia formularz.
       Bez nich okno adresu w kasie jednostronicowej otwierało się z wyłączonymi
       polami. Wysyłamy je przez jQuery, gdy jest, a do tego zwykłym zdarzeniem
       DOM dla kodu bez jQuery.

       Pułapka: `jQuery(el).trigger('show.bs.modal')` po obsłudze wywołuje jako
       „domyślną akcję” metodę elementu o nazwie zdarzenia, czyli `dialog.show()`,
       które otwiera okno ZWYCZAJNIE (bez tła), a wtedy `showModal()` rzuca
       wyjątek. Na czas wysyłki zasłaniamy więc tę metodę na samym oknie.

       Zasłaniamy TYLKO metody. `hidden` (z `hidden.bs.modal`) to właściwość
       z setterem: przypisanie funkcji ustawiało oknu atrybut `hidden`, którego
       `delete` już nie zdejmował. Następne `showModal()` otwierało wtedy okno
       niewidoczne, a jako modalne blokowało kliknięcia na całej stronie. */
    function zdarzenie(okno, nazwa, wyzwalacz) {
        if (window.jQuery) {
            var ev = window.jQuery.Event(nazwa, { relatedTarget: wyzwalacz || null });
            var metoda = nazwa.split('.')[0];
            var zaslonieta = typeof okno[metoda] === 'function' && !Object.prototype.hasOwnProperty.call(okno, metoda);

            if (zaslonieta) okno[metoda] = function () {};
            try {
                window.jQuery(okno).trigger(ev);
            } finally {
                if (zaslonieta) delete okno[metoda];
            }
        } else if (typeof CustomEvent === 'function') {
            okno.dispatchEvent(new CustomEvent(nazwa, { bubbles: true, detail: { relatedTarget: wyzwalacz || null } }));
        }
    }

    function otworz(okno, wyzwalacz) {
        if (!okno || typeof okno.showModal !== 'function') return;
        if (okno.open) return;

        if (wyzwalacz) wyzwalacze.set(okno, wyzwalacz);
        zdarzenie(okno, 'show.bs.modal', wyzwalacz);
        /* `.q-modal--inline`: formularz w stronie (adres w kasie jednostronicowej),
           otwierany zwyczajnie, bez warstwy i bez blokowania reszty strony. */
        if (!okno.open) {
            if (wStronie(okno)) okno.show(); else okno.showModal();
        }
        /* Klasa `show`, jak u Bootstrapa: po niej moduły poznają, że okno jest
           otwarte (ps_onepagecheckout dopiero wtedy włącza przycisk „Zapisz”). */
        okno.classList.add('show');
        zdarzenie(okno, 'shown.bs.modal', wyzwalacz);

        var pole = okno.querySelector('input:not([type="hidden"]):not([disabled]), select, textarea');
        if (pole) pole.focus({ preventScroll: wStronie(okno) });
        if (wStronie(okno)) okno.scrollIntoView({ block: 'start', behavior: 'smooth' });
    }

    function wStronie(okno) {
        return okno.classList.contains('q-modal--inline');
    }

    function zamknij(okno) {
        if (!okno || typeof okno.close !== 'function') return;
        if (!okno.open) return;
        zdarzenie(okno, 'hide.bs.modal');
        okno.close();
    }

    function setup(okno) {
        if (okno.dataset.qModalGotowe) return;
        okno.dataset.qModalGotowe = '1';

        /* Kliknięcie w tło: przy <dialog> zdarzenie z ::backdrop przychodzi
           na samym oknie, więc rozpoznaje się je po celu kliknięcia
           (ten sam wzorzec, co w szufladzie logowania). */
        okno.addEventListener('click', function (zdarzenie) {
            if (zdarzenie.target === okno && !wStronie(okno)) zamknij(okno);
        });

        okno.addEventListener('close', function () {
            /* Także przy zamknięciu klawiszem Escape, które omija `zamknij()`. */
            okno.classList.remove('show');
            zdarzenie(okno, 'hidden.bs.modal');

            var wyzwalacz = wyzwalacze.get(okno);
            if (wyzwalacz) {
                wyzwalacz.focus();
                wyzwalacze.delete(okno);
            }
        });
    }

    function start() {
        document.querySelectorAll('dialog.q-modal').forEach(setup);
    }

    /* Otwieranie: `data-bs-toggle="modal" data-bs-target="#id"`, albo
       `href="#id"` tam, gdzie szablon moduł nie dał osobnego atrybutu celu. */
    document.addEventListener('click', function (zdarzenie) {
        var przycisk = zdarzenie.target.closest('[data-bs-toggle="modal"]');
        if (!przycisk) return;

        var cel = przycisk.getAttribute('data-bs-target') || przycisk.getAttribute('href');
        if (!cel || cel.charAt(0) !== '#') return;

        var okno = document.querySelector(cel);
        if (!okno || !okno.matches('dialog.q-modal')) return;

        zdarzenie.preventDefault();
        setup(okno);
        otworz(okno, przycisk);
    });

    /* Zamykanie: `data-bs-dismiss="modal"` wewnątrz otwartego okna. */
    document.addEventListener('click', function (zdarzenie) {
        var przycisk = zdarzenie.target.closest('[data-bs-dismiss="modal"]');
        if (!przycisk) return;

        var okno = przycisk.closest('dialog.q-modal');
        if (!okno) return;

        zdarzenie.preventDefault();
        zamknij(okno);
    });

    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', start);
    } else {
        start();
    }

    if (window.prestashop && typeof prestashop.on === 'function') {
        prestashop.on('changedCheckoutStep', start);
    }

    /* Obiekt zgodny z API Bootstrapa 5, na tyle, ile moduły faktycznie
       wywołują: `getOrCreateInstance(el).show()` i `getInstance(el).hide()`.
       Część szablonów (np. ps_onepagecheckout) sprawdza `window.bootstrap`
       przed sięgnięciem po wtyczkę jQuery. Ten obiekt wygrywa tę kontrolę
       i JS modułu dalej nie szuka Bootstrapa. */
    var instancje = new WeakMap();

    function Modal(okno) {
        this.okno = okno;
        setup(okno);
    }

    Modal.prototype.show = function () { otworz(this.okno); };
    Modal.prototype.hide = function () { zamknij(this.okno); };
    Modal.prototype.toggle = function () {
        if (this.okno.open) this.hide(); else this.show();
    };

    /* Bootstrap zwraca tu instancję tylko dla okna otwartego przez swoje API.
       U nas okno otwiera też zwykły przycisk (`data-bs-toggle`), bez instancji,
       a ps_onepagecheckout po zapisie adresu zamyka okno właśnie przez
       `getInstance(el).hide()`. Pusty wynik zostawiał formularz otwarty po
       udanym zapisie, więc dla naszego okna instancję tworzymy w locie. */
    Modal.getInstance = function (okno) {
        if (instancje.get(okno)) return instancje.get(okno);
        if (okno && okno.matches && okno.matches('dialog.q-modal')) return Modal.getOrCreateInstance(okno);
        return null;
    };

    Modal.getOrCreateInstance = function (okno) {
        var instancja = instancje.get(okno);
        if (!instancja) {
            instancja = new Modal(okno);
            instancje.set(okno, instancja);
        }
        return instancja;
    };

    window.bootstrap = window.bootstrap || {};
    if (!window.bootstrap.Modal) window.bootstrap.Modal = Modal;
}());
