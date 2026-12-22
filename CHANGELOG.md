## 2.12.0

### Features
- Improved VoiceOver in appointment booking date selection, letting users swipe up or down to move between available dates
- Improved VoiceOver in appointment booking time selection, letting users swipe up or down to move between available times
- Improved VoiceOver in the date picker, letting users swipe up or down to move between available dates
- Improved VoiceOver in appointment booking, the calendar button now explains how to pick a date via the calendar or the date strip
- Improved VoiceOver on the start screen, with clearer labels and hints for the pharmacy header, search field, appointment, lab test, delivery and product sections
- Added a confirmation bottom sheet when skipping the medical history questionnaire in vaccination booking, letting users keep filling it in or skip it without sending any answers
- Added the new global search (enabled per partner via backend configuration), with frequently searched terms, search suggestions that lead to search results or directly to a product, and redesigned search results showing one result per product
- Added a PZN scanner button to the search bar on the start screen
- Made the e-mail address mandatory when reporting a problem: a known e-mail is attached automatically, otherwise users must enter one before submitting
- Replaced the checkout with a new multi-step checkout, letting users choose delivery (incl. scheduling a Botendienst date and timeslot) and payment in separate steps, review the order in a summary and see a new thank you screen
- Added a warning message when a product with a coupon is added to the cart but the coupon can't be applied (e.g. minimum order value not reached)
- Added a customizable product grid to the start screen, letting host apps recommend their own products (list of PZNs) above "Aktuelle Angebote", with pharmacy-specific product info and the usual "Mehr laden" and "Alle ansehen" actions
- Updated the appointment booking overview and thank you screens to show only the event location instead of the pharmacy for events with their own location

### Fixes
- Fixed VoiceOver reading the cart button and its add/remove announcement incorrectly
- Fixed the product info button not being reachable with VoiceOver
- Fixed CardLink showing a misleading "app not in foreground" error when iOS ends the NFC scan before it starts; users now see steps to fix it (remove the phone case, restart the iPhone)
- Fixed the missing bottom padding of the date picker bottom sheet on Liquid Glass

### Public API changes
- Added `IACustomProductGrid` (title and PZNs of a host-defined product grid)
- Added `IASDK.overTheCounter.setStartScreenCustomProductGrid(_:)` to show a custom product grid on the SDK start screen

## 2.11.0

### Features
- Improved VoiceOver support on the lab test screens, including lab test activation, products and results
- Improved VoiceOver support in appointment booking, including date and time selection, comments and the medical history questionnaire
- Improved VoiceOver support: headings are now announced as headings and can be reached with the headings rotor, instead of reading out a "heading" hint
- Documentation: Added a single iOS project setup guide (Info.plist permissions, NFC capability, NFC localization file) shared by all platforms
- Documentation: Added a guide on using IA SDK components (e.g. `IAProductGrid`), explaining how to handle SDK initialization and prerequisites
- Improved VoiceOver support in the date picker, announcing the selectable date range and guiding users through picking and confirming a date
- Updated the prescription card design in the cart, checkout and order details
- Added the legal guarantee ("Gewährleistung") screen with the EU notice, linked from the legal footer
- Added the medical supply (Sanitätshaus) flow to photo prescriptions: for pharmacies with the service enabled, users see an explanation screen, give consent and choose a medical supply store (preselected by the pharmacy or searched nearby)
- Added medical supply data sharing to the data processing screen, letting users review and withdraw their Sanitätshaus consents
- Updated the CardLink "NFC tag lost" error message with a new design and text

### Fixes
- Fixed CardLink showing a misleading error when the NFC scan can't start (e.g. because of a phone case); it now explains the cause and how to fix it
- Fixed the padding of the save card bottom sheet in the CardLink flow
- Fixed the navigation bar title being slightly off-center when buttons are shown
- Fixed VoiceOver on screens with a custom navigation bar (e.g. pharmacy search) not announcing the screen title as a heading first, as on other screens
- Updated form input validation rules for names, emails and other fields
- Fixed the pharmacy search filter button not matching the search field height at large text sizes
- Fixed the IACartButton keeping its 56 pt size instead of shrinking to a smaller frame set by the host app
- Fixed the CardLink phone number field closing again right after tapping the edit button
- Fixed CardLink showing a misleading connection error when the pharmacy has no active CardLink subscription; a dedicated error message is now shown

### Public API changes
- ⚠️ Moved the `Pharmacy` child types (e.g. `Contact`, `Location`, `Delivery`) into `Pharmacy`, use `Pharmacy.Contact` etc. instead; `PharmacyCompanyOwner` is now `Pharmacy.CompanyOwner`
- ⚠️ Removed `Prescription.init(cardLinkEPrescription:)` from the public API
- ⚠️ Removed `Prescription.authorizationDate`, `formattedAuthorizationDate`, `isOlderThan(days:referenceDate:)`, `displayTitle` and `regulationTypeLabel` from the public API
- ⚠️ Added `medicalSupplyPartner` parameter (no default value) to `Pharmacy.init`, pass `nil` or a `MedicalSupplyPartner` when creating a `Pharmacy`
- Added `sessionNotStartedError` case to `TechnicalEvent`
- Changed the default of `SDKConfiguration.UIConfiguration.supportsLiquidGlass` to `true`; set it to `false` if the host app runs in Liquid Glass compatibility mode (`UIDesignRequiresCompatibility`)
- Added `Hashable` conformance to `IAProductGridType`
- Added `MedicalSupplyPartner` and the `Pharmacy.medicalSupplyPartner` property
- Added `allowsMedicalAid` property to `Pharmacy.AppointmentBookingServices`
- Added `TechnicalEvent.trackPartnerPharmacyIdentifierNotFound` case

## 2.10.1

### Features
- None

### Fixes
- CardLink: Clearer step-by-step messages in the NFC scan sheet, with reading progress and specific error hints. The health card illustration now shows more accurately where the NFC chip sits. LocalizableNFC.xcstrings was updated, host apps should download it and update it in their Xcode projects. https://github.com/ihreapotheken/IA-SDK-iOS/blob/main/Docs/resources/LocalizableNFC.xcstrings.

### Breaking changes
- None

## 2.10.0

### Features
- Updated the background color to use a blue-grey tone for a refreshed visual appearance.
- Removed opening times display from the pharmacy box in the cart.
- Added real-time CardLink availability check when opening the Redeem Prescriptions screen, ensuring pharmacy subscription status is up to date before displaying redemption options.
- Updated the Product Detail Page with a redesigned header area, new availability cards, updated bottom sheets, and a new add-to-cart button.
- Updated the primary CTA button label in the address confirmation screen to 'Use Address' when no changes have been made to an existing address.
- Added automatic expiry of CardLink prescriptions from the basket after 24 hours to prevent accidental over-ordering and sending already-dispensed prescriptions.
- Updated the appointment booking date picker to default to the first available date on or after the configured service start date.
- Added support for configuring 'Versand' as a quick filter option in Apofinder, allowing partners to replace the default 'Botendienst' quick filter with 'Versand'.

### Fixes
- Fixed inconsistent product availability labels on the product detail page to correctly reflect the actual availability status.
- Fixed an issue on iOS with LiquidGlass enabled where focusing and unfocusing an input field inside a bottom sheet caused the keyboard to unexpectedly reappear or a bottom sheet to open without user interaction.
- Improved error handling in CardLink flow to properly display an error message when a generic error without a message is received.

### Breaking changes
- None

## 2.9.1

### Features
- Synced flutter plugin with SDK 2.9.1.
- Added analytics events.

### Fixes
- Small fixes for flutter plugin.
- Fixed keyboard covering the cart bottom sheet on Product Search.
- Fixed problems with keyboard on Product Inquiry.

### Breaking changes
- Removed SDKFooterConfiguration.shouldShowDataProcessing.
- IADelegate.sdkWillNavigateToTarget doesn't ask host app for .hostAppPrivacyPolicy navigation target anymore.

## 2.9.0

### Features
- Added tappable toast messages to the Scanner experience.
- Added QR code and Data Matrix code display support for prescription details.
- The Report a Problem free-text fields now show a character counter and stop at 255 characters, the limit the backend accepts.
- Report a Problem now sends the user's stored e-mail address automatically; the e-mail input is only shown to users who have no address on file.
- Appointment Booking PDL Improvements.
- Added address book functionality allowing users to manage and store multiple addresses locally.
- CardLink saved cards design updates.
- Updated the CardLink flow with improvements to the user experience.

### Fixes
- Fixed input length limit label alignment when no hint is provided in text input fields.
- Fixed VoiceOver accessibility support across lab test screens, bottom sheets, and list items.
- The general comment could be written past the length the backend accepts, so sending it failed.
- Fixed incorrect co-payment status display for prescriptions, where medications were incorrectly shown as exempt from co-payment.
- Fixed an issue where barcode scanners continued scanning while a bottom sheet was visible on top of them.
- Fixed incorrect coupon height in the cart when Accessibility Large Text is enabled.

### Breaking changes
- None

## 2.8.1

### Features
- None

### Fixes
- None

### Breaking changes
- None

## 2.7.0

### Features
- Changed title text for soft registration screens in the appointment booking flow.
- Updated product detail screen to display both availability and Instant Delivery labels when a product qualifies for both.
- Added support for displaying the total price sum of available products only when the cart contains unavailable items during checkout.
- Changed the default pharmacy finder view from map to list view for all entry points.
- Added an error message to the product grid screen when no products are available to display.
- Updated CardLink flow to display distinct error messages when the pharmacy does not support e-prescription submission via health card, differentiating between internal and partner service unavailability.
- Added support for Delivery & Pick-Up Machines functionality.
- Added IASDK.configuration.uiConfiguration.shouldShowMascotIllustrations that controls mascot illustrations on CardLink Report-A-Problem.

### Fixes
- Fixed an issue where the money loader incorrectly showed free delivery when delivery was not available.
- Fixed an issue where reporting a problem could fail when both SDK and host app log files were included, by sending them as separate files instead of a single combined archive.
- Fixed problems with sorting on IAProductGrid when given duplicate PZNs.
- Fixed an issue when adding a product to the cart from the start screen grid after changing the pharmacy.

### Breaking changes
- None

## 2.6.0

### Features
- Added search functionality to the Log Entry Details screen on iOS.
- Added an error screen during the prerequisites flow when the previously selected pharmacy has been deleted, allowing users to navigate to select a new pharmacy.
- Updated the availability status text on the Product Detail Page for products that are only available by inquiry.
- Added price display for pharmaceutical care services (PDL), showing the applicable cost for both public and private insurance types when a price is available.
- Added an informational hint box to the CardLink NFC scan screen to guide users to the FAQ when scanning is not possible.
- Added haptic feedback support for various interactions, with an option for partners to enable or disable the feature.
- Expanded Report a Problem with the ability to view orders and contact the pharmacy, suggest new features, and leave general comments
- Updated the CardLink saved medical cards screens with improved navigation, a redesigned edit screen for managing card details (name, phone number, CAN code), a reorder button for the cards list, a search option when more than 10 cards are saved, and various UI label and layout adjustments.

### Fixes
- Improved text field behavior including text selection and autocomplete handling.

### Breaking changes
- CardLinkConfiguration.coreAppLogFileURL has been removed. Use IASDK.configuration.hostAppLogFileURL.

## 2.5.0

### Features
- Added appointment booking for vaccinations and other pharmaceutical services at selected pharmacies. Users can now schedule appointments and receive support and medical advice from their chosen pharmacy.
- Added support for prefilling billing and delivery addresses for guest users, allowing the host app to provide address data that will be pre-populated in the address form during checkout.
- Added informational countdown and retry guidance during SMS/OTP delivery in the CardLink flow, including messaging for delayed or failed SMS delivery and warnings after multiple unsuccessful attempts.
- Beta version suffix is now shown as 'b' instead of 'beta' (e.g. 2.5.0(b1)).
- Exposed the pharmacy selection flow (Apofinder) as a standalone module, allowing host apps to integrate and place the pharmacy selection experience at any point in their app.
- Added support for selecting a pharmacy via code scan.
- Added an exposed module for prescription redemption, allowing SDK partners to integrate a fully configurable prescription redemption entry point directly into their host app.

### Fixes
- Fixed test pharmacies not being selectable on the apofinder type selection screen
- Fixed an issue on the product details screen where the bottom portion of the screen could not be scrolled or tapped after adding a product to the cart.
- Removed the deletion confirmation bottom sheet when removing an unavailable product.
- Fixed auto-scrolling issues on iOS 16.
- Fixed Keyboard Toolbar background not appearing consistently when the SDK is used in cross-platform environments.
- Updated the display of manufacturer name for own PZN prescriptions to correctly show the registered trade name alongside the manufacturer name when third-party manufacturing is selected.

### Breaking changes
- None

## 2.4.2

### Features
- None

### Fixes
- Fixed email validation to better comply with standard email address formatting rules.

### Breaking changes
- None

## 2.4.1

### Features
- Added force update support during SDK initialization, displaying a native alert when the SDK version is below the required minimum version, with soft updates allowing continued usage and hard updates blocking initialization.

### Fixes
- None

### Breaking changes
- Removed CardLinkConfiguration.appID (Use IASDK.configuration.appStoreID).

## 2.4.0

### Features
- Added an optional `coreAppLogFilePath` parameter to the SDK launch method, allowing the host app to provide a log file path that will be included in the "Report a Problem" submission.
- Added UI to inform users when a product in their basket has become unavailable during checkout.
- Added E-Prescription details to order history when orders are added via CardLink.
- Updated the CardLink prescription redemption entry point from a bottom sheet to a full-screen experience, including a carousel for up to three cards, new eGK design with pharmacy logo, and options to view, add, edit, and rearrange all cards.
- Improved CardLink prescription detail and overview screens to display additional data points, including package size with units, updated and expiry dates in German date format, emergency fee, cost bearer type with localized labels, and mapped country codes to full German country names.
- Logger: Added session number tracking to logs and improved crash detection for background autosave tasks.
- Added a login screen for guest users whose email address matches an existing account, allowing them to sign in with their password during the appointment booking flow.
- Added product scanner.

### Fixes
- Fixed missing 'SDK' label on 'Report a problem' tickets submitted via Cardlink.
- Fixed an issue where the cart screen was showing an indefinite loading indicator after performing a prescription transfer.

### Breaking changes
- Module protocols (ApofinderModule, OrderingModule etc.) are not public anymore.

## 2.3.0

### Features
- Updated the Product Detail Page with new functionality and improvements.
- Cardlink - added arrow for banner explanation
- Created Additional Tracking Events
- CardLink - Transfered all prints to logs
- CardLink: Added Success Message Snack Bar After Card was Added
- Updated pharmacy display name to include additional information (Zusatzinformation) appended to the original pharmacy name.
- Added SDK version to the footer.
- Updated the billing address bottom sheet to display 'Rechnungsadresse' in bold when an address is present, and to show 'Noch keine Rechnungsadresse hinterlegt.' when no billing address has been added.
- Changed display of manufacturer name on the product detail page for Own-PZN items.
- Added product scanner
- Added IAProductGrid component
- Added IACartButton component

### Fixes
- Minor: FAQ Text Changes
- Cardlink - when save card feature is off in strapi, we can still see old saved cards
- Fixed filter UI layout in the Apofinder to properly handle larger font sizes without breaking icons or text.

### Breaking changes
- None
