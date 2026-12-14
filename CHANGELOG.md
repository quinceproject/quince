# Changelog

All notable changes to this theme are documented here. The format follows
[Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and the versioning follows
[Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [0.1.87] - 2026-12-14

### Fixed

- **The address form closes after a successful save.** In the one-page checkout the address was
  saved, but the form stayed open, because the theme's replacement for the Bootstrap window
  returned no instance to the module's `getInstance(el).hide()`. It now returns one, so the form
  closes and the list shows the new address.
- **"Cancel" stands to the left of "Save"**, with "Save" last at the right edge, as everywhere
  else in the checkout.

## [0.1.86] - 2026-12-14

### Fixed

- **One-page checkout: the new address form opens under the saved addresses.** The list stays in
  place and the form opens below it in a grey box, like the invoice details, with "Save" and
  "Cancel" inside the box. "+ Add new address" hides while the form is open.
- **Company details belong to the invoice details, not to the delivery address.** The logged-in
  customer's invoice details and new invoice address ask for the VAT number and company name
  again. The new or edited delivery address no longer shows them; when an address that has a
  company is edited, the saved company and VAT number are kept.
- **A selected address, delivery method or payment method keeps the normal background** and is
  marked only by the brand-coloured border.

## [0.1.85] - 2026-12-14

### Fixed

- **One-page checkout: a new or edited address opens in the page, not in a window.** As in the
  checkout design, "+ Add new address" and "Edit" replace the address list with the form, in the
  same card, with "Save" and "Cancel" at the right. "Cancel" brings the list back. The same
  applies to the invoice address. The module's own saving and filling of the form are unchanged.

## [0.1.84] - 2026-12-14

### Fixed

- **Newsletter form keeps working with ps_emailsubscription 3.0.2.** From that version the module
  takes over forms inside `.ps-emailsubscription` and sends them in the background, which skipped
  the theme's confirmation message (Quince CMP double opt-in) and could beat the form guard. The
  newsletter section now has its own class (`q-newsletter`) and is submitted as a normal form.

## [0.1.83] - 2026-12-14

### Added

- **Latvian and Estonian translations.** The theme now ships in Polish and eleven more languages.
- **Texts that had no translation**: the save-to-favourites button, the titles of the promotions
  and new products carousels, Accessories and related products, Recently viewed.

### Fixed

- **Notification colours follow the Appearance setting** (dark, light or brand colour). The theme
  had the colours fixed in tokens.css, which overrode the shop's choice; with an older engine the
  notifications stay dark as before.

## [0.1.82] - 2026-12-10

### Fixed

- **Review count and product count keep their label.** A translation that began with a single
  word and a colon ("Opinie: 7") was cut down to the number by the translator. Polish,
  Italian, Czech and Slovak now say "Liczba opinii: 7" and the like.

## [0.1.81] - 2026-12-10

### Changed

- **Buy bar on phones: the button fills its part of the bar**, from the handle to the right
  edge, with the label in the middle. With a one-word label the button sized to its text
  was small and easy to miss.

## [0.1.80] - 2026-12-10

### Added

- **Theme translations in nine languages**: French, Spanish, Italian, German, Czech,
  Portuguese (Portugal), Ukrainian, Lithuanian and Slovak. Every storefront text of the
  theme, in `translations/<locale>/`.

### Changed

- **Buy bar on phones: one short word next to the icon.** "Add" next to the bag and
  "Alert" next to the bell. "To cart" and "Notify me" were cut off already in Polish:
  the button has 60 to 75 px for its label. The product card, quick view and buy panel
  keep their full labels.

## [0.1.79] - 2026-12-10

### Fixed

- **Slider on phones**: the picture stands in the middle of the slide instead of at its left
  edge, and the last button no longer touches the row of arrows and dots below it.

## [0.1.78] - 2026-12-10

### Fixed

- **Windows open again after being closed once.** Closing a window set the `hidden`
  attribute on it, so every next open was invisible and, being modal, blocked clicks on
  the whole page. On the product page on a phone this showed as a buy panel that would not
  expand a second time and a page that stopped responding. Affected every window that goes
  through the Bootstrap compatibility layer.

## [0.1.77] - 2026-12-10

### Fixed

- **One-page checkout: the add and edit address windows work.** Since 0.1.0 every field
  in them was disabled and "Save" stayed grey, because the window opened without the
  events the module waits for. The window now sends them, the country is filled in again
  after the module clears the form, and the title says "Edit address" when editing.
- **One-page checkout, sign in from a drawer**: "Sign in" next to the contact section
  opens the same sign-in drawer as the step checkout, and the customer comes back to the
  order after signing in.
- **One-page checkout, addresses as in the checkout design**: "Address" as the section
  title, saved addresses as cards with the address name, company and name, street, city
  and phone, "Edit" at the right edge, "+ Add new address" as a link and an "Invoice with
  different details" box. The selected card is highlighted by its radio, so two cards no
  longer light up at once after the list refreshes.
- **One-page checkout, new invoice address for a signed-in customer**: the same fields as
  the invoice details at the first order, in the address window.
- **One-page checkout, guest**: a heading for the buyer type after "I am buying as", and
  the street and "Address complement" in one row (3 to 2 on phones).
- **One-page checkout, shipping**: carrier cards like in the step checkout (name, delivery
  time under it, price at the right edge) and "+ Add a comment about this order".
- **One-page checkout, clauses under "Order and pay"**: the same size as the rest of the
  box, none of them in italics.
- **Step checkout, step 1 is "Contact information"** in the step bar and the heading.
  A signed-in customer sees "name · email · signed in" and "Sign out" in place of
  "Change" once the step is done.
- **Step checkout, information clause next to the privacy policy** in step 1.
- **Address form buttons**: "Cancel" stands right next to "Continue", "Continue" at the
  right edge and "Back" at the left edge.

## [0.1.76] - 2026-12-10

### Fixed

- **Step checkout, addresses, as in the checkout design**: saved addresses are cards
  with the address name, a line with company, VAT ID and name, a line with street, city
  and phone, and "Edit" at the right edge. Above them "Shipping address", below them
  "+ Add new address" as a link and an "Invoice with different details" box that opens
  the invoice addresses. Before, the addresses were plain italic text with "Edit
  Delete" under them and the invoice choice was a grey button.
- **Step checkout, shipping**: each carrier card shows the name with the delivery time
  under it and the price at the right edge, without the carrier logo. The order comment
  field opens from "+ Add a comment about this order".
- **One-page checkout, signed-in customer**: the contact section shows "✓ Signed in" by
  its title and a box with the customer's name, email, a line about loading the account
  details and "Sign out", instead of "Connected as… Not you? Sign out".
- **Step checkout, address form: "Continue" at the right edge** also when it is the only
  button in the row (a guest has no "Back" there). Before, it stood at the left edge.
- **Invoice details panel laid out like the address above it**: wide street with a narrow
  "Address complement", narrow postcode with a wide city, and 20 px between rows. Before,
  every pair split in half and the rows stood more than twice as far apart.
- **Address fields on phones**: the same 20 px between all fields (first name and last name
  had 36 px between them, in the one-page checkout because of the module's own style),
  and the postcode takes 2 parts of the row and the city 3, so the city has more room.
- **Grey panels in checkout are visible again**: the invoice details panel, the second
  address panel in the one-page checkout and the final order summary take the `neutral-5`
  shade of the shop palette. Their previous shade came out equal to the page background.
- **Privacy clauses in checkout step 1 are small, like the notes around them**: a clause
  typed in the panel as its own paragraph broke out of the note and showed in large
  italic text.
- **Terms box in the order column of the step checkout** shows the same text as the real
  terms box, the one Quince CMP sets. Before, it used its own English sentence.

## [0.1.75] - 2026-12-09

### Security

- **Sign in and password reset are guarded against bots.** The sign in form (login page
  and the checkout drawer) and the "Forgot your password?" form carry the Quince form
  guard fields, like the register form. With reCAPTCHA on, the forms show the same
  "protected by reCAPTCHA" line. Release this theme before Quince engine with the
  matching guard rules, or together with it.

### Fixed

- **Empty cart page looks like the empty cart drawer**: bag icon, "Your cart is empty"
  and a "Browse products" button leading to the home page, without the order summary
  at 0.00. Before, the page used the leftover Hummingbird button with an icon from a
  font the theme does not load, so a broken character stood in front of "Continue
  shopping". Removing the last product on the cart page reloads it into the same view.

## [0.1.74] - 2026-12-09

### Fixed

- **The "not found" page looks the same wherever it appears.** The large "404", the
  buttons and the search field were styled only on the core 404 page. When a category,
  a product or a module page answered with "not found" (an inactive category, a
  shortened product address, a missing blog post), the number showed as plain small
  text. The styles moved to a stylesheet loaded on every page (`not-found.css`).
- **No toast on the "not found" page.** The core added its own message, such as "This
  category is no longer available", next to a page that already says the same. For a
  shortened product address the message even named a category.

## [0.1.73] - 2026-12-09

### Changed

- **Blog post content looks like a product description**: links are bold with the
  brand-coloured underline that fills on hover, tables get cell borders and a heading
  row, quotes get the brand-coloured bar, and images get rounded corners. Post headings
  keep their article size. Buttons placed in the content (`q-btn`) are not underlined.

## [0.1.72] - 2026-12-08

### Added

- **Menu bar, own links**: a link with "Open in a new tab" switched on opens in a new
  tab, in the bar and in the phone menu. Needs Quince Engine 0.10.35.

## [0.1.71] - 2026-12-07

### Changed

- **Cart drawer, "You may also need"**: the name takes at most two lines, and the price
  (bold, in the text colour) and the "Add" button share the row under it. The item
  background is one step darker, and on hover the item gets the brand-coloured border
  and slightly enlarged photo of a product tile. Needs Quince Cross-selling 0.3.4.
- **Cart page, "You may also need"**: the price is in the normal text size, the photo
  has the same space on the left as above and below, and the "Add" button turns brand
  coloured on hover, also in the drawer.

## [0.1.70] - 2026-12-07

### Changed

- **Cart page, "You may also need"**: the list no longer sits in a grey box of its own.
  Each product is a card like a product tile, with the same border, the shadow set in
  Quince Engine and the same hover (brand-coloured border, slightly enlarged photo).
  Cards stand in two columns on computers and in one on phones; the name takes at most
  two lines, and the price and the "Add" button share the row under it. The smaller
  "Add" button comes with Quince Cross-selling 0.3.3.

## [0.1.69] - 2026-12-07

### Fixed

- **Cart page on phones, "You may also need"**: the price and the "Add" button stand in
  one row under the product name, price on the left and button on the right, and the
  products are clearly spaced apart. Before, the button sat alone under the price and
  it was not clear which product it belonged to.

## [0.1.68] - 2026-12-06

### Fixed

- **The home page shows only what Quince Engine places on it.** PrestaShop modules
  hooked to `displayHome` (best sellers, featured products, specials, image slider)
  no longer appear on their own above the engine's sections, for example when the
  first order makes the best sellers block non-empty. The theme also stops hooking
  them to the home page when it is installed.
- **Final summary before placing the order** (PrestaShop's "Enable final summary"
  option, stepped checkout) has the theme's look: delivery address, invoice address
  and shipping method side by side, then the products and amounts, in the same box
  as the other checkout panels. The unstyled "Edit" and "Delete" buttons are gone;
  the "Change" links of the steps above do the same.
- Checkout pages no longer carry a leftover debug comment in their HTML.

## [0.1.67] - 2026-12-06

### Added

- **`generate_lead` in the dataLayer** after a quote, an enquiry to a specialist or a
  message from the contact form is saved. The parameters come from the shop (Quince
  Offers 0.7.0, Quince Contacts 0.8.0): lead id, source, and for quotes and product
  enquiries the value, currency and products.
- Forms send the visitor's GA4 client and session ids with the submission, taken from
  the Google tag, so the CRM can report the lead's later stages to GA4.

### Removed

- The `pdfquote_form_success` and `contact_form_success` events. Tags set up for them
  in Google Tag Manager stop firing and can be removed.

### Fixed

- `theme.js` was run twice on every page (once from the theme, once added by
  PrestaShop as `theme-main`), so islands defined in it worked twice. The second run
  now stops at the start.

## [0.1.66] - 2026-12-05

### Added

- A "Frequently asked questions" section in a category description is shown as an
  accordion, styled like the FAQ under a blog post. Requires Quince Engine 0.10.32:
  update the engine first.

## [0.1.65] - 2026-12-05

### Changed

- In the one-page checkout, the note under an inactive order button stands further
  from the privacy clause below it, so the two no longer run together.

## [0.1.64] - 2026-12-05

### Fixed

- The logo leads to the home page in the language the customer has chosen, in the
  header, on phones and in both checkouts. Before it always led to the shop address
  without a language, so a customer on the English pages landed on the home page in
  the default language.

### Changed

- On phones (below 768 px) the checkout header link reads "Cart" instead of "Back to
  cart", which broke into two lines on narrow screens.
- On phones the sections of the one-page checkout have the same side padding as the
  step checkout, so the fields are wider.

## [0.1.63] - 2026-12-05

### Changed

- **Order button in the one-page checkout**: it reads "Order and pay" (in Polish
  "Zamawiam i płacę"), the same as in the step checkout, instead of "Order with an
  obligation to pay". The order total is added to it only once the button is active.
- An inactive order button keeps the main button colour, faded, in both checkouts.
  Before it was grey and on phones blended into the page background. Under it a short
  note says the button unlocks once the order steps are complete.

### Fixed

- The one-page checkout no longer gets wider than the screen on phones: the order
  button text with the amount now wraps.

## [0.1.62] - 2026-12-04

### Added

- **Conversion tracking events in the `dataLayer`**: a quote sent from the product page
  pushes `pdfquote_form_success` with the quote data from Quince Offers 0.6.1, and a
  message sent to an expert pushes `contact_form_success` with `contact.form`
  (`product` for the window on the product page, `general` for the general enquiry
  window) and `contact.id_product`. The value of the conversion is set in the tag
  manager, not in the theme.

## [0.1.61] - 2026-12-03

### Added

- **Newsletter confirmed by email** (with Quince CMP 0.6.0 and a module that sends the
  confirmation): the newsletter block says "Check your inbox: we have sent you a link to
  confirm your newsletter subscription." instead of "subscribed", and the account settings
  show under the empty newsletter box that the sign-up waits for the click in the email.

## [0.1.60] - 2026-12-03

### Fixed

- **Footer on phones, section headings**: a heading stays a heading; a button inside it
  folds and unfolds the section. The heading itself took `role="button"`, which hid it
  as a heading from screen readers and AI agents (Lighthouse: "ARIA role should be
  appropriate for the element").
- **Footer on phones, section height**: every folded section has the same height.
  Headings from PrestaShop modules kept a gap below them and a taller line than the
  link block headings.

## [0.1.59] - 2026-12-03

### Fixed

- **Checkout, terms checkbox**: the same space above (from the line) and below (to the
  order button). The checkout module's own `padding-top: 2em` pushed it down onto the
  button.
- **Checkout, privacy policy for signed-in customers**: the privacy policy wording shows
  under the order button above the information clause (needs Quince CMP 0.5.1).

## [0.1.58] - 2026-12-03

### Changed

- **Checkout, order column**: the product list starts collapsed, so the total, the
  consents and the order button are visible without scrolling. A click on the heading
  shows the products.
- **Checkout, information clause**: shows three lines with "Expand" at the end of the
  third; "Collapse" folds it back. The full clause took most of the column height, so
  the column rarely fitted the window and could not stick.

## [0.1.57] - 2026-12-03

### Changed

- **Privacy policy consent without a checkbox**: registration, the customer data form,
  the contact form and the forms of the newsletter, product reviews and mail alerts show
  the privacy policy wording as text, as checkout already did. The field is sent ticked
  and hidden, since none of these forms can be sent without it. The text stands right
  above the information clause.

### Fixed

- **Checkout, information clause**: the clause from Quince CMP shows under the order
  button for signed-in customers too. Checkout hides the customer form from them, and
  the clause went with it.

## [0.1.56] - 2026-12-03

### Changed

- **Product page, gallery**: "Zoom on click" now zooms the photo inside the frame, as in
  the Flavor theme, instead of opening the enlarged view on top. A click zooms 2.5 times
  around the clicked point, the mouse moves the zoomed part, and a second click, Esc or
  another photo zooms back out. The magnifier does the same and turns into "zoom out".
  The large version of the photo loads on zoom, so the zoomed photo is sharp. On touch
  screens, with the option off, and on a film, a click still opens the enlarged view.

## [0.1.55] - 2026-12-03

### Added

- **Account, order history**: every order has a "Reorder" button next to "Details". The
  hint under the table that sent the customer to the order details for it is gone. The
  button hides when the shop turns reordering off.

### Fixed

- **Product page, gallery**: the "Zoom on click" option works. Switched off, the gallery
  has no magnifier and a click on the photo no longer opens the enlarged view.
- **Checkout, saved addresses**: the radio button lines up with the first line of the
  address card. The touch-target padding of the checkbox row pushed it down.

## [0.1.54] - 2026-12-02

### Fixed

- **Account, GDPR page**: the "Get my data" buttons are translated again. The theme had
  changed the button text from the module's "GET MY DATA TO CSV/PDF", and the module's
  translations are tied to that exact text, so the buttons stayed in English.

## [0.1.53] - 2026-12-02

### Fixed

- **Checkout, order column**: collapsing the product list works again after a carrier is
  chosen. The core redraws the column on that change, and the click handler stayed on the
  old, removed header.
- **Checkout, order column**: the column sticks to the screen only when it fits in the
  window. A taller column scrolls with the page instead of getting its own scroll bar.

### Removed

- **Cart page**: the product count next to the "Shopping Cart" title. The first line of the
  summary already gives it.

## [0.1.52] - 2026-12-02

### Fixed

- **Checkout, shipping step**: carrier logos are capped at 28 px in height. The size rule
  targeted an image inside the logo element, but the logo class sits on the image itself,
  so large logos (such as DPD) showed at their full file size.

## [0.1.51] - 2026-12-01

### Fixed

- **Product card, "Dark content" hover**: the "See details" button label turns white with
  the rest of the text. It stayed dark on the ink background and could not be read. The
  button keeps a transparent background under the cursor too; the filled buy button is
  unchanged.

## [0.1.50] - 2026-12-01

### Removed

- **Product page, buy panel**: the reviews module no longer adds its "Write your review"
  button or its rating stars there. Both already stand under the product name.

## [0.1.49] - 2026-12-01

### Fixed

- **Page width on the product page, listings, cart and sign-in**: the content lines up
  with the header again. The page template's container sits inside the layout's
  container, and from 768 px up it added its own side gutter on top, so the content was
  20 px further from the edge than the logo and the menu. A container inside another
  container no longer adds a gutter there; phones are unchanged.

## [0.1.48] - 2026-11-30

### Changed

- **Forms, drop-down lists**: the country, the second country in the checkout invoice
  details and the state use the theme list, the same as "Sort by" on the listing, instead
  of the browser's native list. The real `<select>` stays hidden inside and is what the
  form sends and what PrestaShop listens to (the address fields still reload after a
  country change). Typing a letter jumps to the next option starting with it.
- **Home page, choice tiles on a phone**: one tile per row in both layouts. Two in a row
  broke the name, the parameters and the price word by word.

## [0.1.47] - 2026-11-29

### Fixed

- **Checkout, address form**: two fields share a row only when they stand right next to
  each other in the country's address format. With the PrestaShop default order (company
  before VAT number) the VAT row used to swallow the street and the flat number, and the
  checkout hid that row for a private buyer, so a private person could not place an order.
  A pair in the reverse order gets equal columns (`q-checkout2__row--reversed`).
- **Checkout, "I am buying as"**: after a country change PrestaShop rewrote the value of
  both buyer radios to `firm`, so a private buyer saw the company fields and was sent as a
  company. The checkout script restores the values and keeps the customer's choice.

## [0.1.46] - 2026-11-29

### Fixed

- **Home page, choice tiles, "Card" layout**: one hover effect, on the whole card. The
  buttons no longer react on their own: under the cursor the first stays yellow and the
  second turns white.

## [0.1.45] - 2026-11-29

### Changed

- **Home page, choice tiles, "Card" layout**: the card works exactly like a tile beside
  the name: the line between the photo and the text, the brand border, the zoomed photo
  and the text on ink under the cursor. Both buttons turn fully white under the cursor.

## [0.1.44] - 2026-11-29

### Added

- **Home page, choice tiles**: styles of the "Card" layout (Quince Engine 0.10.29): the
  photo on 42% on the left, a line above the title, the title, a description, the number
  with the price "from" and a filled and an outlined button. On phones the cards stand one
  per row. The card does not take the tile hover; only its buttons react.

## [0.1.43] - 2026-11-29

### Added

- **Product card, tile**: the "Dark content" hover effect (set in Quince Engine 0.10.26).
  Under the cursor the text part takes ink and all its text turns white, the promotional
  price too; the photo, badges, tools and the buy button stay as they are. Not in the
  list view.

## [0.1.42] - 2026-11-29

### Changed

- **Home page, choice tiles**: the gap between tiles is the medium spacing step, as
  between other cards, and tiles take the card radius from the appearance settings.

## [0.1.41] - 2026-11-29

### Changed

- **Home page, choice tiles**: the line between the photo and the text is transparent
  without a background, takes the darker end of a gradient (from Quince Engine 0.10.25),
  stays ink on the brand colour and is the brand colour on the other backgrounds; under
  the cursor it is always the brand colour. The tile border under the cursor is the
  brand colour, as on product tiles. Muted texts take the text colour on a gradient.

## [0.1.40] - 2026-11-29

### Changed

- **Brand list**: brand logos come as WebP (and AVIF when the shop generates it), with
  JPG kept for browsers without them, the same way as the listing cover. The tile
  looks the same as before.

## [0.1.39] - 2026-11-29

### Added

- **Home page, choice tiles** (`q-ps__picks`, `q-ps__pick`): the look of the new column
  type of Quince Engine 0.10.23, taken from the SW Stahl mock-up. Photo above or beside
  the name, the tile backgrounds of the single product tile, two tiles per row on phones.

## [0.1.38] - 2026-11-27

### Fixed

- The top bar, the header, the menu bar and the slider content keep the side gutter
  too, when the window is about as wide as the content width. 0.1.37 fixed only the
  page content below them.

## [0.1.37] - 2026-11-27

### Fixed

- Page content no longer touches the window edges when the window is about as wide
  as the content width set for the shop. The side gutter now shrinks only as the
  free space around the content grows, so content always keeps at least the
  standard gutter from the edge.

## [0.1.36] - 2026-11-27

Requires Quince Engine 0.10.18. Update the engine first: with an older engine, rows
split by percent lose their column widths.

### Changed

- Large product tiles side by side on the homepage share the height of the photo
  and the height of the text area. A tile with a name on three lines gets a text
  area as tall as its neighbour with a name on four. Applies to rows of fixed
  columns from tablet width up; rows with a product carousel and phones work as
  before.

## [0.1.35] - 2026-11-27

Requires Quince Engine 0.10.17.

### Added

- The large product tile on the homepage takes its own background set in the
  engine: light grey, grey, dark, brand colour, gradient or photo. On dark and
  colour backgrounds the brand, name and description take the text colour of the
  tile.
- The photo in the large product tile zooms in slightly under the cursor, like the
  tile on a product list. Off for visitors who ask for reduced motion.

## [0.1.34] - 2026-11-27

Requires Quince Engine 0.10.16.

### Added

- Filters: values in the order set in Quince Engine (Product lists, Filters), by
  default from the one with the most products.

### Fixed

- Product list pagination after narrowing with filters: the page numbers stayed those
  of the whole category (for example 54 pages for 31 products) until the page was
  reloaded. The numbers sit in the "Below the list" zone, which the shop does not send
  back after narrowing; they now come in the bottom part of the list
  (`products-bottom.tpl`) and the listing script puts them in place.

### Changed

- Home page, large product teaser with the photo above the name: square photo frame
  instead of 16:9, so square product photos are no longer cut at the top and bottom.

## [0.1.33] - 2026-11-26

### Added

- Home page, category tiles: shade styles from Quince Engine 0.10.15. The tile takes
  the shade colour, its strength, the photo visibility, the text colour, the frame
  colour and, on a brand-colour shade, a dark button.
- Home page, gradient background with light text (`q-ps--light`): the same label,
  features, reasons and secondary button as a dark section.
- Home page, product name on a dark background: on hover it takes the colour given
  by the engine instead of the grey link colour, which disappeared on dark.

### Changed

- Home page, dark section: the label above the product name is light with dark text.
  The see-through white was hard to see on ink.
- Product page, "Download offer" and "Ask an expert": the border is one step darker,
  and on hover the text and border turn ink instead of the brand colour.
- Product page, lowest price in the last 30 days: same text size as "Gross" next to
  the price. At the smallest size it was hard to read.

### Fixed

- Product page: "Download offer" and "Ask an expert" stand side by side again. Since
  0.1.31 the rule that pairs them loaded before the product page styles and lost to
  the full-row rule.

## [0.1.32] - 2026-11-26

### Added

- Home page, category tiles: under the pointer the photo zooms in slightly and the
  tile gets a line in the brand colour, the same as a product card. No zoom when
  the system asks for reduced motion.
- Home page, category tiles: the photo shade takes the colour set on the column in
  Quince Engine 0.10.14 ("Photo shade colour"); without it, black as before.

### Changed

- Home page, category tiles: a little more room above the button (15 px instead of
  5 px on toolexperts-sized spacing), so it no longer sticks to the name.

## [0.1.31] - 2026-11-26

### Added

- "Ask an expert" panel from any page: the panel's script and styles load on every
  page, not only on the product page, and any button with `data-q-contact-open`
  opens the enquiry panel that Quince Contacts 0.7.0 adds at the end of the page.
  The panel shows the person named by the button and sends the button's topic and
  the page address with the message.

## [0.1.30] - 2026-11-26

### Added

- Home page: the look of the "Half and half" single product layout from Quince
  Engine 0.10.13: photo and content in two equal columns of the same height in one
  card frame, the content column on the section background, the photo above the
  content on phones, no frame when the section runs edge to edge.

### Fixed

- Home page: a section in the page width ("boxed") under a section without a
  background left 120 px of empty page background above its coloured block. A
  boxed section has a transparent band, so it now counts as a section without a
  background and the gap is 60 px, like between other sections.

## [0.1.29] - 2026-11-26

### Fixed

- Home page, single product section: on the dark background the product name was
  black on black. The name is a link and took the link colour, which on this shop
  is the same as the dark background. It now takes the heading colour, like the
  section heading link.
- Home page: two sections without a background one under the other were 120 px
  apart, because the bottom padding of the first and the top padding of the second
  added up with no visible border between them. The second one now drops its top
  padding, so the gap is the same as everywhere else. Sections with a background
  keep their padding.

## [0.1.28] - 2026-11-26

### Fixed

- Phones: a product carousel made the whole page 10 px wider than the screen, so the
  page could be dragged sideways. The carousel strip reached past the page margin,
  which is narrower on phones than on larger screens.

## [0.1.27] - 2026-11-25

### Changed

- Bank wire in the checkout: the description under the payment option shows the text
  for customers set in the module settings, without the "More information" link, which
  did nothing in Quince.
- Bank wire on the order confirmation page: the rows are named Amount, Recipient,
  Account details and Transfer title (the order reference). The bank name row is left
  out when the shop has not set it, instead of showing a line of underscores.

## [0.1.26] - 2026-11-25

### Changed

- Password recovery: no line above the button on the email and new password pages.

## [0.1.25] - 2026-11-25

### Changed

- Guest order tracking and password recovery: the card is narrow and centred on a grid
  of twelve columns of the shop container. It takes four columns on a desktop, eight
  on a tablet and the full width on a phone, so its width follows the container set
  in the shop. Sign-in and registration keep their layout.

## [0.1.24] - 2026-11-25

### Fixed

- Password recovery: the three pages (email address, confirmation that the link was
  sent, new password) have the layout of the sign-in page, a card with the form, the
  button on the right and the way back to sign-in at the bottom of the card. The new
  password and its confirmation stand side by side with the show password button in
  the field. Before, they used classes of the default theme that Quince does not have.

## [0.1.23] - 2026-11-25

### Fixed

- Guest order tracking: the form has the layout of the sign-in page, a card with the
  order reference and the email side by side and the button on the right. Before, it
  used classes of the default theme that Quince does not have, so the breadcrumb ran
  to the edge of the page and the fields had no style.

## [0.1.22] - 2026-11-23

### Changed

- Search suggestions: the list has the shadow of the category menu panel, which opens
  from the header over the page in the same way. With the light shadow of an ordinary
  list it blended into the page under it.

## [0.1.21] - 2026-11-23

### Fixed

- Product gallery: the picture on the page comes from the `medium_default` image type
  (square, the size of the frame) and only the zoom loads `large_default`. Before, the
  page used `large_default` too, so with that type keeping the picture's own
  proportions a tall picture ran out of the square frame.
- Subcategory tiles: the pictures and names of the folded tiles no longer show over
  the bottom of the first row.
- Product lists, list view: the availability label takes only the room it needs, so
  "Last items in stock" stays on one line. The labels of availability and shipping
  keep one column.

### Changed

- Product lists, list view: the picture keeps a margin from the frame on every side,
  the same as the text next to it. Pictures cropped to the product touched the left
  edge of the card.

## [0.1.20] - 2026-11-23

### Changed

- Product gallery on a phone: the strip of thumbnails, as on a computer, instead of
  dots. The dots were too small to tap. Quick view keeps the dots.
- Product lists on a phone: products always stand as tiles and the grid/list switch is
  not shown. The list view, chosen by the customer or set as the shop default, comes
  back on a wider screen.
- Subcategory tiles on a phone: four in a row (two per column of products), as on a
  computer. Before, two wide tiles filled the row.

### Added

- Product gallery on a phone: swiping the picture left or right shows the next or the
  previous one. A vertical swipe scrolls the page, a tap still opens the zoom.

### Fixed

- Subcategory tiles: the folded rows no longer show slivers of the hidden tiles under
  the first row.
- Search suggestions on a phone: the list lines up with the page content under the
  header, with the same margin on both sides. Before, it started at the field, after
  the menu button, and a long product name pushed it off the right edge of the screen.
- Product gallery: the chosen thumbnail moves to the middle of the strip, so the next
  thumbnails come into view. Before, clicking the last visible thumbnail left the
  strip where it was and it was not clear whether more pictures followed.

## [0.1.19] - 2026-11-23

### Changed

- Product gallery, its zoom window and quick view load the picture formats the shop
  generates (**Design → Image settings**): WebP, and AVIF when it is on, with JPEG
  for a browser without them. Before, they always loaded JPEG, two to three times
  heavier than WebP.

## [0.1.18] - 2026-11-23

### Fixed

- Product list filters: an open group that ends with "Show more" is closed by the lines
  of the button only, without the separator of the next group right under them. The
  lines take the separator colour.

## [0.1.17] - 2026-11-23

### Added

- Product list filters: a long filter group shows its first values and a "Show more"
  button with the number of hidden values; "Show less" folds it again. The number of
  values is set in **Quince Engine → Product lists → Filters** (10 by default). A
  selected value always stays in view, and a group that would hide only one or two
  values shows them all. An opened group stays open after narrowing the list. Needs
  Quince Engine 0.10.8.

### Changed

- Category menu, columns layout: subcategories fill a column from top to bottom, down
  to the height of the department list, before the next column starts, up to the
  number of columns set in Quince Engine. Before, two subcategories stood one per
  column and read like a row.

## [0.1.16] - 2026-11-22

### Fixed

- Category menu, cascade layout, opened from the header after scrolling: the panel is
  as wide as the categories button and the subcategories slide out next to it. Before,
  it stretched across the whole screen and the subcategories were off the edge.

## [0.1.15] - 2026-11-22

### Fixed

- Product lists, list view: features stand in the left column, and brand, reference,
  EAN and MPN in the right one. Before, one list was split in half by rows, so on a
  product with few features the brand moved to the left column.

## [0.1.14] - 2026-11-22

### Added

- Subcategory tiles: a subcategory without its own thumbnail shows its category image,
  as set by the switch in **Quince Engine → Product lists → Subcategories**. The
  thumbnail still comes first.

## [0.1.13] - 2026-11-21

### Added

- Product page, dictionaries: a table longer than 100 rows shows the shop pagination
  under it and loads the next pages without reloading; the search field searches the
  whole table. Needs Quince Dictionaries 0.3.2.

### Fixed

- Mobile menu: the logo in the panel heading keeps its proportions. A wide logo on a
  narrow screen was squeezed.

### Changed

- Mobile menu: the panel heading takes the colours of the header after scrolling, and
  the logo in it the same version as there (the separate logo file, or the same
  colour treatment).

## [0.1.12] - 2026-11-17

### Fixed

- Product cards follow **Quince Engine → Product card**: every switch of the tile and
  the row works (badges and their kinds, quick view, favourites, promotion countdown,
  brand, rating, lowest price note, and in the row the description, number of
  features, codes, availability and shipping time). Before, the cards showed
  everything whatever the screen said. Badge kinds need Quince Engine 0.10.4.

## [0.1.11] - 2026-11-17

### Changed

- Image sizes in `theme.yml` match the places that show them, up to a 1920 px page
  and double-density screens: small 200, cart 250, home 450, medium 800, large
  1600, category 300 (all square). They apply to a new install of the theme; an
  existing shop keeps its sizes until they are changed and the thumbnails are
  regenerated.
- Product cards offer the browser three picture widths (home, medium, large) and
  tell it how wide the card is, from the page width and the number of columns set
  in Quince Engine (page width needs Quince Engine 0.10.3). Before, the browser assumed a 300 px card on every large screen
  and could only pick between two small files.

- Product details tab: two tables in one tab. First the features from the catalogue
  under "Specification", then brand, reference, stock, condition and codes under
  "Product information". Before, both were mixed in one table.
- Specification tables run the full width of the tab, with the same margin on the
  left and on the right. Before, they stopped at 44rem.

### Fixed

- Product cards show the whole picture, as in the category design. Before, the
  picture was cropped to fill the frame and tall or wide products lost their ends.
- Product cards, list view: the picture frame keeps its square (16rem, 12rem on
  a medium screen, 7.5rem on a phone) and sits in the middle of the row. Before,
  a tall picture stretched the whole row.
- Product cards: a tall picture no longer runs below the square frame. The frame
  cut off its bottom.
- Questions and answers with no questions yet: the button sits right under the
  sentence, as in reviews. Before, it stood lower, in a separate row.

## [0.1.10] - 2026-11-16

### Fixed

- Product gallery: zoom on a product with one picture opens the picture. Before,
  the window opened empty.

## [0.1.9] - 2026-11-16

### Added

- Brands page in the Quince design: breadcrumb and title as on a product list,
  brands as square tiles (the same tiles as subcategories) with the logo, the name
  and the number of products. A brand without a logo shows the name only.
- Suppliers page in the same design as the brands page (shown when the shop
  displays suppliers).
- Brand page: the cover element shows the brand logo, as a category page shows
  the category image. The image of a category or a brand sits in a square card.
- Brand page: the long description of the brand shows at the bottom of the page.

### Fixed

- Product lists with the load-more button: quick view and the wishlist heart work
  on the products added by the button. Before, only the first page had them.
- Wishlist heart for a customer who is not signed in: it opens the sign-in page.
  On some pages it went to `/undefined`.
- Availability: the coloured dot sits level with the text. On the product page
  it sat a few pixels lower.
- Product card: badges on the image stand in one row and wrap only when they do
  not fit the width of the image. Before, each badge took its own row.

### Changed

- "Ask an expert" drawer: the form checks every field the shop marks as required
  and sends the phone number (Quince Contacts 0.5.0).

## [0.1.8] - 2026-11-16

### Changed

- Account menu in the header, for a customer who is not signed in: under "Welcome!"
  one sentence says why to sign in ("Sign in to track your orders and buy faster").

### Fixed

- Category menu (column layout): the department list scrolls only vertically. A
  department name longer than the column no longer adds a horizontal scrollbar.

## [0.1.7] - 2026-11-16

### Added

- Sign-in and registration pages in the Quince design: the form in a card on the
  left, account benefits on the right (set in **Quince Engine → Sign-in and
  registration**, needs Quince Engine 0.10.0). Email and password, first and last
  name side by side, consents grouped, the button on the right. The forms stay
  PrestaShop's own: the same fields, action, `back` field and the engine's form
  guard. The sign-in form in the checkout and the account details form are not
  changed.
- Polish translations for the new texts. "Social title" now reads "Zwrot
  grzecznościowy" instead of the core's "Nazwa kontaktu".

### Fixed

- Category menu: the open panel is as wide as the menu bar and starts under the
  Categories button. Before, on a screen wider than the page it was narrower and
  shifted inwards.
- Category menu (column layout): the panel ends above the bottom of the screen, with
  a gap, and the department list and the subcategories scroll inside it.
- Customer Reassurance icons take the theme colour. The module's own icon colour
  setting (blue by default) no longer shows through.

## [0.1.6] - 2026-11-16

### Fixed

- 219 theme texts had no Polish translation and showed in English on a Polish shop,
  among them the product page tabs (Reviews, Questions and answers, Product safety),
  "Full specification", "Buy now", "Write the first review" and the carousel titles.
- Product gallery: the frame of the selected thumbnail and the hover frame are drawn
  over the picture. Before, a picture filling the whole thumbnail hid the top and the
  bottom of the frame.

## [0.1.5] - 2026-11-16

### Added

- Product page: spare parts, spare parts for, set items and in sets carousels (Quince
  Engine 0.9.0 and Quince Cross-selling 0.3.1).
- Product page carousels use the titles set in **Quince Engine → Product page →
  Carousels**.
- Product page dictionaries: number of entries in each dictionary and a search field
  for tables with more than 10 rows, with the theme's clear button (Quince
  Dictionaries 0.3.0).

## [0.1.4] - 2026-11-15

### Security

- Product reviews, product questions and answers, and feature values are escaped
  before line breaks are added. On the shop front PrestaShop turns the `escape`
  modifier off, so these texts went out as raw HTML: a review with a script ran for
  every visitor of the product page once the review was approved. Update now.
- Structured data (JSON-LD) escapes `<` and `>`, so a `</script>` in catalogue data
  cannot close the tag.
- The reviews island reads error messages through `DOMParser` instead of `innerHTML`.

## [0.1.3] - 2026-11-15

### Added

- The cart drawer shows the hook set in Quince Engine 0.7.2 (**Cart → Hook in the cart
  drawer**), under the suggested products.

## [0.1.2] - 2026-11-13

### Added

- The stuck header shows a separate logo file when one is set in Quince Engine 0.7.0
  (**Header → Logo after scrolling → Separate file**).

## [0.1.1] - 2026-11-13

### Changed

- The theme preview in the back office shows the Quince logo instead of the default
  PrestaShop screenshot.
- The account button label read by screen readers separates the customer's name from
  "My account" with a comma.
- Code comments tidied up. No change in how the shop works.

## [0.1.0] - 2026-11-10

First public release.

### Added

- Storefront templates for every PrestaShop page: home, category and other product
  lists, product page, cart, checkout (step by step and one page), order
  confirmation, customer account, CMS pages, contact, sitemap, stores and error
  pages.
- Layout, colours, typography and page arrangement driven by Quince Engine through
  CSS variables. No Bootstrap.
- Header with search suggestions, main menu, cart drawer, quick view, product
  gallery, countdowns, mobile bar and toasts, each as a small script that runs only
  where its part is on the page.
- Company or private buyer in the checkout, with the second address in the same step.
- Templates for the native PrestaShop modules the theme styles, and for the Quince
  modules.
- Self-hosted fonts: Inter, Lexend and Nunito Sans.
- Polish translation of the theme's own texts.
