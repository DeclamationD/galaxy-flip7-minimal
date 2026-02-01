# Galaxy Z Flip 7 App Evaluation

**Device:** R5CY930WRXJ
**Total Packages:** 521
**Currently Disabled:** 3 (com.android.virtualization.terminal, com.google.android.gms.supervision, com.samsung.android.knox.zt.framework)

---

## GOOGLE APPS (73 packages)

### Likely Safe to Remove (User-facing apps you may not need)

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.google.android.apps.bard | **Google Gemini/Bard** | Google's AI chatbot assistant app. Provides conversational AI features, can generate text, answer questions, help with tasks. Completely optional - removing has no system impact. | SAFE |
| com.google.android.apps.aiwallpapers | **AI Wallpapers** | Google's AI-generated wallpaper creator. Uses generative AI to create custom wallpapers based on prompts. Purely cosmetic feature, no system dependencies. | SAFE |
| com.google.android.apps.docs | **Google Drive** | Cloud storage and file sync service. Allows accessing, uploading, and sharing files stored in Google Drive. If you don't use Google Drive, safe to remove. Gmail attachments and other Google services may prompt you to reinstall. | SAFE |
| com.google.android.apps.maps | **Google Maps** | Navigation and mapping application. Provides turn-by-turn directions, location search, reviews, transit info. Essential if you use it for navigation, but many alternatives exist (Waze, Apple Maps via web, etc.). | SAFE |
| com.google.android.apps.tachyon | **Google Meet/Duo** | Video calling application. Enables video and voice calls to other users. If you use other apps for video calls (WhatsApp, FaceTime, Zoom), safe to remove. | SAFE |
| com.google.android.apps.translate | **Google Translate** | Real-time translation app. Translates text, speech, images, and conversations between languages. Useful for travel but completely optional. | SAFE |
| com.google.android.gm | **Gmail** | Google's email client. Handles email for Gmail accounts and can connect to other email providers via IMAP/POP. If you use another email app, safe to remove. Note: some apps may expect Gmail for "share via email" features. | SAFE |
| com.google.android.calendar | **Google Calendar** | Calendar and scheduling app. Syncs with Google Calendar service, shows events, reminders, goals. Samsung Calendar is an alternative if you prefer. | SAFE |
| com.google.android.keep | **Google Keep** | Note-taking application. Creates notes, lists, voice memos that sync across devices. Samsung Notes is preinstalled as alternative. | SAFE |
| com.google.android.googlequicksearchbox | **Google Search/Assistant** | The main Google app providing search bar widget, Google Assistant voice commands, Discover feed, and search functionality. Removing disables "OK Google" and search widget. Phone will still function. | SAFE |
| com.google.android.apps.tycho | **Google Contacts** | Standalone contacts app from Google. Syncs contacts with Google account. Samsung Contacts handles this already, so this is redundant. | SAFE |
| com.google.android.apps.messaging | **Google Messages** | Google's SMS/RCS messaging app. Provides text messaging with RCS (chat features) support. Samsung Messages is preinstalled - this is redundant unless you prefer Google Messages for RCS. | SAFE |
| com.google.android.apps.turbo | **Device Health Services** | Battery and device optimization service from Google. Provides adaptive battery predictions and battery health info. Samsung has its own device care (com.samsung.android.lool). May be redundant. | LOW RISK |
| com.google.audio.hearing.visualization.accessibility.scribe | **Live Transcribe/Scribe** | Accessibility app that provides real-time speech-to-text transcription for deaf/hard of hearing users. If you don't need this accessibility feature, safe to remove. | SAFE |
| com.google.android.apps.accessibility.voiceaccess | **Voice Access** | Accessibility app allowing hands-free phone control via voice commands. Useful for users with motor impairments. If you don't need this, safe to remove. | SAFE |
| com.google.ar.core | **Google AR Core** | Augmented reality platform. Enables AR features in apps like measuring, AR games, furniture preview apps. If you don't use AR apps, safe to remove. Some apps may not work without it. | LOW RISK |

### System/Framework - Evaluate Carefully

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.google.android.gms | **Google Play Services** | Core Google services framework. Handles authentication, location services, push notifications, Google account sync, in-app purchases, and APIs for most apps. **DO NOT REMOVE** - removing breaks most third-party apps. | CRITICAL |
| com.google.android.gsf | **Google Services Framework** | Low-level framework for Google services. Handles cloud messaging, account management, licensing checks. **DO NOT REMOVE** - required for Play Store and most apps to function. | CRITICAL |
| com.android.vending | **Google Play Store** | App store for downloading and updating applications. Essential for installing apps unless you exclusively sideload. **DO NOT REMOVE** unless you're committed to sideloading everything. | CRITICAL |
| com.google.android.webview | **Android System WebView** | Renders web content inside apps. Many apps use this to display web pages, help screens, login pages. **DO NOT REMOVE** - breaks in-app browsers and many app features. | CRITICAL |
| com.google.android.permissioncontroller | **Permission Controller** | Manages app permissions (camera, microphone, location, etc.). Part of Android's privacy system. **DO NOT REMOVE** - breaks permission management. | CRITICAL |
| com.google.android.packageinstaller | **Package Installer** | Handles APK installation. Required to install any app. **DO NOT REMOVE**. | CRITICAL |
| com.google.android.ext.services | **Android Services Library** | Provides spell checking, autofill, notification management services. Core system component. **DO NOT REMOVE**. | CRITICAL |
| com.google.android.providers.media.module | **Media Provider** | Manages media files (photos, videos, music) on the device. Used by gallery, music apps, file managers. **DO NOT REMOVE** - breaks media access. | CRITICAL |
| com.google.android.tts | **Google Text-to-Speech** | Converts text to spoken audio. Used by accessibility features, navigation apps for voice directions, and many other apps. Removing may break voice features in apps. | MEDIUM |
| com.google.android.setupwizard | **Setup Wizard** | Initial device setup after factory reset. Only runs once during setup. Safe to disable after setup complete, but may cause issues if you factory reset. | LOW RISK |
| com.google.android.partnersetup | **Partner Setup** | Configures carrier and OEM customizations during setup. Only needed during initial setup. | LOW RISK |
| com.google.android.documentsui | **Files by Google** | Default file manager/document picker. When apps request you to pick a file, this handles it. Samsung My Files can replace this but some apps specifically call this. | LOW RISK |
| com.google.android.networkstack | **Network Stack** | Handles network connectivity, captive portal detection (WiFi login pages), network diagnostics. **DO NOT REMOVE** - may break WiFi and network features. | CRITICAL |
| com.google.android.networkstack.tethering | **Tethering** | Handles mobile hotspot and USB tethering functionality. If you use your phone as a hotspot, keep this. | MEDIUM |
| com.google.android.captiveportallogin | **Captive Portal Login** | Shows WiFi login pages (hotels, airports, cafes). Removing means you can't log into public WiFi networks with login portals. | MEDIUM |
| com.google.android.cellbroadcastreceiver | **Emergency Alerts** | Receives emergency broadcasts (AMBER alerts, severe weather, presidential alerts). **Keep for safety** - but can be disabled if alerts annoy you. | LOW RISK |
| com.google.android.cellbroadcastservice | **Cell Broadcast Service** | Backend service for emergency alerts. Keep if you want emergency alerts. | LOW RISK |
| com.google.android.feedback | **Feedback** | Sends feedback/bug reports to Google. Not needed for normal use. | SAFE |
| com.google.android.printservice.recommendation | **Print Service** | Recommends print services. If you don't print from phone, safe to remove. | SAFE |
| com.google.android.configupdater | **Config Updater** | Downloads carrier and system configuration updates. Helps keep carrier settings current. Generally safe to keep. | LOW RISK |
| com.google.android.apps.restore | **Device Restore** | Handles restoring apps and data from Google backup during setup. Only needed during device migration/setup. | LOW RISK |
| com.google.android.onetimeinitializer | **One Time Initializer** | Runs once after updates to configure new features. Low impact. | LOW RISK |
| com.google.android.as | **Android System Intelligence** | Provides smart features: auto-rotate face detection, live caption, now playing, smart text selection. Removing disables many "smart" features. | MEDIUM |
| com.google.android.as.oss | **Private Compute Services** | On-device ML processing for privacy. Handles features like Live Caption, Now Playing without sending data to Google. | MEDIUM |
| com.google.android.aicore | **AI Core** | On-device AI/ML runtime. Used by Gemini and other AI features. If you remove Gemini/Bard, you can likely remove this. | LOW RISK |
| com.google.android.adservices.api | **Ad Services** | Google's Privacy Sandbox ad framework. Tracks interests for ad targeting. **Can remove** - disabling improves privacy with no functional impact. | SAFE |
| com.google.mainline.adservices | **Ad Services (Mainline)** | Part of ad services framework. Same as above - removing improves privacy. | SAFE |
| com.google.mainline.telemetry | **Telemetry** | Sends usage data to Google. Removing improves privacy. | SAFE |
| com.google.android.federatedcompute | **Federated Compute** | On-device machine learning training for Google. Part of Google's ML data collection. Can be removed for privacy. | SAFE |
| com.google.android.ondevicepersonalization.services | **Personalization Services** | Personalizes content based on usage. Privacy-impacting, can be removed. | SAFE |
| com.google.android.gms.location.history | **Location History** | Stores your location history for Google Maps Timeline. Privacy-impacting, can be removed. | SAFE |
| com.google.android.photopicker | **Photo Picker** | New Android photo selection UI. Apps use this to let you pick photos. Newer, more private than full gallery access. Keep unless causing issues. | LOW RISK |
| com.google.android.apps.carrier.carrierwifi | **Carrier WiFi** | Auto-connects to carrier WiFi hotspots. If your carrier doesn't offer this or you don't use it, safe to remove. | SAFE |
| com.google.android.syncadapters.calendar | **Calendar Sync** | Syncs calendar with Google Calendar. If you use Google Calendar, keep this. Otherwise safe to remove. | SAFE |
| com.google.android.healthconnect.controller | **Health Connect** | Centralized health data platform. Apps can share health data through this. If you don't use fitness/health apps, safe to remove. | SAFE |
| com.google.android.health.connect.backuprestore | **Health Connect Backup** | Backs up Health Connect data. Same as above. | SAFE |

### Overlays and Configs (Generally keep - minimal impact)

These are configuration overlays that customize system behavior. They use virtually no resources and removing them may cause unpredictable issues:

| Package | Description |
|---------|-------------|
| com.google.android.overlay.gmsconfig.* | GMS configuration overlays |
| com.google.android.overlay.modules.* | System module overlays |
| com.google.android.modulemetadata | Module version info |
| com.google.android.connectivity.resources | Network config |
| com.google.android.safetycenter.resources | Safety settings config |
| com.google.android.server.deviceconfig.resources | Device config |
| com.google.android.rkpdapp | Remote key provisioning |
| com.google.android.sdksandbox | SDK sandbox for privacy |
| com.google.android.safetycore | Safety detection services |
| com.google.android.contactkeys | Contact key verification |
| com.google.android.appsearch.apk | App search indexing |
| com.google.android.ext.shared | Shared services library |

---

## SAMSUNG APPS (215 packages)

### Likely Safe to Remove (User-facing apps)

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.samsung.android.tvplus | **Samsung TV Plus** | Free streaming TV service with live channels. Displays ads, collects viewing data. No impact on phone functionality. | SAFE |
| com.samsung.android.app.watchmanager | **Galaxy Wearable** | Companion app for Samsung watches and earbuds. If you don't have Samsung wearables, safe to remove. | SAFE |
| com.samsung.android.app.watchmanagerstub | **Galaxy Wearable Stub** | Placeholder for Galaxy Wearable. Can be removed with above. | SAFE |
| com.samsung.android.game.gos | **Game Optimizing Service** | Manages game performance, can throttle games. Controversial for throttling. If you don't game heavily, safe to remove. | SAFE |
| com.samsung.android.themecenter | **Theme Center** | Downloads themes, icons, wallpapers, always-on-display designs. If you don't use Samsung themes, safe to remove. | SAFE |
| com.samsung.android.dynamiclock | **Dynamic Lock Screen** | Rotating lock screen wallpapers from partnerships. Collects data, shows ads. | SAFE |
| com.samsung.android.app.aodservice | **Always On Display Service** | Handles always-on display feature. If you don't use AOD, can be disabled (not fully removed - may cause errors). | LOW RISK |
| com.samsung.android.forest | **Digital Wellbeing (Samsung)** | Samsung's screen time and focus mode. Google has Digital Wellbeing too, so redundant. | SAFE |
| com.samsung.android.mobileservice | **Samsung Account** | Samsung account sign-in and sync. Needed for Samsung Cloud, Find My Mobile, Galaxy Store. If you don't use Samsung services, can try removing but may cause prompts. | LOW RISK |
| com.samsung.android.app.notes | **Samsung Notes** | Note-taking app with S-Pen support, handwriting, voice notes. If you prefer Google Keep or other notes app, can remove. | SAFE |
| com.samsung.android.app.reminder | **Reminder** | Task and reminder app from Samsung. Integrates with calendar. If you use another reminder app, safe to remove. | SAFE |
| com.samsung.android.video | **Samsung Video Player** | Default video player. If you use VLC or another video player, safe to remove. Gallery can also play videos. | SAFE |
| com.samsung.android.app.camera.sticker.facearavatar.preload | **AR Emoji Stickers** | Preloaded AR emoji sticker content. Cosmetic feature only. | SAFE |
| com.samsung.android.aremojieditor | **AR Emoji Editor** | Creates and edits AR emoji avatars. If you don't use AR emoji, safe to remove. | SAFE |
| com.sec.android.mimage.avatarstickers | **Avatar Stickers** | More AR emoji/avatar sticker content. | SAFE |
| com.samsung.android.livestickers | **Live Stickers** | Animated stickers for messaging. | SAFE |
| com.samsung.android.stickercenter | **Sticker Center** | Downloads sticker packs. If you don't use stickers in Samsung Keyboard, safe to remove. | SAFE |
| com.samsung.android.app.dofviewer | **3D Photo Viewer** | Views photos with depth effect (portrait mode depth data). If you don't use this feature, safe to remove. | SAFE |
| com.samsung.android.motionphoto.app | **Motion Photo Viewer** | Views motion photos (short videos attached to photos). If you don't use motion photos, safe. | SAFE |
| com.samsung.android.app.sketchbook | **Penup/Sketchbook** | Drawing app for S-Pen or finger. If you don't draw, safe to remove. | SAFE |
| com.samsung.android.app.interpreter | **Interpreter** | Real-time translation for conversations. If you don't need this, safe to remove. | SAFE |
| com.samsung.android.app.parentalcare | **Parental Controls** | Parental monitoring features. If you don't have kids using the phone, safe to remove. | SAFE |
| com.samsung.android.carkey | **Digital Key** | Use phone as car key for supported vehicles. If your car doesn't support this, safe to remove. | SAFE |
| com.samsung.android.coldwalletservice | **Samsung Blockchain Wallet** | Cryptocurrency wallet feature. If you don't use crypto, safe to remove. | SAFE |
| com.samsung.android.hdmapp | **HDMI Service** | Handles HDMI/DEX video output. If you never connect to external displays, can remove. But might want to keep for DEX. | LOW RISK |
| com.samsung.android.smartmirroring | **Smart View/Screen Mirroring** | Cast screen to TV. If you don't cast to TVs, can remove. | SAFE |
| com.samsung.knox.securefolder | **Secure Folder** | Encrypted space for private apps/files. Uses Knox security. If you don't use Secure Folder, can remove. | SAFE |
| com.samsung.android.app.smartcapture | **Smart Capture** | Screen capture with scroll capture, markup. Basic screenshot still works without it. | LOW RISK |
| com.samsung.android.inputshare | **Input Share** | Share keyboard/mouse with Samsung tablets. If you don't use multi-device, safe to remove. | SAFE |
| com.samsung.android.mdx | **Multi-Device Experience** | Samsung's cross-device features (copy/paste between devices, etc). If you only have this phone, safe to remove. | SAFE |
| com.samsung.android.mdx.kit | **MDX Kit** | Framework for multi-device features. Can remove with above. | SAFE |
| com.samsung.android.smartswitchassistant | **Smart Switch Assistant** | Helps transfer data from old phone. After setup, safe to remove. | SAFE |
| com.sec.android.easyMover.Agent | **Smart Switch Agent** | Backend for Smart Switch. Can remove after setup. | SAFE |
| com.samsung.android.bixby.ondevice.enus | **Bixby English Model** | Offline voice model for Bixby in English (US). If you don't use Bixby, safe to remove. | SAFE |
| com.samsung.android.bixby.ondevice.esus | **Bixby Spanish Model** | Offline voice model for Bixby in Spanish (US). If you don't use Bixby, safe to remove. | SAFE |
| com.samsung.android.offline.languagemodel | **Offline Language Model** | General offline language processing. Used by various Samsung AI features. | LOW RISK |
| com.samsung.android.nmt.apps.t2t.languagepack.enesus | **Translation Pack EN-ES** | English-Spanish translation pack. If you don't use Samsung translation, safe to remove. | SAFE |

### Cover Screen / Flip Features - BE CAREFUL

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.samsung.android.app.cocktailbarservice | **Edge/Cover Screen Service** | **CRITICAL for Flip phones** - manages the cover screen (external display), edge panels, and multi-window features. **DO NOT REMOVE** if you want cover screen functionality. | CRITICAL |
| com.samsung.android.app.taskedge | **Edge Panels/Tasks Edge** | Provides the slide-out edge panels with quick access to apps, contacts, clipboard. Part of edge screen functionality. Removing disables edge panels but cover screen should still work. | MEDIUM |
| com.samsung.android.app.clipboardedge | **Clipboard Edge** | Clipboard history in edge panel. If you don't use clipboard edge panel, can remove. | SAFE |
| com.samsung.android.ledcasesuit | **LED Cover/Case Support** | Supports LED notification cases. If you don't have LED case, safe to remove. | SAFE |
| com.samsung.android.wallpaper.live | **Live Wallpaper Service** | Handles animated/live wallpapers including cover screen. Keep if you want animated wallpapers. | LOW RISK |
| com.samsung.android.wallpaper.res | **Wallpaper Resources** | Default wallpaper images. Keep to have default options available. | LOW RISK |

### System Services - Evaluate Carefully

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.samsung.android.dialer | **Samsung Phone** | Main phone/dialer app. **DO NOT REMOVE** unless you have alternative dialer installed and set as default first. | CRITICAL |
| com.samsung.android.incallui | **In-Call UI** | The screen shown during calls. **DO NOT REMOVE** - breaks calling. | CRITICAL |
| com.sec.android.app.camera | **Camera** | Main camera app. **DO NOT REMOVE** unless you use alternative. | CRITICAL |
| com.sec.android.gallery3d | **Gallery** | Photo gallery app. **DO NOT REMOVE** - many apps depend on it for image selection. | CRITICAL |
| com.sec.android.app.myfiles | **My Files** | File manager. **DO NOT REMOVE** - system file picker depends on it. | CRITICAL |
| com.samsung.android.honeyboard | **Samsung Keyboard** | Default keyboard. **DO NOT REMOVE** unless you have another keyboard installed (Gboard, SwiftKey). | CRITICAL |
| com.sec.android.app.launcher | **One UI Home** | Home screen launcher. **DO NOT REMOVE** - you'll have no home screen. | CRITICAL |
| com.samsung.android.lool | **Device Care** | Battery optimization, storage cleanup, memory management, security scan. Core system management app. | MEDIUM |
| com.samsung.android.fmm | **Find My Mobile** | Locate, lock, wipe phone remotely via Samsung account. Good security feature to keep. | LOW RISK |
| com.samsung.android.app.find | **Find App** | Samsung's device finder (for Galaxy ecosystem). Can remove if you use Google Find My Device instead. | SAFE |
| com.samsung.android.providers.contacts | **Samsung Contacts Provider** | Stores contacts database. **DO NOT REMOVE** - breaks contacts. | CRITICAL |
| com.samsung.android.app.contacts | **Samsung Contacts** | Contacts app UI. Can remove if using Google Contacts, but verify contacts still work first. | MEDIUM |
| com.samsung.android.messaging | **Samsung Messages** | SMS/MMS messaging. If you prefer Google Messages, can remove but set up Google Messages first. | MEDIUM |
| com.sec.android.app.clockpackage | **Clock** | Alarm, timer, stopwatch, world clock. **Keep** unless you use another clock app. | LOW RISK |
| com.sec.android.app.popupcalculator | **Calculator** | Calculator app. Can remove if you use another calculator. | SAFE |
| com.samsung.android.calendar | **Samsung Calendar** | Calendar app. Can remove if you use Google Calendar exclusively. | SAFE |
| com.samsung.android.authfw | **Authentication Framework** | Handles biometric auth (fingerprint, face). **DO NOT REMOVE** - breaks biometric unlock. | CRITICAL |
| com.samsung.android.biometrics.app.setting | **Biometrics Settings** | Configure fingerprint/face. **DO NOT REMOVE**. | CRITICAL |
| com.samsung.faceservice | **Face Recognition Service** | Face unlock backend. **DO NOT REMOVE** if you use face unlock. | CRITICAL |
| com.samsung.android.smartface | **Smart Face/Attention** | Detects if you're looking at screen (keeps screen on while looking). Nice feature, but optional. | SAFE |
| com.samsung.android.smartface.overlay | **Smart Face Overlay** | Config for above. | SAFE |
| com.samsung.android.nfc | **NFC Service** | Near-field communication for payments, tags, sharing. **Keep** if you use NFC payments or tags. | MEDIUM |
| com.samsung.android.app.vex.scanner | **QR Scanner** | Built-in QR code scanner. Camera can also scan QR codes. | SAFE |
| com.samsung.android.emergency | **Emergency Features** | Emergency SOS, emergency contacts, medical info. **Keep for safety**. | LOW RISK |
| com.samsung.android.location | **Samsung Location SDK** | Enhanced location services. Removing may affect location accuracy. | MEDIUM |
| com.samsung.android.samsungpositioning | **Samsung Positioning** | Indoor positioning, location enhancement. | LOW RISK |

### Samsung Services & Background Processes

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.samsung.android.rubin.app | **Customization Service** | Learns usage patterns to customize experience. Privacy-impacting, can remove. | SAFE |
| com.samsung.android.mhs.ai | **AI Service** | Samsung AI features. Related to Galaxy AI. | LOW RISK |
| com.samsung.android.aicore | **Samsung AI Core** | Samsung's on-device AI runtime. Powers AI features. | LOW RISK |
| com.samsung.android.visual.cloudcore | **Visual Cloud Core** | Cloud AI processing for camera/visual features. | LOW RISK |
| com.samsung.android.photoremasterservice | **Photo Remaster** | AI photo enhancement (reduce blur, increase resolution). Galaxy AI feature. | SAFE |
| com.samsung.android.singletake.service | **Single Take** | Camera feature that captures multiple formats at once. | SAFE |
| com.samsung.android.camerasdkservice | **Camera SDK** | Allows third-party camera apps to access Samsung camera features. | LOW RISK |
| com.samsung.android.cameraxservice | **CameraX Service** | Modern camera API service. Keep for camera stability. | LOW RISK |
| com.samsung.android.aware.service | **Aware Service** | Context awareness (detects in pocket, on table, etc). Used by various features. | LOW RISK |
| com.samsung.android.svcagent | **Samsung Service Agent** | Background service management. Vague but likely needed. | MEDIUM |
| com.samsung.android.gru | **GRU** | Unknown purpose. Low profile, likely telemetry or service. | LOW RISK |
| com.samsung.android.da.daagent | **DA Agent** | Device analytics agent. Telemetry/data collection. Can remove for privacy. | SAFE |
| com.samsung.android.dqagent | **DQ Agent** | Quality/diagnostics agent. Telemetry. | SAFE |
| com.samsung.android.scs | **SCS** | Samsung connectivity service. | LOW RISK |
| com.samsung.android.sead | **SEAD** | Samsung enterprise/security service. | LOW RISK |
| com.samsung.android.dsms | **DSMS** | Samsung device security management. Part of Knox. | LOW RISK |
| com.samsung.android.scpm | **SCPM** | Security policy manager. Part of Knox. | LOW RISK |
| com.samsung.android.rampart | **Rampart** | Security service. Part of Knox protection. | LOW RISK |
| com.samsung.android.mcfserver | **MCF Server** | Multi-device communication framework. | LOW RISK |
| com.samsung.android.mcfds | **MCF Data Sync** | Data sync for multi-device. | LOW RISK |
| com.samsung.android.allshare.service.mediashare | **Media Share Service** | Share media to other devices. | SAFE |
| com.samsung.android.easysetup | **Easy Setup** | Initial device configuration helper. Safe to remove after setup. | SAFE |
| com.samsung.android.settingshelper | **Settings Helper** | Helps find settings. | SAFE |
| com.samsung.android.app.updatecenter | **Update Center** | App update management. Galaxy Store updates. Can remove if you don't use Galaxy Store. | SAFE |
| com.samsung.android.beaconmanager | **Beacon Manager** | Bluetooth beacon detection for location services. | SAFE |
| com.samsung.android.ipsgeofence | **Indoor Geofencing** | Indoor location features. | SAFE |
| com.samsung.android.brightnessbackupservice | **Brightness Backup** | Saves brightness settings. Minor utility. | SAFE |
| com.samsung.android.shortcutbackupservice | **Shortcut Backup** | Backs up home screen shortcuts. | SAFE |

### Knox & Enterprise (Can remove if not corporate-managed)

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.samsung.android.knox.app.networkfilter | **Knox Network Filter** | Enterprise network filtering. | SAFE* |
| com.samsung.android.knox.attestation | **Knox Attestation** | Enterprise security attestation. | SAFE* |
| com.samsung.android.knox.er | **Knox ER** | Enterprise enrollment. | SAFE* |
| com.samsung.android.knox.kfbp | **Knox KFBP** | Knox enterprise feature. | SAFE* |
| com.samsung.android.knox.knnr | **Knox KNNR** | Knox enterprise feature. | SAFE* |
| com.samsung.android.knox.kpecore | **Knox KPE Core** | Knox platform enterprise core. | SAFE* |
| com.samsung.android.knox.mpos | **Knox MPOS** | Mobile point-of-sale security. | SAFE* |
| com.samsung.android.knox.pushmanager | **Knox Push Manager** | Enterprise push notifications. | SAFE* |
| com.samsung.android.knox.sandbox | **Knox Sandbox** | Sandboxed enterprise apps. | SAFE* |
| com.samsung.android.mdm | **MDM Client** | Mobile device management. Used by IT departments. | SAFE* |
| com.samsung.klmsagent | **KLM Agent** | Knox license management. | SAFE* |
| com.sec.enterprise.knox.cloudmdm.smdms | **Cloud MDM** | Cloud device management. | SAFE* |

*SAFE if not using corporate/enterprise management. If your phone is work-managed, keep these.

### Carrier & Connectivity

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.samsung.android.networkstack | **Samsung Network Stack** | Samsung's network components. Works with Google's network stack. | MEDIUM |
| com.samsung.android.networkdiagnostic | **Network Diagnostic** | Network troubleshooting tools. | SAFE |
| com.samsung.android.net.wifi.wifiguider | **WiFi Guider** | WiFi setup assistance. | SAFE |
| com.samsung.android.wifi.* | **WiFi Resources** | WiFi configuration packages. Generally keep for WiFi stability. | LOW RISK |
| com.samsung.android.wcmurlsnetworkstack | **WCM Network Stack** | Wireless connectivity management. | LOW RISK |
| com.samsung.euicc | **eSIM Manager** | Manages eSIM. Keep if using eSIM. | MEDIUM |
| com.samsung.android.app.esimkeystring | **eSIM Key String** | eSIM configuration. | MEDIUM |
| com.samsung.android.app.telephonyui | **Telephony UI** | Phone settings UI. | MEDIUM |
| com.samsung.android.app.telephonyui.esimclient | **eSIM Client UI** | eSIM management UI. | MEDIUM |
| com.sec.epdg | **ePDG** | WiFi calling backend. Keep if you use WiFi calling. | MEDIUM |
| com.sec.unifiedwfc | **WiFi Calling** | WiFi calling feature. Keep if you use it. | MEDIUM |
| com.sec.imsservice | **IMS Service** | VoLTE and WiFi calling service. **Keep** for modern calling features. | CRITICAL |
| com.samsung.advp.imssettings | **IMS Settings** | VoLTE/WiFi calling settings. | MEDIUM |
| com.samsung.vvm | **Visual Voicemail** | Visual voicemail client. Can remove if carrier doesn't support or you don't use it. | SAFE |
| com.sec.spp.push | **Push Service** | Samsung push notification service. | LOW RISK |

### Audio & Media

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.samsung.android.app.soundpicker | **Sound Picker** | Ringtone and notification sound selector. | LOW RISK |
| com.samsung.android.secsoundpicker | **Sec Sound Picker** | Additional sound picker. | LOW RISK |
| com.sec.android.app.soundalive | **SoundAlive** | Samsung's audio equalizer and enhancement. Nice for audio but optional. | SAFE |
| com.samsung.android.setting.multisound | **Multi Sound** | Play different audio through different devices. | SAFE |
| com.samsung.android.audiomirroring | **Audio Mirroring** | Mirror audio to other devices. | SAFE |
| com.samsung.SMT | **Samsung TTS** | Samsung text-to-speech engine. Redundant with Google TTS. | SAFE |
| com.samsung.SMT.lang_* | **TTS Language Packs** | Voice packs for Samsung TTS. | SAFE |
| com.samsung.drm | **Samsung DRM** | Digital rights management for protected content. May break some paid content playback. | LOW RISK |
| com.samsung.drmboost | **DRM Boost** | Enhanced DRM. | LOW RISK |

### S-Pen & Input (Flip 7 has no S-Pen)

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.samsung.android.sdk.handwriting | **Handwriting SDK** | Handwriting recognition. Used by Notes even without S-Pen. | LOW RISK |
| com.samsung.android.sdk.ocr | **OCR SDK** | Text recognition from images. Used by various features. | LOW RISK |
| com.samsung.android.aircommandmanager | **Air Command** | S-Pen popup menu. No S-Pen on Flip 7, safe to remove. | SAFE |

### Call & Messaging Features

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.samsung.android.callassistant | **Call Assistant** | AI call features. | SAFE |
| com.samsung.android.callbgprovider | **Call Background** | Video call backgrounds/effects. | SAFE |
| com.samsung.android.smartcallprovider | **Smart Call** | Caller ID and spam protection from Samsung. Can use Google's instead. | SAFE |
| com.samsung.android.service.peoplestripe | **People Stripe** | Edge contacts feature. Related to edge panels. | SAFE |
| com.sec.android.app.RilPhoneNumberService | **Phone Number Service** | Phone number management. Keep for calling stability. | MEDIUM |

---

## THIRD-PARTY APPS (67 packages)

### Apps You Installed (User choice - all safe to remove)

| Package | Name | Description |
|---------|------|-------------|
| another.music.player | Another Music Player | Third-party music player |
| app.alextran.immich | Immich | Self-hosted photo backup |
| cn.com.adsmart.thermbbq | ThermBBQ | BBQ thermometer app |
| com.anthropic.claude | Claude | Anthropic's AI assistant |
| com.bose.bosemusic | Bose Music | Bose headphones app |
| com.bose.monet | Bose Monet | Bose device app |
| com.spotify.music | Spotify | Music streaming |
| org.mozilla.firefox | Firefox | Web browser |
| org.telegram.messenger | Telegram | Messaging app |
| org.thoughtcrime.securesms | Signal | Encrypted messaging |
| org.videolan.vlc | VLC | Media player |
| com.whatsapp | WhatsApp | Messaging app |
| com.squareup.cash | Cash App | Payment app |
| com.venmo | Venmo | Payment app |
| com.paypal.android.p2pmobile | PayPal | Payment app |
| com.instagram.android | Instagram | Social media |
| com.ubercab | Uber | Ride sharing |
| com.ubercab.eats | Uber Eats | Food delivery |
| me.lyft.android | Lyft | Ride sharing |
| com.dd.doordash | DoorDash | Food delivery |
| com.grubhub.android | Grubhub | Food delivery |
| com.walmart.android | Walmart | Shopping |
| com.amazon.mShop.android.shopping | Amazon | Shopping |
| com.ebay.mobile | eBay | Shopping |
| com.thehomedepot | Home Depot | Shopping |
| com.karmic.lowes | Lowe's | Shopping |
| com.mcdonalds.app | McDonald's | Fast food |
| com.dominospizza | Domino's | Pizza delivery |
| com.emn8.mobilem8.nativeapp.bk | Burger King | Fast food |
| com.chase.sig.android | Chase | Banking |
| com.wf.wellsfargomobile | Wells Fargo | Banking |
| com.ifs.banking.fiid3658 | Banking App | Banking |
| com.aa.android | American Airlines | Airline |
| com.delta.mobile.android | Delta | Airline |
| com.united.mobile.android | United | Airline |
| com.alaskaairlines.android | Alaska Airlines | Airline |
| com.gametime.gametime | Gametime | Event tickets |
| com.alltrails.alltrails | AllTrails | Hiking trails |
| com.anovaculinary.android | Anova | Sous vide cooker |
| com.ehi.national.mobile | National Car Rental | Car rental |
| com.fedex.ida.android | FedEx | Shipping |
| com.nytimes.crossword | NYT Crossword | Puzzles |
| com.paybyphone | PayByPhone | Parking payments |
| net.sharewire.parkmobilev2 | ParkMobile | Parking payments |
| com.prioritypass3 | Priority Pass | Airport lounges |
| com.shazam.android | Shazam | Music recognition |
| com.squarevalley.i8birdies | Golf app | Golf GPS |
| com.touchtunes.android | TouchTunes | Jukebox app |
| com.amientertainment.AMISmartBar | AMI SmartBar | Bar jukebox |
| com.walottery.mobileapp | WA Lottery | Lottery |
| com.xfinity.digitalhome | Xfinity | ISP/cable app |
| com.yelp.android | Yelp | Reviews |
| vivino.web.app | Vivino | Wine app |

### Pre-installed Bloatware (Likely safe to remove)

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.hiya.star | Hiya | Caller ID/spam (carrier installed). Can use Google's. | SAFE |
| com.microsoft.appmanager | Microsoft App Manager | Microsoft apps manager | SAFE |
| com.osp.app.signin | Samsung/Partner Sign-in | Partnership sign-in | SAFE |
| com.wssyncmldm | WSS Sync DM | Carrier device management sync | LOW RISK |
| com.skms.android.agent | SKM Agent | Security key management | LOW RISK |

### Fonts (Generally keep)

| Package | Description |
|---------|-------------|
| com.monotype.android.font.foundation | Base font package |
| com.monotype.android.font.roboto | Roboto font |
| com.monotype.android.font.samsungone | Samsung One font |

### System/Test Packages (Don't remove)

| Package | Description | Risk |
|---------|-------------|------|
| com.sem.factoryapp | Factory test app | KEEP |
| com.test.LTEfunctionality | LTE testing | KEEP |

---

## ANDROID SYSTEM PACKAGES (88 packages)

**Generally DO NOT REMOVE any com.android.* packages** - these are core system components.

### Critical System (Never remove)

- com.android.systemui - System UI (status bar, navigation, notifications)
- com.android.settings - Settings app
- com.android.phone - Phone/telephony service
- com.android.bluetooth - Bluetooth service
- com.android.nfc - NFC service
- com.android.providers.* - System data providers
- com.android.shell - Command shell
- com.android.vending - Play Store
- com.android.keychain - Security certificates

### Safe to Evaluate

| Package | Name | Description | Risk |
|---------|------|-------------|------|
| com.android.egg | **Easter Egg** | Hidden Android easter egg game. Fun but useless. | SAFE |
| com.android.dreams.basic | **Basic Dreams** | Basic screensaver/daydream. | SAFE |
| com.android.dreams.phototable | **Photo Table** | Photo screensaver. | SAFE |
| com.android.bookmarkprovider | **Bookmark Provider** | Browser bookmarks storage. | SAFE |
| com.android.htmlviewer | **HTML Viewer** | Views HTML files. May be needed by some apps. | LOW RISK |
| com.android.traceur | **System Tracing** | Developer tool for performance tracing. | SAFE |
| com.android.bips | **Print Service** | Default printing. If you don't print, can remove. | SAFE |
| com.android.printspooler | **Print Spooler** | Manages print jobs. Remove with above. | SAFE |

---

## SUMMARY - QUICK REMOVAL LIST

### Definitely Safe to Remove (No system impact)

**Google:**
- com.google.android.apps.bard (Gemini AI)
- com.google.android.apps.aiwallpapers (AI Wallpapers)
- com.google.android.adservices.api (Ad tracking)
- com.google.mainline.adservices (Ad tracking)
- com.google.mainline.telemetry (Telemetry)
- com.google.android.federatedcompute (ML data collection)
- com.google.android.ondevicepersonalization.services (Personalization)
- com.google.android.gms.location.history (Location history)
- com.google.android.feedback (Feedback)
- com.google.android.printservice.recommendation (Print recommendations)

**Samsung:**
- com.samsung.android.tvplus (TV Plus)
- com.samsung.android.forest (Digital Wellbeing duplicate)
- com.samsung.android.dynamiclock (Dynamic lock screen ads)
- com.samsung.android.rubin.app (Usage tracking)
- com.samsung.android.da.daagent (Analytics)
- com.samsung.android.dqagent (Diagnostics telemetry)
- All Knox enterprise packages (if not work-managed)
- All AR Emoji/Sticker packages
- com.samsung.android.aircommandmanager (S-Pen - no S-Pen on Flip)

### Needs Your Decision (Depends on usage)

- Google apps (Maps, Gmail, Calendar, Keep, etc.) - based on what you actually use
- Samsung apps (Notes, Calendar, etc.) - based on what you actually use
- Wearable apps - only if you have Samsung watch/buds
- Game optimization - only if you game
- Multi-device features - only if you have multiple Samsung devices

### DO NOT REMOVE

- Google Play Services (com.google.android.gms)
- Google Services Framework (com.google.android.gsf)
- Play Store (com.android.vending)
- WebView (com.google.android.webview)
- Samsung core apps (dialer, contacts provider, launcher, camera, gallery, keyboard)
- Cover screen service (com.samsung.android.app.cocktailbarservice) **CRITICAL FOR FLIP**
- Authentication/biometrics packages
- IMS service (for calling)
