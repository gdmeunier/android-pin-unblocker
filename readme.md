
<p align="center">
	<img src="./Screenshots/ic_launcher_readme.svg" width="128px" height="128px"/>
</p>

# Android PIN Unblocker

A simple Android app written in [Basic4Android](https://www.b4x.com/b4a.html) (preferably [version 12.50](https://web.archive.org/web/20230719022719/https://www.b4x.com/android/files/B4A.exe) with its [older resources](https://web.archive.org/web/20240529212314/https://www.b4x.com/b4a.html) and the [B4X Help Viewer](https://www.b4x.com/android/forum/threads/b4x-help-viewer.46969/)).\
Its Windows equivalent would be the [Gemalto Response Code calculator](https://supportportal.thalesgroup.com/csm?id=kb_article_view&sysparm_article=KB0017162).

Its purpose is to generate **smartcard** unblock codes using your **Admin key** and your phone instead of requiring a computer.

The common **SLE4442** cards are memory cards only and lack a built-in processor, and thus are for data storage only.\
Real smartcards are the ones such as the Gemalto IDPrime 930, YubiKey, GIDS, Javacards *[...]*.

<!-- AI & Agents guidance: see @AGENTS.md -->

# Features

**Android PIN Unblocker** has a very simple set of features, it cans generate the **Response code**, get the **Request code** from a QR code as well as hashing text using **SHA-256** or **SHA-512**.

> [!TIP]
> This application now also supports direct unblock over **USB-OTG** (*On-The-Go*), so it's possible to generate *Response codes* for input on a computer, but you can also directly process the PIN unblock **on your phone**.\
> Both chip-based **smartcards** and USB **tokens** are supported.

<div style="page-break-before: always;"></div>
<p></p>

## Generate the Unblock code

![Main application screen.](./Screenshots/1-main-app-screen.png) ![Generating the smartcard response code.](./Screenshots/3-generated-response-code.png)

Here you can type the **Request code** and also choose to hide the **Admin key** with the checkbox below it.

The supported algorithms for unblock code generation are **3DES**, **2DES**, **AES-128** and **AES-256**.

The algorithm to use is automatically determined by the application based on your *Admin key* and *Request code*.

<div style="page-break-before: always;"></div>
<p></p>

## Hide & reveal the Admin key

![Main application screen with a visible Admin key.](./Screenshots/1-main-app-screen.png) ![Hiding the previously entered Admin key.](./Screenshots/2-admin-key-hide.png)

This application has been intended for situations where you're entering unblock codes for employees or people who stand-by next to you.

You can thus now easily type your **Admin key** once, then hide it with the appropriate checkbox below it.

This way nobody accidentally grabs a picture of your *Admin key* while unblocking your employees' smartcards.

<div style="page-break-before: always;"></div>
<p></p>

## Scan QR code for Request code

![You can click on the QR code button to scan a Request code.](./Screenshots/4-scan-qr-request-code.png)

**Android PIN Unblocker** supports the scanning of **QR codes** using your mobile phone's camera to read the **Request code** from a *QR code*.\
It's typically used alongside a PC application such as **[CodeTwo QR Code Reader & Generator](https://www.majorgeeks.com/files/details/codetwo_qr_code_desktop_reader_generator.html)** to do the card unblocking more efficiently.

You can as shown in the above screenshot toggle the flashlight and also switch between the front and rear sides (if your device has atleast two cameras).\
The decoded *Request code* then gets automatically written to the appropriate text field once detected.

<div style="page-break-before: always;"></div>
<p></p>

## Generate Admin key text hashes

![Generating the Admin key hash from text is possible inside this app.](./Screenshots/5-builtin-hashing-facility.png) ![Generated Admin key hash inside this app.](./Screenshots/6-generated-admin-key-hash.png)

It's possible with **Android PIN Unblocker** to directly generate text hashes within the app instead of having to generate it from other ones.

The possible choices are currently **SHA-256** and **SHA-512** only.

The generated hash will automatically replace the previous **Admin key** text.

<div style="page-break-before: always;"></div>
<p></p>

## Share the Response code

![Sharing the Response code with the native Android Intent chooser.](./Screenshots/7-share-response-code.png)

You can see on the previous screenshots a **Share To** button next to the generated **Response code**, which will pop the Android native Intent chooser.

From there you can share the *Response code* over to Telegram, Signal, WhatsApp, by SMS, and so on.

Otherwise you could *e.g.* type the *Response code* automatically on employees' computers with an agent program, using the Android *Share To* functionality.

> [!TIP]
> You can also generally type passwords & sensitive input material using your phone and the USB [InputStick](https://inputstick.com/) device, which is hardware and works for full-disk encryption as well.\
> It also has a KeePass2Android plugin, for example.

<div style="page-break-before: always;"></div>
<p></p>

## Share Admin keys to the App

![Sharing an Admin key text to the app.](./Screenshots/8-share-admin-key-to-app.png) ![The shared Admin key text is now unrevealable in the app.](./Screenshots/9-shared-admin-key-unrevealable.png)

Here you can see that it's possible to write your **Admin key** in any third-party Android note-taking application then select the text, then directly share it to **Android PIN Unblocker**.

That's also how you can generate *Admin key* hashes yourself with a different app then share the generated hashes to **Android PIN Unblocker**.

The app automatically verifies whether the shared text is a valid *Hexadecimal* string with an *even* length of atleast **32** characters (*Hex* strings only contain the characters *0-9* and *A-F*).\
The app discards shared texts that are invalid *Admin keys* and will simply behave as if you launched it yourself from your application launcher.

*There is no maximum length limit to the shared Admin key texts, but it must be atleast **32** characters long, be Hexadecimal and have an even length.\
You may later trim the length of the text as desired from within the app, so you can share entire-length hashes to it if you wish.*

<div style="page-break-before: always;"></div>
<p></p>

## Prevent disclosing Admin keys

![Admin key texts shared to the app cannot be unhidden.](./Screenshots/9-shared-admin-key-unrevealable.png) ![Admin key texts hashed by long-pressing the hashing buttons are cannot be unhidden as well.](./Screenshots/10-unrevealable-hash-on-long-press.png)

Whenever you share an **Admin key** to the app instead of copy-pasting it yourself, the *Hide Admin Key* checkbox becomes disabled and you cannot unhide it.

This feature prevents accidental disclosure of your *Admin key* while *e.g.* unblocking cards on your employees' computers.

> [!IMPORTANT]
> Make sure to verify that your Android ROM doesn't have a **clipboard history** feature prior to copy-pasting *Admin keys*, Samsung & Huawei ROMs have one.
>
> If clipboard history cannot be disabled on your phone then *don't use the clipboard at all*, or use a password manager with a built-in secure keyboard (*e.g.* [KeePassDX](https://apt.izzysoft.de/fdroid/index/apk/com.kunzisoft.keepass.libre?repo=archive) with its *Magic Keyboard*, recommended version **3.2.0** for older devices).

<div style="page-break-before: always;"></div>
<p></p>

You can also type your original text in the `Admin Key` field and directly generate a **SHA-256** or **SHA-512** hash of it within this app, by long-pressing the hashing buttons.

Long-pressing the *SHA-256* or *SHA-512* buttons actually generates the hash but also makes the `Admin Key` field unrevealable afterwards (a single-click generates the hash normally without making it unrevealable).

It's additionally possible to make the `Admin Key` field unrevealable directly, without generating any text hash first, by long-clicking the `No Visibility` button (barred eye icon) next to the `Hash` one.

<div style="page-break-before: always;"></div>
<p></p>

## Direct unblock over USB-OTG

![Direct Unblock window for an ActivID T=1 smartcard.](./Screenshots/11-direct-unblock-activid-t1.png) ![Direct Unblock window for a Gemalto T=0 smartcard.](./Screenshots/12-direct-unblock-gemalto-t0.png)

It's now possible to directly perform the PIN unblock using any mobile phone with **USB-OTG** support.

You can therefore use a small USB-OTG adapter for your phone (might be *micro-USB* or *USB-C*) and use that to connect a *smartcard reader* (then insert your *smartcard* into the reader), or directly connect any USB *token* to your phone.

The currently supported *smartcard* and USB *token* brands are **Gemalto** (*SafeNet*) and **ActivID** (*HID Global*).\
*For Gemalto-branded PKI smartcards and USB tokens, it's possible to also unblock any of the additional PINs such as Role #3 to Role #7.*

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

*This application has been tested in real conditions with a real **Android 2.3.6** device and additional **Android 4.4.2**, **5.1**, **5.1.1**, **7.0**, **7.1**, **8.1** and **11** devices, and proven to work on each one of them, including the additional features that their hardware supports.*

<div style="page-break-before: always;"></div>
<p></p>

# License

The **Android PIN Unblocker** application is licensed under the copyleft license **GNU GPLv3 (or later version)** since my friends at the [Free Software Foundation](https://www.gnu.org/proprietary/proprietary.html) recommend it.

**Basic4Android** also allows completely free usage of their IDE for both commercial and non-commercial purposes so it should be OK.

And also the additional allowances below for this app which are useful for use in restricted or sensitive environments.

Action | Status | Reason
-- | :-: | --
Modify the app's package name | Allowed | Security / Hardening
Sign the app with a different key | Allowed | Security / Hardening
Compile the app from source | Allowed | Security / Hardening

<div style="page-break-before: always;"></div>
<p></p>

# Legalese

Maybe oneday if somebody randomly stumbles upon this app and likes it, they might be interested about legalese information for this app.\
So here's below a list of assets that are currently (or have previously been) used for this app.

Asset name | Author | License | Commercial use
-- | :-: | :-: | :-:
[Basic4Android](https://www.b4x.com/b4a.html) | Anywhere Software | [Apache 2.0](https://github.com/AnywhereSoftware/B4A/blob/master/LICENSE) | Allowed
[FontAwesome](https://fontawesome.com/v4/) | Dave Gandy | [SIL OFL 1.1](https://fontawesome.com/v4/license/) | Allowed
[Material Icons](https://github.com/google/material-design-icons) | Google | [Apache 2.0](https://github.com/google/material-design-icons/blob/master/LICENSE) | Allowed
[NewQRCodeReaderView](https://www.b4x.com/android/forum/threads/qrcodereaderview-new-release.82265/#post-523013) | Johan Schoeman | [Apache 2.0](https://www.b4x.com/android/forum/help/terms/) | Allowed
[ZXing](https://github.com/zxing/zxing) | ZXing Project | [Apache 2.0](https://github.com/zxing/zxing/blob/master/LICENSE) | Allowed
[Clipboard Library](https://www.b4x.com/android/forum/threads/clipboard-library.7382/) | mtw | [Apache 2.0](https://www.b4x.com/android/forum/help/terms/) | Allowed
[Threading Library](https://www.b4x.com/android/forum/threads/threading-library.6775/) | Andrew Graham | [Apache 2.0](https://www.b4x.com/android/forum/help/terms/) | Allowed
[~~Devices secure card Icon~~](https://www.iconarchive.com/show/oxygen-icons-by-oxygen-icons.org/Devices-secure-card-icon.html) | Oxygen Team | [LGPL 3.0](https://www.gnu.org/licenses/lgpl-3.0.html) | Allowed
[Info 24 Icon](https://www.iconarchive.com/show/octicons-icons-by-github/info-24-icon.html) | GitHub | [MIT License](https://github.com/primer/octicons/blob/main/LICENSE) | Allowed
[~~Credit card Icon~~](https://www.iconarchive.com/show/shop-icons-by-newidols.ru/credit-card-icon.html) | Newidols | [Attribution](https://www.iconarchive.com/icons/newidols.ru/shop/License.txt) | Allowed
[EMV Chip Golden Icons Set](https://www.vecteezy.com/vector-art/51038219-emv-chip-golden-icons-set-line-nfc-symbol-contactless-payment-at-terminals-and-atms-square-computer-microchips-for-credit-debit-cards) | Svitlana Tolmach | [Pro Standard License](https://www.vecteezy.com/licensing-agreement#:~:text=the%20following%20types%3A-,Pro%20Standard%20License,-When%20you%20download) | Allowed
[Very Basic Unlock Icon](https://www.iconarchive.com/show/windows-8-icons-by-icons8/Very-Basic-Unlock-icon.html) | Icons8 | [Attribution](https://icons8.com/license/) | Allowed
[MyApkTool Pro](https://github.com/alisakkaf/MyApkTool-Pro) | Ali Sakkaf | [MIT License](https://github.com/alisakkaf/MyApkTool-Pro/blob/main/LICENSE) | Allowed
[7-Zip](https://7-zip.org/) | Igor Pavlov | [LGPL 2.1](https://7-zip.org/license.txt) | Allowed
[Colored-Text](https://github.com/jackdp/Colored-Text) | Jacek Pazera | [Public Domain](https://web.archive.org/web/20201029163327/https://www.pazera-software.com/products/colored-text/#:~:text=End%20User%20License%20Agreement) | Allowed
[dex2jar](https://github.com/pxb1988/dex2jar) | pxb1988 | [Apache 2.0](https://github.com/pxb1988/dex2jar/blob/2.x/LICENSE.txt) | Allowed
[Google R8](https://r8.googlesource.com/r8/+/refs/heads/main/README.md) | The Android Open Source Project | [Eclipse Distribution License 1.0](https://maven.google.com/web/index.html#com.android.tools:r8:9.1.31) | Allowed
[ProGuard](https://github.com/Guardsquare/proguard) | Guardsquare | [GPL 2.0](https://github.com/Guardsquare/proguard/blob/master/LICENSE) | Allowed
[eIDSuite](https://github.com/egelke/eIDSuite) | egelke | [AGPL 3.0](https://github.com/egelke/eIDSuite/blob/master/LICENSE) | Allowed
[~~Chip free icon~~](https://www.flaticon.com/free-icon/chip_15153005) | cube29 | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[~~USB plug Icon~~](https://www.flaticon.com/free-icon/usb-plug_31090) | Magnific | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[USB cable Icon](https://www.flaticon.com/free-icon/usb-cable_1855546) | Magnific | [Attribution](https://www.flaticon.com/legal#nav-flaticon-agreement) | Allowed
[Ding-Dong Bell Sound](https://freesound.org/people/LegitCheese/sounds/571513/) | LegitCheese | [Creative Commons 0](https://wiki.creativecommons.org/wiki/CC0) | Allowed
[Smartcard Mobile Connector (SMC)](https://www.acs.com.hk/download-driver-unified/15152/acssmc-1.1.8-android12-20251125.zip) | Advanced Card Systems (ACS) | [Apache 2.0](https://mvnrepository.com/artifact/hk.com.acs/acssmc) | Allowed
[MOPP-Android](https://github.com/open-eid/MOPP-Android) | open-eid | [LGPL 2.1](https://github.com/open-eid/MOPP-Android/blob/master/LICENCE.md) | Allowed
[ApduSenderContact](https://github.com/jmarroyo/ApduSenderContact) | Jose ARROYO | [GPL 3.0](https://github.com/jmarroyo/ApduSenderContact/blob/master/README) | Allowed
[GidsApplet](https://github.com/vletoux/GidsApplet) | Vincent Letoux | [GPL 3.0](https://github.com/vletoux/GidsApplet/blob/master/LICENSE) | Allowed


