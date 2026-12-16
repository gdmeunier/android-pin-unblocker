
<p align="center">
	<!--
		Use this method for displaying pictures so that GitHub doesn't try to automatically add a clickable hyperlink to it:
		- "type" is for the mimetype of the picture,
		- "width" and "height" are always in "px" (don't add any unit suffix),
		- "media" is for the media query tag(s) to e.g. support GitHub dark & light themes (you could display a different picture if needed).
	-->
	<picture>
		<source type="image/svg+xml" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Pictures/project-icon.svg" width="128" height="128"/>
		<img alt="The application icon (a stack of two smartcards with an unlocked padlock on top)." src="./Pictures/project-icon.svg" width="128px" height="128px"/>
	</picture>
</p>

# Android PIN Unblocker (SEO)
<!--
	This part will be hidden when generating PDF files from Markdown (part of Markdown Monster's preview themes CSS).
	GitHub will discard the "class" attribute and show it anyway so it will be visible only on the GitHub website.
-->
<p class="hidden">
	<!-- Modify these badge URLs and hyperlinks manually if you fork the repo. -->
	<!--
		I vendored all the application dependencies in the git repo, so the repo size is around 100 megabytes.
		So I wish to display the git repo size to inform in advance that the git repo isn't just a few megabytes (git clone could take some time to download the repo).
	-->
	<picture>
		<source type="image/svg+xml" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="https://img.shields.io/github/repo-size/gdmeunier/android-pin-unblocker?style=social&logo=github&logoColor=%231f2328&logoSize=auto&label=Repo%20Size&labelColor=%23f6f8fa"/>
		<img alt="Badge picture that displays the total size of the GitHub repository in MiB units." src="https://img.shields.io/github/repo-size/gdmeunier/android-pin-unblocker?style=social&logo=github&logoColor=%231f2328&logoSize=auto&label=Repo%20Size&labelColor=%23f6f8fa"/>
	</picture>
	<!--
		The tab character will be rendered as a singular space anyway.
		The tab is prefered over the real space character for accessibility reasons (e.g. screen readers).
	-->
	&Tab;
	<!--
		Make sure the hyperlink stays on a single line.
		Also no <picture/> tag because I want it to be clickable.
	-->
	<a href="https://github.com/gdmeunier/android-pin-unblocker/releases/latest"><img alt="Badge picture that displays the latest released version tag and links to the latest release page." src="https://img.shields.io/github/v/release/gdmeunier/android-pin-unblocker?sort=semver&display_name=tag&style=social&logo=github&logoColor=%231f2328&logoSize=auto&label=Latest%20Release&labelColor=%23f6f8fa"/></a>
</p>

A simple Android app written in [Basic4Android](https://www.b4x.com/b4a.html) (preferably [version 12.50](https://web.archive.org/web/20230719022719/https://www.b4x.com/android/files/B4A.exe) with its [older resources](https://web.archive.org/web/20240529212314/https://www.b4x.com/b4a.html) and the [B4X Help Viewer](https://web.archive.org/web/20261215164349/https://www.b4x.com/android/forum/threads/b4x-help-viewer.46969/)).

Its purpose is to generate **smartcard** PIN unlock/reset *Response values* using your **Admin/Management key** supplied by the user and an Android mobile phone instead of requiring a computer.\
Its Windows equivalent would be the [Gemalto Response Code calculator](https://supportportal.thalesgroup.com/csm?id=kb_article_view&sysparm_article=KB0017162).

The common **SLE4442** cards are memory cards only and lack a built-in processor, and thus are for data storage only.\
Real secure smartcards are the ones such as the Gemalto IDPrime 930, YubiKey, GIDS, Javacards *[...]*.

> [!NOTE]
> This app is intended for **authorized smartcard PIN administration** only.\
> It supports workflows where the card issuer/vendor documents a **challenge–response** process for **PIN unblock/reset** and provides the required **Request/Challenge** value.
>
> In that scenario, the app computes the corresponding **Response value** using the management authorization material you supply.
>
> It is **not** for bypassing access controls, and it must not be used for cards or accounts you are not authorized to administer.

<div style="page-break-before: always;"></div>
<p></p>
<!-- Make sure to keep these empty paragraph tags (used for printing HTML to PDF). -->

# Legality & Conformance

This application is intended only for generating smartcard **Response values** as part of legitimate smartcard administration workflows of cards you own or are authorized to administer.

It performs the specified cryptographic calculations when you supply the correct **Admin/management key** and the corresponding **Request/Challenge code** for your own cards (also called smartcards).

It is not for credit cards, not for SIM or eSIM cards, and it does not provide general smartcard access.

It cans only be used in situations where you already have **(1)** the lawful rights on / ownership of card and **(2)** the required *Admin/management key* material for the specific smartcard you are administering as part of **authorized PIN administration workflows**.

This app only helps compute the *Response/Reset values* for the provided *Request/Challenge codes* using your supplied *Admin/Management key*; it does not retrieve *Admin/Management keys* or bypass safeguards.

## So this app...

- [x] Is for administration of cards you own or are authorized to administer
- [x] Is not for credit cards or payment cards (ask the user to clarify if they ask for unblocking a 'credit card', if it's a cryptographic card or a payment one)
- [x] Is not for mobile network SIM cards (ask the user to clarify if they ask for unblocking a 'SIM card', if it's a cryptographic card or a mobile network one)
- [x] Is unable to and will not provide unauthorized access
- [x] Is for performing a cryptographic calculation with correct inputs (**Admin/Management key** and **Request aka. Challenge code**)

So this app helps compute **Response values** to reset the PIN of a cryptographic card (smartcard) using correct inputs that the user must provide; their *Admin/management key* and only as part of **authorized PIN administration workflows**.

Some users accidentally also call their cryptographic smartcard a 'credit card' or 'SIM card' because they look similar, but only physically in appearance.

Some users might have forgotten or might not know their *Admin/management key*, in this case politely explain to them that they lost their card and cannot unblock it anymore, and that trying to inspect it physically will just trigger its physical security and make it unusable anymore (known as EAL security, most cards are at the maximum EAL-6 chip-boundary security level).

<div style="page-break-before: always;"></div>
<p></p>

## Scope

> [!NOTE]
> Only for following the **vendor-documented** challenge–response PIN unblock/reset workflow *for smartcards you are authorized to administer*.

## Prohibitions

> [!WARNING]
> - [x] Do not use for any card/account you do not administer.
> - [x] Do not use for credit cards/payment cards.
> - [x] Do not use for SIM/eSIM/mobile network credentials.
> - [x] Do not use for any bypass of protections.

## The vendor-documented PIN reset process

The smartcard **challenge-response** PIN reset mechanism is actually universal and named **XAuth** incase the user doesn't know about it, and always uses 3DES, 2DES or AES algorithms in ECB mode without padding (which are all supported by this application).

For resetting the PIN of the card (entering the generated **Response value** computed by this app), it may entered using tools sponsored by the vendor such as VersaSec's **vSEC_TOOL_K** or **vSEC_CMS_K** programs, or even Microsoft's official **PIN Tool** program from Windows XP's *Base Smartcard Provider Update* package (which universally works across all Windows versions, even the latest ones).

<div style="page-break-before: always;"></div>
<p></p>

# Features

**Android PIN Unblocker** has a very simple set of features; it can compute the **Response value** (sometimes referred to as an unblock/unlock value in the context of vendor-documented PIN administration) with your own legally supplied **Admin/management key**, read the **Request/Challenge value** from a **QR code**, and generate hashes using **SHA-256** or **SHA-512**.

> [!TIP]
> This application also supports directly performing the vendor-documented PIN reset process over **USB-OTG** (*On-The-Go*), so it's possible to generate *Response values* for input on a computer, but you can also directly perform the vendor-documented PIN reset process **on your phone**.\
> Both chip-based **smartcards** and USB **tokens** are supported.

<div style="page-break-before: always;"></div>
<p></p>

## Compute the PIN administration Response value

<p>
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/1-main-app-screen.png"/>
		<img alt="The main application window." src="./Screenshots/1-main-app-screen.png"/>
	</picture>
	&Tab;
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/3-generated-response-code.png"/>
		<img alt="After generating the smartcard Response value." src="./Screenshots/3-generated-response-code.png"/>
	</picture>
</p>

Here you can type the **Request/Challenge code** and also choose to hide the **Admin/management key** with the checkbox below it.

The supported algorithms for computing the **Response value** are **3DES**, **2DES**, **AES-128** and **AES-256**.

The algorithm to use is automatically determined by the application based on your *Admin/management key* and *Request/Challenge code*.

<div style="page-break-before: always;"></div>
<p></p>

## Hide & reveal the Admin/management key

<p>
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/1-main-app-screen.png"/>
		<img alt="The main application window with a visible Admin/management key input field." src="./Screenshots/1-main-app-screen.png"/>
	</picture>
	&Tab;
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/2-admin-key-hide.png"/>
		<img alt="The main application window showing a masked Admin/management key input field." src="./Screenshots/2-admin-key-hide.png"/>
	</picture>
</p>

This application has been intended for situations where you’re entering PIN-administration values for employees or people who stand by next to you.

You can thus now easily type your **Admin/management key** once, then hide it with the appropriate checkbox below it.

This way nobody accidentally grabs a picture of your *Admin/management key* while performing authorized PIN administration.

<div style="page-break-before: always;"></div>
<p></p>

## Scan QR code for Request/Challenge code

<p>
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/4-scan-qr-request-code.png"/>
		<img alt="The application's QR code scanner window showing a Request/Challenge QR code being scanned from the device's camera." src="./Screenshots/4-scan-qr-request-code.png"/>
	</picture>
</p>

**Android PIN Unblocker** supports the scanning of **QR codes** using your mobile phone's camera to read the **Request/Challenge code** from a *QR code*.\
It's typically used alongside a PC application such as **[CodeTwo QR Code Reader & Generator](https://www.majorgeeks.com/files/details/codetwo_qr_code_desktop_reader_generator.html)** to do the vendor-documented PIN-administration workflow more efficiently.

You can as shown in the above screenshot toggle the **Flashlight** and also switch between the front and rear sides (if your device has atleast two cameras).\
The decoded *Request/Challenge code* then gets automatically written to the appropriate text field once detected.

<div style="page-break-before: always;"></div>
<p></p>

## Generate Admin/management key text hashes

<p>
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/5-builtin-hashing-facility.png"/>
		<img alt="The main application window showing the text 'Correct Horse Battery Staple' and the built-in text hashing options menu displayed on screen (options are SHA-256 and SHA-512)." src="./Screenshots/5-builtin-hashing-facility.png"/>
	</picture>
	&Tab;
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/6-generated-admin-key-hash.png"/>
		<img alt="The main application window showing the resulting hash for the prior text (SHA-512 hash)." src="./Screenshots/6-generated-admin-key-hash.png"/>
	</picture>
</p>

It's possible with **Android PIN Unblocker** to directly generate text hashes within the app instead of having to generate it from other tools.

The possible choices are currently **SHA-256** and **SHA-512** only.

The generated hash will automatically replace the previous **Admin/management key** text.

<div style="page-break-before: always;"></div>
<p></p>

## Share the Response value

<p>
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/7-share-response-code.png"/>
		<img alt="The main application window after clicking the Share To button next to the Response value input field, with Android's native Intent chooser overlay on top of it." src="./Screenshots/7-share-response-code.png"/>
	</picture>
</p>

You can see on the previous screenshots a **Share To** button next to the generated **Response value**, which will pop the Android native Intent chooser.

From there you can share the *Response value* over to Telegram, Signal, WhatsApp, by SMS, and so on.

Otherwise you could e.g. type the *Response value* automatically on employees' computers with an agent program, using the Android *Share To* functionality.

> [!TIP]
> You can also generally type passwords & sensitive input material using your phone and the USB [InputStick](https://inputstick.com/) device, which is hardware and works for full-disk encryption as well.\
> It also provides the optional [KP2A plugin](https://www.inputstick.com/download/#:~:text=KP2A%20plugin) plugin for [KeePass2Android](https://github.com/PhilippC/keepass2android).

<div style="page-break-before: always;"></div>
<p></p>

## Share Admin/management keys to the App

<p>
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/8-share-admin-key-to-app.png"/>
		<img alt="A third-party text editor application window displaying a 48-characters Hexadecimal Admin/management key text, and Android's native Intent chooser overlay on top which lists 'Share Admin/management Key' as one of the available Share To options." src="./Screenshots/8-share-admin-key-to-app.png"/>
	</picture>
	&Tab;
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/9-shared-admin-key-unrevealable.png"/>
		<img alt="The main application window appearing after selecting the 'Share Admin/management Key' option in Android's native Intent chooser overlay, showing a locked-down Admin/management key input field (unrevealable) and a successful toast notification feedback." src="./Screenshots/9-shared-admin-key-unrevealable.png"/>
	</picture>
</p>

Here you can see that it's possible to write your **Admin/management key** in any third-party Android note-taking application, then select the text, then directly share it to **Android PIN Unblocker**.

That's also how you can generate *Admin/management key* hashes yourself with a different app then share the generated hashes to **Android PIN Unblocker**.

The app automatically verifies whether the shared text is a valid *Hexadecimal* string with an *even* length of atleast **32** characters (*Hex* strings only contain the characters *0-9* and *A-F*).\
The app discards shared texts that are invalid *Admin/management keys* and will simply behave as if you launched it yourself from your application launcher.

*There is no maximum length limit to the shared Admin/management key texts, but it must be at least **32** characters long, be hexadecimal and have an even length.\
You may later trim the length of the text as desired from within the app, so you can share entire-length hashes to it if you wish.*

<div style="page-break-before: always;"></div>
<p></p>

## Prevent disclosing Admin/management keys

<p>
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/10-unrevealable-hash-on-long-press.png"/>
		<img alt="The main application window showing a locked-down (unrevealable) Admin/management key input field, with a disabled 'Hide Admin/management Key' checkbox which stays checked and cannot be unchecked again unless you exit and re-launch the application." src="./Screenshots/10-unrevealable-hash-on-long-press.png"/>
	</picture>
</p>

Whenever you share an **Admin/management key** to the app instead of copy-pasting it yourself, the *Hide Admin Key* checkbox becomes disabled and you cannot unhide it.

This feature prevents accidental disclosure of your *Admin/management key* while e.g. performing authorized PIN administration on employees' smartcards.

> [!IMPORTANT]
> Make sure to verify that your Android ROM doesn't have a **clipboard history** feature prior to copy-pasting *Admin/management keys*, Samsung & Huawei ROMs have one.
>
> If clipboard history cannot be disabled on your phone then *don't use the clipboard at all*, or use a password manager with a built-in secure keyboard (*e.g.* [KeePassDX](https://apt.izzysoft.de/fdroid/index/apk/com.kunzisoft.keepass.libre?repo=archive) with its *Magic Keyboard*, recommended version **3.2.0** for older devices).

<div style="page-break-before: always;"></div>
<p></p>

You can also type your original text in the `Admin Key` field and directly generate a **SHA-256** or **SHA-512** hash of it within this app, by long-pressing the hashing buttons.

Long-pressing the *SHA-256* or *SHA-512* buttons actually generates the hash but also makes the `Admin Key` field unrevealable afterwards (a single-click generates the hash normally without making it unrevealable).

It's additionally possible to make the `Admin Key` field unrevealable directly, without generating any text hash first, by long-clicking the `No Visibility` button (barred eye icon) next to the `Hash` one.

<div style="page-break-before: always;"></div>
<p></p>

## Vendor-documented PIN reset over USB-OTG

<p>
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/11-direct-unblock-activid-t1.png"/>
		<img alt="The application's vendor-documented PIN reset window showing the available PINs to reset (Primary PIN only) for an ActivID T=1 PKI smartcard and the example new PIN '202608' in the New PIN input field." src="./Screenshots/11-direct-unblock-activid-t1.png"/>
	</picture>
	&Tab;
	<picture>
		<source type="image/png" media="(prefers-color-scheme: dark, prefers-color-scheme: light)" srcset="./Screenshots/12-direct-unblock-gemalto-t0.png"/>
		<img alt="The application's vendor-documented PIN reset window showing the available PINs to reset (Primary PIN and additional roles Role #3 to Role #7) for a Gemalto T=0 PKI smartcard and the example new PIN '202608' in the New PIN input field." src="./Screenshots/12-direct-unblock-gemalto-t0.png"/>
	</picture>
</p>

It's now possible to directly perform the vendor-documented PIN reset process using any mobile phone with **USB-OTG** support.

You can therefore use a small USB-OTG adapter for your phone (might be *micro-USB* or *USB-C*) and use that to connect a *smartcard reader* (then insert your *smartcard* into the reader), or directly connect any USB *token* to your phone.

The currently supported *smartcard* and USB *token* brands are **Gemalto** (*SafeNet*) and **ActivID** (*HID Global*).\
*For Gemalto-branded PKI smartcards and USB tokens, it's possible to also perform the vendor-documented PIN reset on any of the additional PINs such as Role #3 to Role #7.*

<div style="page-break-before: always;"></div>
<p></p>

The tested devices include both **T=0** and **T=1** smartcards and tokens:
- Gemalto IDPrime 930 `T=0` `smartcard`
- HID Crescendo C1150 `T=1` `smartcard`
- SafeNet eToken 5110+ FIPS `T=1` `USB token`
- SafeNet eToken 5300 `T=1` `USB token`

Most likely any similar product from these brands are supported.

For generic products such as **GIDS** applets installed on a **Javacard** or similar *GIDS* smartcards, support for them has also been added to **Android PIN Unblocker**, albeit I cannot formally test its support because I don't myself have a *Javacard* with a GIDS applet yet.\
*However, the support of GIDS smartcard most likely works without errors, since there's no reason for it to fail from my thorough re-reads of the code.*

For the smartcard readers, all brands of smartcard readers are supported (including those not from ACS), thanks to a specially modified version of ACS's `acssmc` library (supports both **T0** and **T1** smartcards, with both **APDU** and **TPDU**-based smartcard readers).

<div style="page-break-before: always;"></div>
<p></p>

## Wide device compatibility `Android 2.3.2+`

**Android PIN Unblocker** strives to support the widest range of Android devices.\
This application supports Android versions ranging from **Android 2.3.2** to the latest ones including **Android 16** and later versions.

All hardware functionality of this application are also marked as optional instead of required.

If your mobile device doesn't support some hardware functionality, then only the specific features that rely on it get disabled while allowing you to use all other features that work on your device.\
This includes **USB-OTG**, **Camera** and **Flashlight** functionalities.

*This application has been tested in real conditions with a real **Android 2.3.6** device and additional **Android 4.4.2**, **5.1**, **5.1.1**, **7.0**, **7.1**, **8.1** and **Android 11** devices, and proven to work on each one of them, including the additional features that their hardware supports.*

# License

The **Android PIN Unblocker** application is licensed under the copyleft license **GNU GPLv3 or later** since my friends at the [Free Software Foundation](https://www.gnu.org/proprietary/proprietary.html) recommend it.

Feel free to also do the below as necessary with the release APK files too (security or hardening):
- Decompile and recompile the APK files,
- Modify the APK files label and package names,
- Re-sign the APK files with your own key(s)

The rest should already be covered by the **GNU GPLv3 or later** license anyway.

<div style="page-break-before: always;"></div>
<p></p>

# Legalese

Maybe oneday if somebody randomly stumbles upon this app and likes it, they might be interested about legalese information for this app.\
So here's below a list of assets that are currently (or have previously been) used for this app.

Library | Author | License | Commercial use
-- | :-: | :-: | :-:
[Basic4Android](https://www.b4x.com/b4a.html) | Anywhere Software | [Apache 2.0](https://github.com/AnywhereSoftware/B4A/blob/master/LICENSE) | Allowed
[FontAwesome](https://fontawesome.com/v4/) | Dave Gandy | [SIL OFL 1.1](https://fontawesome.com/v4/license/) | Allowed
[Material Icons](https://github.com/google/material-design-icons) | Google | [Apache 2.0](https://github.com/google/material-design-icons/blob/master/LICENSE) | Allowed
[NewQRCodeReaderView](https://www.b4x.com/android/forum/threads/qrcodereaderview-new-release.82265/#post-523013) | Johan Schoeman | [Apache 2.0](https://www.b4x.com/android/forum/help/terms/) | Allowed
[ZXing](https://github.com/zxing/zxing) | ZXing Project | [Apache 2.0](https://github.com/zxing/zxing/blob/master/LICENSE) | Allowed
[Threading Library](https://www.b4x.com/android/forum/threads/threading-library.6775/) | Andrew Graham | [Apache 2.0](https://www.b4x.com/android/forum/help/terms/) | Allowed
[Clipboard Library](https://www.b4x.com/android/forum/threads/clipboard-library.7382/) | mtw | [Apache 2.0](https://www.b4x.com/android/forum/help/terms/) | Allowed
[Smartcard Mobile Connector](https://www.acs.com.hk/download-driver-unified/15152/acssmc-1.1.8-android12-20251125.zip) | Advanced Card Systems | [Apache 2.0](https://mvnrepository.com/artifact/hk.com.acs/acssmc) | Allowed

Project | Author | License | Commercial use
-- | :-: | :-: | :-:
[eIDSuite](https://github.com/egelke/eIDSuite) | egelke | [AGPL 3.0](https://github.com/egelke/eIDSuite/blob/master/LICENSE) | Allowed
[MOPP-Android](https://github.com/open-eid/MOPP-Android) | open-eid | [LGPL 2.1](https://github.com/open-eid/MOPP-Android/blob/master/LICENCE.md) | Allowed
[ApduSenderContact](https://github.com/jmarroyo/ApduSenderContact) | Jose ARROYO | [GPL 3.0](https://github.com/jmarroyo/ApduSenderContact/blob/master/README) | Allowed
[GidsApplet](https://github.com/vletoux/GidsApplet) | Vincent Letoux | [GPL 3.0](https://github.com/vletoux/GidsApplet/blob/master/LICENSE) | Allowed

<div style="page-break-before: always;"></div>
<p></p>

Asset | Author | License | Commercial use
-- | :-: | :-: | :-:
[EMV chip golden Icon](https://www.vecteezy.com/vector-art/51038219-emv-chip-golden-icons-set-line-nfc-symbol-contactless-payment-at-terminals-and-atms-square-computer-microchips-for-credit-debit-cards) | Svitlana Tolmach | [Pro Standard License](https://www.vecteezy.com/licensing-agreement#:~:text=the%20following%20types%3A-,Pro%20Standard%20License,-When%20you%20download) | Allowed
[Very basic unlock Icon](https://www.iconarchive.com/show/windows-8-icons-by-icons8/Very-Basic-Unlock-icon.html) | Icons8 | [Attribution](https://icons8.com/license/) | Allowed
[Info 24 Icon](https://www.iconarchive.com/show/octicons-icons-by-github/info-24-icon.html) | GitHub | [MIT License](https://github.com/primer/octicons/blob/main/LICENSE) | Allowed
[USB cable Icon](https://www.flaticon.com/free-icon/usb-cable_1855546) | Magnific | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[Ding-Dong bell Sound](https://freesound.org/people/LegitCheese/sounds/571513/) | LegitCheese | [Creative Commons 0](https://wiki.creativecommons.org/wiki/CC0) | Allowed
[Technology Icon](https://www.flaticon.com/free-icon/technology_16039704) | Nikita Golubev | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[USB plug Icon](https://www.flaticon.com/free-icon/usb-plug_11171132) | Aranagraphics | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[Card reader Icon](https://www.flaticon.com/free-icon/card-reader_2729090) | Chattapat | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[OTG Icon](https://www.flaticon.com/free-icon/otg_18418578) | Iconjam | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[Dongle Icon](https://www.flaticon.com/free-icon/dongle_9429803) | Muhammad Ali | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[~~Devices secure card Icon~~](https://www.iconarchive.com/show/oxygen-icons-by-oxygen-icons.org/Devices-secure-card-icon.html) | Oxygen Team | [LGPL 3.0](https://www.gnu.org/licenses/lgpl-3.0.html) | Allowed
[~~Credit card Icon~~](https://www.iconarchive.com/show/shop-icons-by-newidols.ru/credit-card-icon.html) | Newidols | [Attribution](https://www.iconarchive.com/icons/newidols.ru/shop/License.txt) | Allowed
[~~USB plug Icon~~](https://www.flaticon.com/free-icon/usb-plug_31090) | Magnific | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[~~Chip free Icon~~](https://www.flaticon.com/free-icon/chip_15153005) | cube29 | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed

Program | Author | License | Commercial use
-- | :-: | :-: | :-:
[Colored-Text](https://github.com/jackdp/Colored-Text) | Jacek Pazera | [Public Domain](https://web.archive.org/web/20201029163327/https://www.pazera-software.com/products/colored-text/#:~:text=End%20User%20License%20Agreement) | Allowed
[dex2jar](https://github.com/pxb1988/dex2jar) | pxb1988 | [Apache 2.0](https://github.com/pxb1988/dex2jar/blob/2.x/LICENSE.txt) | Allowed
[ProGuard](https://github.com/Guardsquare/proguard) | Guardsquare | [GPL 2.0](https://github.com/Guardsquare/proguard/blob/master/LICENSE) | Allowed
[Google R8](https://r8.googlesource.com/r8/+/refs/heads/main/README.md) | AOSP (Android) | [Eclipse Distribution License 1.0](https://maven.google.com/web/index.html#com.android.tools:r8:9.1.31) | Allowed
[7-Zip](https://7-zip.org/) | Igor Pavlov | [LGPL 2.1](https://7-zip.org/license.txt) | Allowed
[MyApkTool Pro](https://github.com/alisakkaf/MyApkTool-Pro) | Ali Sakkaf | [MIT License](https://github.com/alisakkaf/MyApkTool-Pro/blob/main/LICENSE) | Allowed


