/**
 * Quince: pole wyboru z własną listą.
 *
 * Nakładka na listę pozycji: otwieranie, wybór, klawiatura. Sama nie decyduje,
 * co się dzieje po wyborze: pozycje są odnośnikami albo przyciskami i robią
 * swoje. Dzięki temu bez JavaScriptu wszystko dalej działa, tylko lista stoi
 * rozwinięta.
 *
 * Nasłuchy siedzą na dokumencie, a nie na polach: rdzeń PrestaShopa podmienia
 * kawałki listingu przy zawężaniu, więc pole sortowania po każdej zmianie
 * filtrów jest nowym węzłem i wcześniejsze nasłuchy zniknęłyby razem ze starym.
 */
(function () {
    'use strict';

    function pole(wezel) {
        return wezel.closest('[data-q-select]');
    }

    function lista(p) {
        return p.querySelector('[data-q-select-list]');
    }

    function przycisk(p) {
        return p.querySelector('[data-q-select-button]');
    }

    function opcje(p) {
        return [].slice.call(p.querySelectorAll('[data-q-select-option]'));
    }

    function zamknij(p, wracamNaPrzycisk) {
        var l = lista(p);
        var b = przycisk(p);

        if (!l || !b) {
            return;
        }

        l.hidden = true;
        b.setAttribute('aria-expanded', 'false');

        if (wracamNaPrzycisk) {
            b.focus();
        }
    }

    function otworz(p) {
        var l = lista(p);
        var b = przycisk(p);

        if (!l || !b) {
            return;
        }

        /* Inne otwarte pole zamykamy: dwie rozwinięte listy naraz zasłaniają
           się nawzajem. */
        document.querySelectorAll('[data-q-select]').forEach(function (inne) {
            if (inne !== p) {
                zamknij(inne, false);
            }
        });

        l.hidden = false;
        b.setAttribute('aria-expanded', 'true');

        var wybrana = opcje(p).filter(function (o) {
            return o.getAttribute('aria-selected') === 'true';
        })[0];

        (wybrana || opcje(p)[0] || b).focus();
    }

    /* --- pole formularza (`_partials/form-select.tpl`) ---
       W środku pola stoi schowany prawdziwy `<select>`: to on idzie
       z formularzem i na nim działa rdzeń. Wybór z listy wpisuje do niego
       wartość i wywołuje `change`, na który rdzeń przeładowuje pola adresu
       po zmianie kraju (jQuery łapie także zdarzenia wywołane z kodu). */

    function natywny(p) {
        return p.querySelector('select[data-q-select-native]');
    }

    /* Napis na przycisku i zaznaczona pozycja za wartością selecta. Wołane
       po wyborze z listy i po każdej zmianie selecta z zewnątrz
       (autouzupełnianie przeglądarki, skrypt modułu). */
    function odswiez(p) {
        var s = natywny(p);
        var napis = p.querySelector('[data-q-select-label]');

        if (!s || !napis) {
            return;
        }

        opcje(p).forEach(function (o) {
            o.setAttribute('aria-selected', o.getAttribute('data-value') === s.value ? 'true' : 'false');
        });

        var wybrana = s.options[s.selectedIndex];

        if (wybrana) {
            napis.textContent = wybrana.textContent.trim();
            napis.title = napis.textContent;
        }
    }

    function wybierz(o) {
        var p = pole(o);
        var s = p ? natywny(p) : null;

        if (!s) {
            return;
        }

        var zmiana = s.value !== o.getAttribute('data-value');

        s.value = o.getAttribute('data-value');
        odswiez(p);
        zamknij(p, true);

        if (zmiana) {
            s.dispatchEvent(new Event('change', { bubbles: true }));
            s.dispatchEvent(new Event('input', { bubbles: true }));
        }
    }

    document.addEventListener('change', function (zdarzenie) {
        var s = zdarzenie.target;

        if (s.matches && s.matches('select[data-q-select-native]')) {
            odswiez(pole(s));
        }
    });

    /* Walidacja kasy przenosi ognisko na pierwsze złe pole. Schowany select
       oddaje je przyciskowi, który klient widzi. */
    document.addEventListener('focusin', function (zdarzenie) {
        var s = zdarzenie.target;

        if (s.matches && s.matches('select[data-q-select-native]')) {
            var b = przycisk(pole(s));

            if (b) {
                b.focus();
            }
        }
    });

    document.addEventListener('click', function (zdarzenie) {
        var o = zdarzenie.target.closest('[data-q-select-option][data-value]');

        if (o) {
            wybierz(o);
            return;
        }

        var b = zdarzenie.target.closest('[data-q-select-button]');

        if (b) {
            var p = pole(b);

            if (p) {
                if (lista(p) && lista(p).hidden) {
                    otworz(p);
                } else {
                    zamknij(p, true);
                }
            }

            return;
        }

        /* Kliknięcie poza polem zamyka, to najczęstszy odruch wyjścia. */
        document.querySelectorAll('[data-q-select]').forEach(function (p) {
            if (!p.contains(zdarzenie.target)) {
                zamknij(p, false);
            }
        });
    });

    document.addEventListener('keydown', function (zdarzenie) {
        var cel = zdarzenie.target;
        var p = cel.closest ? cel.closest('[data-q-select]') : null;

        if (!p) {
            return;
        }

        var wszystkie = opcje(p);
        var i = wszystkie.indexOf(cel);

        if (cel.closest('[data-q-select-button]')) {
            if (zdarzenie.key === 'ArrowDown' || zdarzenie.key === 'Enter' || zdarzenie.key === ' ') {
                zdarzenie.preventDefault();

                if (lista(p) && lista(p).hidden) {
                    otworz(p);
                }
            }

            return;
        }

        if (i === -1) {
            return;
        }

        if (zdarzenie.key === 'ArrowDown') {
            zdarzenie.preventDefault();
            (wszystkie[i + 1] || wszystkie[0]).focus();
        } else if (zdarzenie.key === 'ArrowUp') {
            zdarzenie.preventDefault();
            (wszystkie[i - 1] || wszystkie[wszystkie.length - 1]).focus();
        } else if (zdarzenie.key === 'Escape') {
            zamknij(p, true);
        } else if (zdarzenie.key.length === 1 && !zdarzenie.ctrlKey && !zdarzenie.metaKey && !zdarzenie.altKey) {
            /* Litera skacze do następnej pozycji na tę literę, jak w natywnej
               liście: krajów jest kilkadziesiąt i strzałkami się ich nie
               przewija. */
            var litera = zdarzenie.key.toLocaleLowerCase();
            var kolejne = wszystkie.slice(i + 1).concat(wszystkie.slice(0, i + 1));
            var cel2 = kolejne.filter(function (o) {
                return o.textContent.trim().toLocaleLowerCase().indexOf(litera) === 0;
            })[0];

            if (cel2) {
                zdarzenie.preventDefault();
                cel2.focus();
            }
        }
    });
}());
