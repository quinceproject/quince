/* ===================================================================
   Quince: składanie sekcji stopki na wąskich ekranach

   Cztery kolumny odnośników ustawione jedna pod drugą dają na telefonie
   bardzo długi ogon strony: klient przewija kilka ekranów samych linków,
   zanim dojedzie do końca. Na wąskim ekranie zwijamy więc każdą sekcję do
   samej nazwy i rozwijamy tę, którą klient wskaże.

   Bez JavaScriptu stopka zostaje rozwinięta w całości: dłuższa, ale w pełni
   czytelna i klikalna. Zwijanie jest udogodnieniem, nie warunkiem działania.

   Sekcją jest kolumna, jeśli sprzedawca nadał jej nazwę; jeśli nie, sekcją
   staje się każdy blok modułu z własnym nagłówkiem. Dzięki temu nazwa nie
   dubluje się z nagłówkiem bloku, który pod nią stoi.

   Kolumna z danymi firmy nie składa się nigdy: adres i telefon to jedyne
   rzeczy w stopce, których klient szuka od razu.
   =================================================================== */

(function () {
    'use strict';

    var PROG = '(max-width: 767px)';

    // Nagłówki, jakimi opisują się bloki: własne szablony motywu oraz to,
    // czym posługują się moduły PrestaShopa.
    var NAGLOWKI = 'h1, h2, h3, h4, h5, h6, .h1, .h2, .h3, .h4, .h5, .h6,'
        + ' .block-title, .footer-block__title';

    /** Nagłówek sekcji, o ile stoi bezpośrednio w niej, a nie w jej wnętrzu. */
    function tytulSekcji(element) {
        var dzieci = element.children;

        for (var i = 0; i < dzieci.length; i++) {
            if (dzieci[i].matches(NAGLOWKI)) {
                return dzieci[i];
            }
        }

        return null;
    }

    /**
     * Zawartość sekcji trafia do jednego pojemnika: bez niego nie ma czego
     * animować, bo rodzeństwa nagłówka jest kilka i każde ma własną wysokość.
     */
    function zbudujSekcje(element, tytul) {
        var fold = document.createElement('div');
        fold.className = 'q-footer__fold';

        while (tytul.nextSibling) {
            fold.appendChild(tytul.nextSibling);
        }

        if (!fold.childNodes.length) {
            return null;
        }

        element.appendChild(fold);
        element.classList.add('q-footer__sect');
        tytul.classList.add('q-footer__sect-trigger');

        return { element: element, tytul: tytul, fold: fold };
    }

    /** Sekcje stopki w kolejności, w jakiej stoją na stronie. */
    function znajdzSekcje(stopka) {
        var out = [];

        stopka.querySelectorAll('.q-footer__col').forEach(function (kolumna) {
            // Dane firmy zostają otwarte, po to tu są.
            if (kolumna.classList.contains('q-footer__col--wide')) {
                return;
            }

            var tytul = tytulSekcji(kolumna);

            if (tytul) {
                var sekcja = zbudujSekcje(kolumna, tytul);

                if (sekcja) {
                    out.push(sekcja);
                }

                return;
            }

            // Kolumna bez własnej nazwy: składa się każdy blok osobno.
            var nav = kolumna.querySelector('.q-footer__nav');

            if (!nav) {
                return;
            }

            Array.prototype.forEach.call(nav.children, function (blok) {
                var naglowek = blok.matches(NAGLOWKI) ? null : blok.querySelector(NAGLOWKI);

                if (!naglowek || naglowek.parentNode !== blok) {
                    return;
                }

                var sekcja = zbudujSekcje(blok, naglowek);

                if (sekcja) {
                    out.push(sekcja);
                }
            });
        });

        return out;
    }

    /**
     * Na wąskim ekranie nagłówek dostaje w środek przycisk, który zwija sekcję.
     * Nagłówek zostaje nagłówkiem: rola przycisku nadana samemu nagłówkowi
     * zabierałaby czytnikom ekranu (i agentom) jego znaczenie. Przycisk daje
     * obsługę klawiatury bez własnego kodu.
     *
     * Odnośnik i przyciski modułów zostają poza naszym przyciskiem, bo element
     * klikalny w przycisku jest niedozwolony. Gdy cały tekst nagłówka siedzi
     * w odnośniku, przycisk jest samym znakiem rozwinięcia z nazwą dla czytnika.
     */
    function wstawPrzycisk(sekcja) {
        if (sekcja.przycisk) {
            return;
        }

        var przycisk = document.createElement('button');
        przycisk.type = 'button';
        przycisk.className = 'q-footer__sect-btn';
        przycisk.setAttribute('aria-expanded', 'false');
        przycisk.setAttribute('aria-controls', sekcja.fold.id);

        var wezly = Array.prototype.filter.call(sekcja.tytul.childNodes, function (wezel) {
            return !(wezel.nodeType === 1 && wezel.matches('a, button'));
        });

        var tekst = wezly.filter(function (wezel) {
            return wezel.textContent.trim() !== '';
        });

        // Przycisk staje tam, gdzie był tekst nagłówka, żeby po zdjęciu
        // przycisku treść wróciła w tej samej kolejności. Bez tekstu (nazwa
        // w odnośniku) przycisk ze znakiem rozwinięcia idzie na koniec.
        sekcja.tytul.insertBefore(przycisk, tekst[0] || null);
        wezly = tekst;
        wezly.forEach(function (wezel) {
            przycisk.appendChild(wezel);
        });

        if (!przycisk.textContent.trim()) {
            var link = sekcja.tytul.querySelector('a');
            przycisk.setAttribute('aria-label', (link ? link.textContent : sekcja.tytul.textContent).trim());
        }

        sekcja.przycisk = przycisk;
    }

    /** Szeroki ekran: treść wraca z przycisku do nagłówka, przycisk znika. */
    function zdejmijPrzycisk(sekcja) {
        var przycisk = sekcja.przycisk;

        if (!przycisk) {
            return;
        }

        while (przycisk.firstChild) {
            sekcja.tytul.insertBefore(przycisk.firstChild, przycisk);
        }

        przycisk.remove();
        sekcja.przycisk = null;
    }

    function otworz(sekcja) {
        sekcja.element.classList.add('is-open');
        sekcja.przycisk.setAttribute('aria-expanded', 'true');
        // Wysokość mierzona, a nie z góry przyjęta: lista ośmiu odnośników
        // i lista dwóch nie mieszczą się w tej samej liczbie.
        sekcja.fold.style.maxHeight = sekcja.fold.scrollHeight + 'px';
    }

    function zamknij(sekcja) {
        sekcja.element.classList.remove('is-open');
        sekcja.przycisk.setAttribute('aria-expanded', 'false');
        sekcja.fold.style.maxHeight = '';
    }

    function setup(stopka) {
        var sekcje = znajdzSekcje(stopka);

        if (!sekcje.length) {
            return;
        }

        var media = window.matchMedia(PROG);

        sekcje.forEach(function (sekcja, i) {
            sekcja.fold.id = sekcja.fold.id || 'q-footer-fold-' + (i + 1);
            sekcja.przycisk = null;

            // Słuchamy na nagłówku: klik w przycisk do niego dochodzi, a przycisk
            // powstaje i znika przy każdej zmianie szerokości ekranu.
            sekcja.tytul.addEventListener('click', function (e) {
                if (!media.matches || !sekcja.przycisk || !sekcja.przycisk.contains(e.target)) {
                    return;
                }

                if (sekcja.element.classList.contains('is-open')) {
                    zamknij(sekcja);
                } else {
                    otworz(sekcja);
                }
            });
        });

        function przelacz() {
            if (media.matches) {
                stopka.classList.add('q-footer--folded');

                sekcje.forEach(function (sekcja) {
                    wstawPrzycisk(sekcja);
                    sekcja.przycisk.setAttribute('aria-expanded', 'false');
                    sekcja.fold.style.maxHeight = '';
                    sekcja.element.classList.remove('is-open');
                });

                return;
            }

            // Szeroki ekran: stopka wraca do czterech kolumn, więc nagłówek
            // traci przycisk, a treść przestaje mieć limit wysokości.
            stopka.classList.remove('q-footer--folded');

            sekcje.forEach(function (sekcja) {
                zdejmijPrzycisk(sekcja);
                sekcja.fold.style.maxHeight = '';
                sekcja.element.classList.remove('is-open');
            });
        }

        przelacz();

        if (typeof media.addEventListener === 'function') {
            media.addEventListener('change', przelacz);
        } else if (typeof media.addListener === 'function') {
            media.addListener(przelacz);
        }
    }

    /**
     * Powrót na górę strony. Przycisk czeka schowany, aż będzie po co wracać.
     * Pokazany od pierwszego piksela przewinięcia zasłaniałby treść bez powodu.
     */
    function powrot(przycisk) {
        var czeka = false;

        function sprawdz() {
            czeka = false;
            przycisk.classList.toggle('is-shown', window.scrollY > 300);
        }

        window.addEventListener('scroll', function () {
            if (czeka) {
                return;
            }

            // Sprawdzenie raz na klatkę: zdarzenie przewijania potrafi paść
            // kilkadziesiąt razy na sekundę, a klasa zmienia się najwyżej raz.
            czeka = true;
            window.requestAnimationFrame(sprawdz);
        }, { passive: true });

        przycisk.addEventListener('click', function () {
            window.scrollTo({ top: 0, behavior: 'smooth' });
        });

        sprawdz();
    }

    if (window.Quince && typeof window.Quince.register === 'function') {
        window.Quince.register('[data-q-footer]', setup);
        window.Quince.register('[data-q-totop]', powrot);
    }
})();
