import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_fr.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_ko.dart';
import 'app_localizations_pt.dart';
import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('fr'),
    Locale('hi'),
    Locale('ko'),
    Locale('pt'),
    Locale('ru')
  ];

  /// No description provided for @tab1.
  ///
  /// In en, this message translates to:
  /// **'Sounds'**
  String get tab1;

  /// No description provided for @tab2.
  ///
  /// In en, this message translates to:
  /// **'Translate'**
  String get tab2;

  /// No description provided for @tab3.
  ///
  /// In en, this message translates to:
  /// **'Training'**
  String get tab3;

  /// No description provided for @tab4.
  ///
  /// In en, this message translates to:
  /// **'Fake Call'**
  String get tab4;

  /// No description provided for @tab5.
  ///
  /// In en, this message translates to:
  /// **'Whistle'**
  String get tab5;

  /// No description provided for @dog_husky.
  ///
  /// In en, this message translates to:
  /// **'Husky'**
  String get dog_husky;

  /// No description provided for @dog_chihuahua.
  ///
  /// In en, this message translates to:
  /// **'Chihuahua'**
  String get dog_chihuahua;

  /// No description provided for @dog_labrodor.
  ///
  /// In en, this message translates to:
  /// **'Labrodor'**
  String get dog_labrodor;

  /// No description provided for @dog_golden.
  ///
  /// In en, this message translates to:
  /// **'Golden'**
  String get dog_golden;

  /// No description provided for @dog_shitzu.
  ///
  /// In en, this message translates to:
  /// **'Shi Tzu'**
  String get dog_shitzu;

  /// No description provided for @title_1.
  ///
  /// In en, this message translates to:
  /// **'Praise'**
  String get title_1;

  /// No description provided for @title_2.
  ///
  /// In en, this message translates to:
  /// **'Dog Food'**
  String get title_2;

  /// No description provided for @title_3.
  ///
  /// In en, this message translates to:
  /// **'Sit'**
  String get title_3;

  /// No description provided for @title_4.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get title_4;

  /// No description provided for @title_5.
  ///
  /// In en, this message translates to:
  /// **'Come '**
  String get title_5;

  /// No description provided for @title_6.
  ///
  /// In en, this message translates to:
  /// **'Down '**
  String get title_6;

  /// No description provided for @title_7.
  ///
  /// In en, this message translates to:
  /// **'Heel'**
  String get title_7;

  /// No description provided for @title_9.
  ///
  /// In en, this message translates to:
  /// **'Leave it'**
  String get title_9;

  /// No description provided for @title_10.
  ///
  /// In en, this message translates to:
  /// **'Watch Me'**
  String get title_10;

  /// No description provided for @title_11.
  ///
  /// In en, this message translates to:
  /// **'Out'**
  String get title_11;

  /// No description provided for @title_12.
  ///
  /// In en, this message translates to:
  /// **'Bark'**
  String get title_12;

  /// No description provided for @title_13.
  ///
  /// In en, this message translates to:
  /// **'Guard'**
  String get title_13;

  /// No description provided for @title_14.
  ///
  /// In en, this message translates to:
  /// **'Attack'**
  String get title_14;

  /// No description provided for @title_15.
  ///
  /// In en, this message translates to:
  /// **'Greet'**
  String get title_15;

  /// No description provided for @title_16.
  ///
  /// In en, this message translates to:
  /// **'Find'**
  String get title_16;

  /// No description provided for @title_17.
  ///
  /// In en, this message translates to:
  /// **'Jump'**
  String get title_17;

  /// No description provided for @title_18.
  ///
  /// In en, this message translates to:
  /// **'Play Dead'**
  String get title_18;

  /// No description provided for @title_20.
  ///
  /// In en, this message translates to:
  /// **'Roll Over'**
  String get title_20;

  /// No description provided for @title_21.
  ///
  /// In en, this message translates to:
  /// **'Open/Close'**
  String get title_21;

  /// No description provided for @title_22.
  ///
  /// In en, this message translates to:
  /// **'Fetch'**
  String get title_22;

  /// No description provided for @description_1.
  ///
  /// In en, this message translates to:
  /// **'The K9 Service Dog Training — 100% Basic Obedience Training, Potty Training, Leash Walking and more. Book a Session Now! Get Free Pet Consultation on Every Booking. Transform Your Dog\'s Behavior with Us.'**
  String get description_1;

  /// No description provided for @description_2.
  ///
  /// In en, this message translates to:
  /// **'Dog food is food specifically formulated and intended for consumption by dogs and other related canines. Dogs are omnivores with a carnivorous bias, equipped with sharp teeth and short digestive tracts better suited for meat, yet also capable of digesting starches using amylase enzymes.'**
  String get description_2;

  /// No description provided for @description_3.
  ///
  /// In en, this message translates to:
  /// **'\"Sit\" is one of the most basic and essential obedience commands in dog training. It teaches a dog to lower its rear end to the ground and remain in that position until released or given another cue.'**
  String get description_3;

  /// No description provided for @description_4.
  ///
  /// In en, this message translates to:
  /// **'“Stay” means your dog should remain in the position they’re in (sitting, lying down, or standing) until you give them a release cue (like “OK” or “Free”). It’s all about impulse control and patience.'**
  String get description_4;

  /// No description provided for @description_5.
  ///
  /// In en, this message translates to:
  /// **'“Come” is a recall command — it tells your dog to stop what they\'re doing and immediately return to you. Whether they’re off-leash at the park or just across the living room, “come” brings them back to your side.'**
  String get description_5;

  /// No description provided for @description_6.
  ///
  /// In en, this message translates to:
  /// **'The “Down” command teaches your dog to lie down on their belly with their elbows and hips touching the ground and to stay in that position until released. It’s a calm, submissive position that helps dogs relax and focus.'**
  String get description_6;

  /// No description provided for @description_7.
  ///
  /// In en, this message translates to:
  /// **'The “Heel” command tells your dog to walk calmly beside you, usually on your left side, with their shoulder or head aligned with your leg, and without pulling, lunging, or lagging. This position promotes focus, teamwork, and leash manners — it\'s a must for polite walking.'**
  String get description_7;

  /// No description provided for @description_9.
  ///
  /// In en, this message translates to:
  /// **'“Leave it” tells your dog to immediately stop focusing on or interacting with something, whether it’s food, trash, another animal, or even a toy — and to ignore it completely. This is not the same as “drop it” (which is used when the dog already has something in their mouth). “Leave it” is a prevention command — before they grab it.'**
  String get description_9;

  /// No description provided for @description_10.
  ///
  /// In en, this message translates to:
  /// **'“Watch Me” tells your dog to make eye contact with you and give you their full attention, even if there are distractions around. It’s the foundation of focus, engagement, and obedience — especially useful before giving other commands like “sit,” “heel,” or “leave it.”'**
  String get description_10;

  /// No description provided for @description_11.
  ///
  /// In en, this message translates to:
  /// **'“Out” can have a few meanings depending on how you train it: Leave the Room/Area — “Get out” of a specific space (kitchen, bedroom, crate, etc.); Drop the Toy or Object — Similar to “Drop it,” tells your dog to let go of something in their mouth.'**
  String get description_11;

  /// No description provided for @description_12.
  ///
  /// In en, this message translates to:
  /// **'“Bark” (or “Speak”) teaches your dog to bark on cue. It gives your dog permission to vocalize, helping channel barking into something controlled and predictable — which can reduce unwanted barking too.'**
  String get description_12;

  /// No description provided for @description_13.
  ///
  /// In en, this message translates to:
  /// **'The “Guard” command typically teaches your dog to: Stay focused on an area, object, or person; Remain alert, watchful, and in position; Bark or posture to warn if needed.'**
  String get description_13;

  /// No description provided for @description_14.
  ///
  /// In en, this message translates to:
  /// **'Teaching a dog to “attack” is a very serious and specialized command that should only be pursued under professional supervision, and typically for specific roles like police or military K9s, personal protection dogs, or security-trained animals. For pet dogs or family companions, teaching to attack is not recommended or safe.'**
  String get description_14;

  /// No description provided for @description_15.
  ///
  /// In en, this message translates to:
  /// **'“Greet” is a cue that gives your dog permission to approach and interact with someone — only when calm and invited. It teaches your dog to wait for permission before approaching strangers and greet people politely (no jumping, barking, pulling, etc.).'**
  String get description_15;

  /// No description provided for @description_16.
  ///
  /// In en, this message translates to:
  /// **'The \"find\" command is used to direct your dog to locate something specific. For example, you could say \"find your toy\" or \"find the remote control.\" Start by placing treats at different parts of your house and asking your dog to find it. Once they do, reward them with praise or more treats.'**
  String get description_16;

  /// No description provided for @description_17.
  ///
  /// In en, this message translates to:
  /// **'Get your dog to jump up on their hind legs. This is a good way to get their energy out and have some fun. Hold a treat up high and try to get them to reach for it, starting from a low point and working your way up.'**
  String get description_17;

  /// No description provided for @description_18.
  ///
  /// In en, this message translates to:
  /// **'The \"play dead\" command is a great way to get your dog to lie down and stay in one spot. To teach this, start by having them lie down. Say the command \"play dead\" and gesture for your dog to roll onto their back. When they do, give them a treat. Repeat until consistent.'**
  String get description_18;

  /// No description provided for @description_20.
  ///
  /// In en, this message translates to:
  /// **'This command is used to get your dog to roll over onto their back. Start by having them lie down, hold a treat near their head and say \"roll over.\" Move the treat toward their shoulder so they follow it, then reward when they complete the roll.'**
  String get description_20;

  /// No description provided for @description_21.
  ///
  /// In en, this message translates to:
  /// **'The \"open\" command can teach your dog to open doors, drawers, or gates. With proper setup (like a towel loop), they can pull or push to open or close objects. It\'s a useful task for service dogs or trained home helpers.'**
  String get description_21;

  /// No description provided for @description_22.
  ///
  /// In en, this message translates to:
  /// **'Fetch is a great game to play with your dog because it helps to tire them out both mentally and physically. It also helps to build up their muscles and keep them healthy. Use a ball or toy, throw it, and teach them to return it to you for reward.'**
  String get description_22;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['en', 'es', 'fr', 'hi', 'ko', 'pt', 'ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en': return AppLocalizationsEn();
    case 'es': return AppLocalizationsEs();
    case 'fr': return AppLocalizationsFr();
    case 'hi': return AppLocalizationsHi();
    case 'ko': return AppLocalizationsKo();
    case 'pt': return AppLocalizationsPt();
    case 'ru': return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
