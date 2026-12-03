/**
 * Quince: galeria produktu
 *
 * Przełączanie zdjęcia miniaturą i kropką, licznik, zanik na krawędziach pasa
 * miniatur oraz podgląd na wierzchu ze strzałkami, podpisem i własnym paskiem
 * miniatur.
 *
 * Bez tej wyspy strona pokazuje pierwsze zdjęcie i komplet miniatur, więc
 * produkt da się obejrzeć, tylko bez przełączania.
 *
 * Projekt: makieta strony produktu.
 */
(function () {
    'use strict';

    var FORMATY = [['avif', 'image/avif'], ['webp', 'image/webp']];

    /**
     * Wstawia zdjęcie do `<img>` w `<picture>`: `src` w JPEG i źródło dla
     * każdego formatu, który sklep wygenerował. Źródła budujemy od nowa, bo
     * przeglądarka bierze pierwsze pasujące `<source>`, a nie `src`: sama
     * podmiana `src` zostawiłaby na ekranie poprzednie zdjęcie.
     *
     * @param {HTMLImageElement} obraz
     * @param {{duze: string, webp?: string, avif?: string}} adresy
     */
    function ustawZdjecie(obraz, adresy) {
        var oprawa = obraz.parentNode;

        if (oprawa && oprawa.tagName === 'PICTURE') {
            [].slice.call(oprawa.querySelectorAll('source')).forEach(function (zrodlo) {
                oprawa.removeChild(zrodlo);
            });

            FORMATY.forEach(function (format) {
                if (!adresy[format[0]]) {
                    return;
                }

                var zrodlo = document.createElement('source');

                zrodlo.type = format[1];
                zrodlo.srcset = adresy[format[0]];
                oprawa.insertBefore(zrodlo, obraz);
            });
        }

        obraz.setAttribute('src', adresy.duze);
    }

    /** Adres źródła danego formatu w `<picture>` wokół obrazka, albo pusty. */
    function zrodloObrazka(obraz, typ) {
        var oprawa = obraz && obraz.parentNode;
        var zrodlo = oprawa && oprawa.tagName === 'PICTURE'
            ? oprawa.querySelector('source[type="' + typ + '"]')
            : null;

        return zrodlo ? zrodlo.getAttribute('srcset') : '';
    }

    Quince.register('[data-q-gallery]', function (galeria) {
        var kadr = galeria.querySelector('[data-q-frame]');
        var zdjecie = galeria.querySelector('[data-q-photo]');
        var licznik = galeria.querySelector('[data-q-counter]');
        var pas = galeria.querySelector('.q-gallery__thumbs');
        var miniatury = [].slice.call(galeria.querySelectorAll('[data-q-thumbnail]'));
        var kropki = [].slice.call(galeria.querySelectorAll('[data-q-dot]'));

        if (!zdjecie || !kadr) {
            return;
        }

        var teraz = 0;

        /* Zanik przy tej krawędzi, za którą została jeszcze miniatura. Zapas 2 px,
           bo przewijanie bywa ułamkowe i porównanie na styk migotałoby. */
        function odswiezZanik() {
            if (!pas) {
                return;
            }

            var zapas = pas.scrollWidth - pas.clientWidth;

            pas.classList.toggle('has-left', pas.scrollLeft > 2);
            pas.classList.toggle('has-right', zapas > 2 && pas.scrollLeft < zapas - 2);
        }

        if (pas) {
            pas.addEventListener('scroll', odswiezZanik, { passive: true });
            window.addEventListener('resize', odswiezZanik);
            odswiezZanik();
        }

        function zaznacz(grupa, numer) {
            grupa.forEach(function (element, i) {
                var wybrany = i === numer;

                element.classList.toggle('is-active', wybrany);

                if (wybrany) {
                    element.setAttribute('aria-current', 'true');
                } else {
                    element.removeAttribute('aria-current');
                }
            });
        }

        /* -- filmy --
           Film jest kolejna pozycja tego samego pasa miniatur, a nie osobnym
           mechanizmem: klient przechodzi miedzy zdjeciem a filmem jednym
           klknieciem, tak samo jak miedzy zdjeciami. */

        var panelWideo = galeria.querySelector('[data-q-video]');
        var poster = galeria.querySelector('[data-q-poster]');
        var gniazdo = galeria.querySelector('[data-q-slot]');
        var przyciskGraj = galeria.querySelector('[data-q-play]');
        var powieksz = galeria.querySelector('[data-q-zoom]');
        var wybranyFilm = null;

        function czyFilm(mini) {
            return mini.getAttribute('data-q-type') === 'video';
        }

        /**
         * Plakat Vimeo. YouTube oddaje obrazek wprost z identyfikatora, Vimeo
         * dopiero po pytaniu, wiec pytamy raz i tylko wtedy, gdy taki film jest
         * w galerii. Brak odpowiedzi zostawia sam przycisk odtwarzania.
         */
        function dociagnijPlakat(mini) {
            if (mini.getAttribute('data-q-provider') !== 'vimeo' || mini.dataset.qFetched) {
                return;
            }

            mini.dataset.qFetched = '1';

            fetch('https://vimeo.com/api/oembed.json?url=' + encodeURIComponent(mini.getAttribute('data-q-url')))
                .then(function (o) { return o.ok ? o.json() : null; })
                .then(function (dane) {
                    if (!dane || !dane.thumbnail_url) {
                        return;
                    }

                    mini.setAttribute('data-q-poster', dane.thumbnail_url);

                    var obraz = mini.querySelector('img');
                    if (!obraz) {
                        obraz = document.createElement('img');
                        obraz.loading = 'lazy';
                        obraz.alt = '';
                        mini.insertBefore(obraz, mini.firstChild);
                    }
                    obraz.src = dane.thumbnail_url;

                    if (wybranyFilm === mini && poster) {
                        poster.src = dane.thumbnail_url;
                    }
                })
                .catch(function () { /* brak plakatu nie psuje odtwarzania */ });
        }

        /**
         * Wstawia ramke dostawcy.
         *
         * Ramka lezy gotowa w szablonie, bo modul zgod przepisuje adresy ramek
         * w kodzie strony: zbudowana dopiero tutaj ominelaby decyzje
         * odwiedzajacego. Gdy jest zablokowana, pytamy modul zgod i czekamy na
         * odpowiedz, zamiast pokazywac pusta ramke.
         */
        function wstawRamke(numer, doGniazda, panel) {
            if (!doGniazda) {
                return;
            }

            var wzor = galeria.querySelector('[data-q-video-frame="' + numer + '"]');
            if (!wzor) {
                return;
            }

            var ramka = wzor.content.firstElementChild.cloneNode(true);
            var kod = ramka.getAttribute('data-qc-code');
            var zgody = window.QuinceCMP;

            function pokazRamke() {
                doGniazda.innerHTML = '';

                if (ramka.hasAttribute('data-qc-src')) {
                    ramka.setAttribute('src', ramka.getAttribute('data-qc-src'));
                    ramka.removeAttribute('data-qc-src');
                }

                doGniazda.appendChild(ramka);

                if (panel) {
                    panel.classList.add('is-playing');
                }
            }

            if (!kod || !zgody || zgody.allowed(kod)) {
                pokazRamke();

                return;
            }

            zgody.whenAllowed(kod, pokazRamke);
            zgody.open();
        }

        function pokazFilm(mini) {
            wybranyFilm = mini;

            if (panelWideo) {
                panelWideo.hidden = false;
                panelWideo.classList.remove('is-playing');
            }

            if (gniazdo) {
                gniazdo.innerHTML = '';
            }

            if (poster) {
                poster.src = mini.getAttribute('data-q-poster') || '';
                poster.hidden = poster.src === '';
            }

            dociagnijPlakat(mini);

            zdjecie.hidden = true;
            galeria.classList.add('is-video');
        }

        function schowajFilm() {
            wybranyFilm = null;

            if (panelWideo) {
                panelWideo.hidden = true;
                panelWideo.classList.remove('is-playing');
            }

            if (gniazdo) {
                gniazdo.innerHTML = '';
            }

            zdjecie.hidden = false;
            galeria.classList.remove('is-video');
        }

        if (przyciskGraj) {
            przyciskGraj.addEventListener('click', function () {
                if (wybranyFilm) {
                    wstawRamke(wybranyFilm.getAttribute('data-q-film'), gniazdo, panelWideo);
                }
            });
        }

        /* ── powiększenie w kadrze (włącznik „Zoom on click”) ──
           Zachowanie przeniesione 1:1 z Flavora: kliknięcie powiększa 2,5 raza
           wokół punktu kliknięcia, ruch myszy przesuwa powiększony fragment,
           wyjście kursora z kadru wraca do środka, drugie kliknięcie, Esc albo
           zmiana zdjęcia pomniejsza. Tylko przy myszy: palcem nie da się
           „wodzić" po zdjęciu, więc ekran dotykowy dostaje podgląd na wierzchu. */
        var mysz = window.matchMedia ? window.matchMedia('(hover: hover) and (pointer: fine)') : null;

        function wKadrze() {
            return galeria.hasAttribute('data-q-inner-zoom')
                && !galeria.classList.contains('is-video')
                && !!mysz && mysz.matches;
        }

        function punkt(e) {
            var r = kadr.getBoundingClientRect();

            return ((e.clientX - r.left) / r.width) * 100 + '% ' + ((e.clientY - r.top) / r.height) * 100 + '%';
        }

        function pomniejsz() {
            if (!kadr.classList.contains('is-zoomed')) {
                return;
            }

            kadr.classList.remove('is-zoomed');
            zdjecie.style.transformOrigin = '';
        }

        function przelaczPowiekszenie(e) {
            if (kadr.classList.contains('is-zoomed')) {
                pomniejsz();

                return;
            }

            if (e) {
                zdjecie.style.transformOrigin = punkt(e);
            }

            kadr.classList.add('is-zoomed');
            dociagnijDuze();
        }

        /**
         * Kadr pokazuje `medium`, a 2,5 raza powiększony byłby rozmyty, więc
         * przy powiększeniu podmieniamy go na `large` bieżącego zdjęcia.
         * Najpierw pobieramy je w tle i podmieniamy dopiero gotowe: bez tego
         * kadr na chwilę pustoszał. Po pomniejszeniu duże zostaje (jest już
         * pobrane), a `medium` wraca dopiero przy zmianie zdjęcia.
         */
        function dociagnijDuze() {
            var mini = miniatury[teraz];
            var zrodlo = mini && !czyFilm(mini) ? mini : zdjecie;
            var adresy = {
                duze: zrodlo.getAttribute('data-q-large'),
                webp: zrodlo.getAttribute('data-q-large-webp'),
                avif: zrodlo.getAttribute('data-q-large-avif'),
            };

            if (!adresy.duze || zdjecie.getAttribute('src') === adresy.duze) {
                return;
            }

            // Pobieramy ten format, który wybierze `<picture>`: pierwszy z listy.
            var wstepne = new Image();

            wstepne.onload = function () {
                if (miniatury[teraz] === mini) {
                    ustawZdjecie(zdjecie, adresy);
                }
            };
            wstepne.src = adresy.avif || adresy.webp || adresy.duze;
        }

        kadr.addEventListener('mousemove', function (e) {
            if (kadr.classList.contains('is-zoomed')) {
                zdjecie.style.transformOrigin = punkt(e);
            }
        });

        kadr.addEventListener('mouseleave', function () {
            if (kadr.classList.contains('is-zoomed')) {
                zdjecie.style.transformOrigin = '50% 50%';
            }
        });

        document.addEventListener('keydown', function (e) {
            if (e.key === 'Escape') {
                pomniejsz();
            }
        });

        function pokaz(numer) {
            if (!miniatury.length) {
                return;
            }

            // Inne zdjęcie wchodzi w normalnej skali, jak we Flavorze.
            pomniejsz();

            teraz = (numer + miniatury.length) % miniatury.length;

            var mini = miniatury[teraz];

            zaznacz(miniatury, teraz);
            zaznacz(kropki, teraz);

            // Bieżąca miniatura staje na środku pasa: za nią widać następne
            // albo widać, że to koniec. Bez tego kliknięcie ostatniej widocznej
            // miniatury nie przesuwało pasa i nie było wiadomo, czy są dalsze.
            // Przy brzegach pasa przewijanie samo się zatrzymuje. Tylko w poziomie:
            // strona nie może skakać w pionie.
            if (pas && mini && pas.scrollWidth > pas.clientWidth) {
                var lewa = mini.offsetLeft - pas.offsetLeft;

                pas.scrollTo({ left: lewa - (pas.clientWidth - mini.offsetWidth) / 2, behavior: 'smooth' });
            }

            if (czyFilm(mini)) {
                pokazFilm(mini);
            } else {
                schowajFilm();

                // Kadr bierze `medium` (kwadrat w rozmiarze kadru); `large`
                // zostaje dla podglądu na wierzchu.
                ustawZdjecie(zdjecie, {
                    duze: mini.getAttribute('data-q-medium'),
                    webp: mini.getAttribute('data-q-medium-webp'),
                    avif: mini.getAttribute('data-q-medium-avif'),
                });
                zdjecie.setAttribute('width', mini.getAttribute('data-q-width'));
                zdjecie.setAttribute('height', mini.getAttribute('data-q-height'));
                zdjecie.setAttribute('alt', mini.getAttribute('data-q-caption') || '');
            }

            if (licznik) {
                // Licznik obejmuje wszystko, co jest w pasie: zdjęcia i filmy.
                // Osobne liczenie zdjęć dałoby „1 / 1" przy jednym zdjęciu
                // i jednym filmie, czyli mówiło, że nie ma nic dalej.
                licznik.textContent = (teraz + 1) + ' / ' + miniatury.length;
            }
        }

        // Film pierwszy w pasie: pokazujemy go od razu, tak jak pierwsze zdjecie.
        if (miniatury.length && czyFilm(miniatury[0])) {
            pokaz(0);
        }

        miniatury.forEach(function (mini, i) {
            mini.addEventListener('click', function () {
                pokaz(i);
            });
        });

        kropki.forEach(function (kropka, i) {
            kropka.addEventListener('click', function () {
                pokaz(i);
            });
        });

        /* Przesunięcie palcem po kadrze: w lewo następne zdjęcie, w prawo
           poprzednie. Liczy się tylko ruch wyraźnie poziomy; pionowy to
           przewijanie strony. Kliknięcie, które przeglądarka wysyła po
           przesunięciu, nie może otwierać podglądu. */
        var PROG = 40;
        var dotykX = null;
        var dotykY = 0;
        var poPrzesunieciu = false;

        kadr.addEventListener('touchstart', function (e) {
            if (e.touches.length !== 1 || miniatury.length < 2) {
                dotykX = null;

                return;
            }

            dotykX = e.touches[0].clientX;
            dotykY = e.touches[0].clientY;
        }, { passive: true });

        kadr.addEventListener('touchend', function (e) {
            if (dotykX === null) {
                return;
            }

            var dx = e.changedTouches[0].clientX - dotykX;
            var dy = e.changedTouches[0].clientY - dotykY;
            dotykX = null;

            if (Math.abs(dx) < PROG || Math.abs(dx) < Math.abs(dy) * 1.5) {
                return;
            }

            poPrzesunieciu = true;
            setTimeout(function () { poPrzesunieciu = false; }, 400);
            pokaz(teraz + (dx < 0 ? 1 : -1));
        }, { passive: true });

        /* ── podgląd na wierzchu ── */

        var podglad = document.querySelector('[data-q-lightbox]');

        if (!podglad || typeof podglad.showModal !== 'function') {
            return;
        }

        var duze = podglad.querySelector('[data-q-lightbox-img]');
        var podpis = podglad.querySelector('[data-q-lightbox-caption]');
        var pasekMini = podglad.querySelector('[data-q-lightbox-thumbs]');
        var wPodgladzie = 0;

        /* Spis zdjęć dla podglądu.

           Nie bierzemy go wprost z miniatur, bo miniatur bywa ZERO: PrestaShop
           pokazuje w galerii tylko zdjęcia przypisane do wybranego wariantu,
           a przy jednym zdjęciu na wariant pas miniatur w ogóle nie powstaje.
           Podgląd czytałby wtedy adres z niczego i otwierał się pusty: bez
           zdjęcia, bez miniatur i bez podpisu.

           Kadr istnieje zawsze, więc przy braku miniatur spis ma jedną pozycję
           zbudowaną z niego. */
        var zdjecia = miniatury.length
            ? miniatury.map(function (mini) {
                var mala = mini.querySelector('img');

                return {
                    duze: mini.getAttribute('data-q-large'),
                    webp: mini.getAttribute('data-q-large-webp'),
                    avif: mini.getAttribute('data-q-large-avif'),
                    podpis: (mini.getAttribute('data-q-caption') || '').trim(),
                    mala: mala ? mala.getAttribute('src') : '',
                    malaOprawa: mala && mala.parentNode.tagName === 'PICTURE' ? mala.parentNode : null,

                    // Film idzie do podglądu tak samo jak zdjęcie: bez tego
                    // miniatura filmu w pasku podglądu prowadziłaby do pustego
                    // obrazka z nazwą produktu zamiast do filmu.
                    film: czyFilm(mini) ? mini.getAttribute('data-q-film') : null,
                    plakat: mini.getAttribute('data-q-poster') || '',
                };
            })
            : [{
                // Kadr pokazuje `medium`; podgląd bierze `large` z atrybutów kadru.
                duze: zdjecie.getAttribute('data-q-large') || zdjecie.getAttribute('src'),
                webp: zdjecie.getAttribute('data-q-large-webp') || zrodloObrazka(zdjecie, 'image/webp'),
                avif: zdjecie.getAttribute('data-q-large-avif') || zrodloObrazka(zdjecie, 'image/avif'),
                podpis: (zdjecie.getAttribute('alt') || '').trim(),
                mala: zdjecie.getAttribute('src'),
            }];

        /* Pasek miniatur i strzałki mają sens dopiero od dwóch zdjęć. Przy jednym
           zostaje samo zdjęcie. Strzałka wracająca do tego samego kadru jest
           obietnicą, że jest coś dalej. */
        var jestCoPrzelaczac = zdjecia.length > 1;

        if (pasekMini) {
            pasekMini.hidden = !jestCoPrzelaczac;
        }

        /* Miniatury podglądu budujemy ZE SPISU, a nie wpisujemy drugi raz
           w szablon. Jedno źródło prawdy: dziesiąte zdjęcie doda się w obu
           miejscach naraz. */
        zdjecia.forEach(function (dane, i) {
            var przycisk = document.createElement('button');

            przycisk.type = 'button';
            przycisk.className = 'q-lightbox__thumb';
            przycisk.setAttribute('aria-label', miniatury[i] ? (miniatury[i].getAttribute('aria-label') || '') : '');

            // Miniatura zdjęcia przychodzi z galerii razem ze swoim `<picture>`,
            // więc ma te same formaty. Film ma sam obrazek plakatu.
            if (dane.malaOprawa) {
                przycisk.appendChild(dane.malaOprawa.cloneNode(true));
            } else {
                var obraz = document.createElement('img');

                obraz.src = dane.mala;
                obraz.alt = '';
                obraz.loading = 'lazy';

                przycisk.appendChild(obraz);
            }
            przycisk.addEventListener('click', function () {
                pokazWPodgladzie(i);
            });

            pasekMini.appendChild(przycisk);
        });

        var miniPodgladu = [].slice.call(pasekMini.querySelectorAll('.q-lightbox__thumb'));
        var panelPodgladu = podglad.querySelector('[data-q-lightbox-video]');
        var plakatPodgladu = podglad.querySelector('[data-q-lightbox-poster]');
        var gniazdoPodgladu = podglad.querySelector('[data-q-lightbox-slot]');
        var grajPodgladu = podglad.querySelector('[data-q-lightbox-play]');

        if (grajPodgladu) {
            grajPodgladu.addEventListener('click', function () {
                var dane = zdjecia[wPodgladzie];

                if (dane && dane.film !== null && dane.film !== undefined) {
                    wstawRamke(dane.film, gniazdoPodgladu, panelPodgladu);
                }
            });
        }

        function pokazWPodgladzie(numer) {
            if (!zdjecia.length) {
                return;
            }

            wPodgladzie = (numer + zdjecia.length) % zdjecia.length;

            var dane = zdjecia[wPodgladzie];
            var opis = dane.podpis;

            if (panelPodgladu) {
                var toFilm = dane.film !== null && dane.film !== undefined;

                panelPodgladu.hidden = !toFilm;
                panelPodgladu.classList.remove('is-playing');
                duze.hidden = toFilm;

                if (gniazdoPodgladu) {
                    gniazdoPodgladu.innerHTML = '';
                }

                if (toFilm) {
                    if (plakatPodgladu) {
                        plakatPodgladu.src = dane.plakat;
                    }

                    zaznacz(miniPodgladu, wPodgladzie);

                    // Film też dostaje podpis: bez niego wiersz podpisu zapada
                    // się przy przejściu ze zdjęcia na film i strzałki po bokach
                    // przesuwają się o jego wysokość.
                    if (podpis) {
                        podpis.textContent = miniatury[wPodgladzie]
                            ? (miniatury[wPodgladzie].getAttribute('aria-label') || '')
                            : '';
                        podpis.hidden = false;
                    }

                    return;
                }
            }

            ustawZdjecie(duze, dane);

            // Bez podpisu zostaje nazwa produktu z kadru: pusty `alt` przy
            // zdjęciu, które jest jedyną treścią okna, nie mówi nic.
            duze.setAttribute('alt', opis || (zdjecie.getAttribute('alt') || ''));

            // Pusty podpis chowa wiersz zamiast zostawiać po nim puste miejsce:
            // w większości sklepów pole `legend` jest nieuzupełnione.
            if (podpis) {
                podpis.textContent = opis;
                podpis.hidden = opis === '';
            }

            zaznacz(miniPodgladu, wPodgladzie);
        }

        function otworzPodglad() {
            // Okno ma się otworzyć zawsze, nawet puste, gdy coś w wypełnianiu
            // go zawiedzie. Ciche „nic się nie dzieje" po kliknięciu jest
            // gorsze niż podgląd bez zdjęcia.
            try {
                pokazWPodgladzie(teraz);
            } catch (e) {
                if (window.console) {
                    console.error('[Quince] podgląd galerii:', e);
                }
            }

            podglad.showModal();
        }

        kadr.addEventListener('click', function (e) {
            if (poPrzesunieciu) {
                return;
            }

            // Przy filmie kadr nie prowadzi do podglądu: kliknięcie w obraz ma
            // włączyć film, a nie otworzyć okno; inaczej jedno z drugim wychodzi
            // naraz. Do okna prowadzi wtedy lupa, tak samo jak przy zdjęciu.
            if (galeria.classList.contains('is-video')) {
                return;
            }

            if (wKadrze()) {
                przelaczPowiekszenie(e);

                return;
            }

            otworzPodglad();
        });

        if (powieksz) {
            powieksz.addEventListener('click', function (zdarzenie) {
                // Lupa działa też na filmie, a jej kliknięcie nie może wracać
                // do kadru: tam przy filmie nic się nie dzieje.
                zdarzenie.stopPropagation();

                if (wKadrze()) {
                    przelaczPowiekszenie(zdarzenie);

                    return;
                }

                otworzPodglad();
            });
        }

        /* Strzałki chowamy przy jednym zdjęciu: obrót po jednoelementowej liście
           wraca do tego samego kadru i wygląda jak zepsute przejście. */
        [].forEach.call(podglad.querySelectorAll('[data-q-lightbox-prev], [data-q-lightbox-next]'),
            function (strzalka) {
                strzalka.hidden = !jestCoPrzelaczac;
            });

        podglad.querySelector('[data-q-lightbox-prev]').addEventListener('click', function () {
            pokazWPodgladzie(wPodgladzie - 1);
        });

        podglad.querySelector('[data-q-lightbox-next]').addEventListener('click', function () {
            pokazWPodgladzie(wPodgladzie + 1);
        });

        podglad.addEventListener('close', function () {
            // Zamknięte okno nie może grać dalej w tle.
            if (gniazdoPodgladu) {
                gniazdoPodgladu.innerHTML = '';
            }

            if (panelPodgladu) {
                panelPodgladu.classList.remove('is-playing');
            }
        });

        podglad.querySelector('[data-q-lightbox-close]').addEventListener('click', function () {
            podglad.close();
        });

        podglad.addEventListener('keydown', function (zdarzenie) {
            if (zdarzenie.key === 'ArrowLeft') {
                pokazWPodgladzie(wPodgladzie - 1);
            }

            if (zdarzenie.key === 'ArrowRight') {
                pokazWPodgladzie(wPodgladzie + 1);
            }
        });

        // Kliknięcie w tło zamyka podgląd. `<dialog>` nie rozróżnia tła od treści,
        // więc sprawdzamy, czy punkt kliknięcia leży poza prostokątem okna.
        podglad.addEventListener('click', function (zdarzenie) {
            var r = podglad.getBoundingClientRect();

            if (zdarzenie.clientX < r.left || zdarzenie.clientX > r.right
                || zdarzenie.clientY < r.top || zdarzenie.clientY > r.bottom) {
                podglad.close();
            }
        });
    });
})();
