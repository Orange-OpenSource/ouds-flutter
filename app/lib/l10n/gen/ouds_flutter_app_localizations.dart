/// @nodoc
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'ouds_flutter_app_localizations_ar.dart';
import 'ouds_flutter_app_localizations_en.dart';
import 'ouds_flutter_app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'gen/ouds_flutter_app_localizations.dart';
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
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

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
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr'),
  ];

  /// No description provided for @app_name.
  ///
  /// In en, this message translates to:
  /// **'DesignToolbox'**
  String get app_name;

  /// No description provided for @app_common_back_a11y.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get app_common_back_a11y;

  /// No description provided for @app_common_copyCode_a11y.
  ///
  /// In en, this message translates to:
  /// **'Copy code'**
  String get app_common_copyCode_a11y;

  /// No description provided for @app_common_selected_a11y.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get app_common_selected_a11y;

  /// No description provided for @app_common_unselected_a11y.
  ///
  /// In en, this message translates to:
  /// **'Unselected'**
  String get app_common_unselected_a11y;

  /// No description provided for @app_common_codeCopied_text.
  ///
  /// In en, this message translates to:
  /// **'Code copied to the clipboard'**
  String get app_common_codeCopied_text;

  /// No description provided for @app_common_collapsed_a11y.
  ///
  /// In en, this message translates to:
  /// **'Collapsed'**
  String get app_common_collapsed_a11y;

  /// No description provided for @app_common_expanded_a11y.
  ///
  /// In en, this message translates to:
  /// **'Expanded'**
  String get app_common_expanded_a11y;

  /// No description provided for @app_common_customize_label.
  ///
  /// In en, this message translates to:
  /// **'Customize'**
  String get app_common_customize_label;

  /// No description provided for @app_common_enabled_label.
  ///
  /// In en, this message translates to:
  /// **'Enabled'**
  String get app_common_enabled_label;

  /// No description provided for @app_common_customizeChipList_a11y.
  ///
  /// In en, this message translates to:
  /// **'Chip list'**
  String get app_common_customizeChipList_a11y;

  /// No description provided for @app_common_customizeChipsHint_a11y.
  ///
  /// In en, this message translates to:
  /// **'Please select a chip by navigating through the options'**
  String get app_common_customizeChipsHint_a11y;

  /// No description provided for @app_common_selected_tech.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get app_common_selected_tech;

  /// No description provided for @app_topBar_theme_button_a11y.
  ///
  /// In en, this message translates to:
  /// **'Change theme'**
  String get app_topBar_theme_button_a11y;

  /// No description provided for @app_topBar_themeSettings_button_a11y.
  ///
  /// In en, this message translates to:
  /// **'Change theme settings'**
  String get app_topBar_themeSettings_button_a11y;

  /// No description provided for @app_topBar_darkMode_button_a11y.
  ///
  /// In en, this message translates to:
  /// **'Apply dark mode'**
  String get app_topBar_darkMode_button_a11y;

  /// No description provided for @app_topBar_lightMode_button_a11y.
  ///
  /// In en, this message translates to:
  /// **'Apply light mode'**
  String get app_topBar_lightMode_button_a11y;

  /// No description provided for @app_topBar_systemMode_button_a11y.
  ///
  /// In en, this message translates to:
  /// **'Apply system mode'**
  String get app_topBar_systemMode_button_a11y;

  /// No description provided for @app_bottomBar_tokens_label.
  ///
  /// In en, this message translates to:
  /// **'Tokens'**
  String get app_bottomBar_tokens_label;

  /// No description provided for @app_bottomBar_components_label.
  ///
  /// In en, this message translates to:
  /// **'Components'**
  String get app_bottomBar_components_label;

  /// No description provided for @app_bottomBar_about_label.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get app_bottomBar_about_label;

  /// No description provided for @app_themeDialog_label.
  ///
  /// In en, this message translates to:
  /// **'Change theme'**
  String get app_themeDialog_label;

  /// No description provided for @app_themeSettingsDialog_apply_label.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get app_themeSettingsDialog_apply_label;

  /// No description provided for @app_themeSettingsDialog_cancel_label.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get app_themeSettingsDialog_cancel_label;

  /// No description provided for @app_themeSettingsDialog_label.
  ///
  /// In en, this message translates to:
  /// **'Change theme settings'**
  String get app_themeSettingsDialog_label;

  /// No description provided for @app_themeSettingsDialog_roundedCornerButtons_label.
  ///
  /// In en, this message translates to:
  /// **'Rounded corner button'**
  String get app_themeSettingsDialog_roundedCornerButtons_label;

  /// No description provided for @app_themeSettingsDialog_roundedCornerTextInputs_label.
  ///
  /// In en, this message translates to:
  /// **'Rounded corner text inputs'**
  String get app_themeSettingsDialog_roundedCornerTextInputs_label;

  /// No description provided for @app_themeSettingsDialog_roundedCornerAlertMessage_label.
  ///
  /// In en, this message translates to:
  /// **'Rounded corner alert message'**
  String get app_themeSettingsDialog_roundedCornerAlertMessage_label;

  /// No description provided for @app_themeSettingsDialog_roundedCornerCardItems_label.
  ///
  /// In en, this message translates to:
  /// **'Rounded corner card items'**
  String get app_themeSettingsDialog_roundedCornerCardItems_label;

  /// No description provided for @app_themeSettingsDialog_roundedCornerCards_label.
  ///
  /// In en, this message translates to:
  /// **'Rounded corner cards'**
  String get app_themeSettingsDialog_roundedCornerCards_label;

  /// No description provided for @app_themeSettingsDialog_roundedCornerProgressIndicators_label.
  ///
  /// In en, this message translates to:
  /// **'Rounded corner progress indicators'**
  String get app_themeSettingsDialog_roundedCornerProgressIndicators_label;

  /// No description provided for @app_tokens_viewCodeExample_label.
  ///
  /// In en, this message translates to:
  /// **'View token code example'**
  String get app_tokens_viewCodeExample_label;

  /// No description provided for @app_tokens_color_label.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get app_tokens_color_label;

  /// No description provided for @app_tokens_color_description_text.
  ///
  /// In en, this message translates to:
  /// **'Colour reinforces our brand identity and ensures consistency across all product experiences. The semantic tokens described are the onse you should use when building a mobile app.'**
  String get app_tokens_color_description_text;

  /// Do not translate this string
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get app_tokens_color_action_label;

  /// Do not translate this string
  ///
  /// In en, this message translates to:
  /// **'Always'**
  String get app_tokens_color_always_label;

  /// Do not translate this string
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get app_tokens_color_background_label;

  /// Do not translate this string
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get app_tokens_color_border_label;

  /// Do not translate this string
  ///
  /// In en, this message translates to:
  /// **'Brand'**
  String get app_tokens_color_brand_label;

  /// Do not translate this string
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get app_tokens_color_content_label;

  /// Do not translate this string
  ///
  /// In en, this message translates to:
  /// **'Overlay'**
  String get app_tokens_color_overlay_label;

  /// Do not translate this string
  ///
  /// In en, this message translates to:
  /// **'Repository'**
  String get app_tokens_color_repository_label;

  /// Do not translate this string
  ///
  /// In en, this message translates to:
  /// **'Surface'**
  String get app_tokens_color_surface_label;

  /// No description provided for @app_tokens_elevation_label.
  ///
  /// In en, this message translates to:
  /// **'Elevation'**
  String get app_tokens_elevation_label;

  /// No description provided for @app_tokens_elevation_description_text.
  ///
  /// In en, this message translates to:
  /// **'Shadows are used to give the impression of distance or elevation between surfaces, which adds depth to our designs.'**
  String get app_tokens_elevation_description_text;

  /// No description provided for @app_tokens_opacity_label.
  ///
  /// In en, this message translates to:
  /// **'Opacity'**
  String get app_tokens_opacity_label;

  /// No description provided for @app_tokens_opacity_description_text.
  ///
  /// In en, this message translates to:
  /// **'Opacity can help distinguish foreground elements from background elements, making content easier to read and important actions more noticeable.'**
  String get app_tokens_opacity_description_text;

  /// No description provided for @app_tokens_typography_label.
  ///
  /// In en, this message translates to:
  /// **'Typography'**
  String get app_tokens_typography_label;

  /// No description provided for @app_tokens_typography_description_text.
  ///
  /// In en, this message translates to:
  /// **'Typography is our system of fonts and text styles. They enhance communication and reinforce the brand style.'**
  String get app_tokens_typography_description_text;

  /// No description provided for @app_tokens_typography_family_tech.
  ///
  /// In en, this message translates to:
  /// **'Family: ({family})'**
  String app_tokens_typography_family_tech(String family);

  /// No description provided for @app_tokens_typography_size_tech.
  ///
  /// In en, this message translates to:
  /// **'Size: ({size})'**
  String app_tokens_typography_size_tech(String size);

  /// No description provided for @app_tokens_typography_weight_tech.
  ///
  /// In en, this message translates to:
  /// **'Weight: ({weight})'**
  String app_tokens_typography_weight_tech(String weight);

  /// No description provided for @app_tokens_typography_letterSpacing_tech.
  ///
  /// In en, this message translates to:
  /// **'Letter spacing: ({letterSpacing})'**
  String app_tokens_typography_letterSpacing_tech(String letterSpacing);

  /// No description provided for @app_tokens_typography_lineHeight_tech.
  ///
  /// In en, this message translates to:
  /// **'Line height: ({lineHeight})'**
  String app_tokens_typography_lineHeight_tech(String lineHeight);

  /// No description provided for @app_tokens_border_label.
  ///
  /// In en, this message translates to:
  /// **'Border'**
  String get app_tokens_border_label;

  /// No description provided for @app_tokens_border_description_text.
  ///
  /// In en, this message translates to:
  /// **'Borders are used for the stroke colours on components and also for the colours of divider lines for components like tables.'**
  String get app_tokens_border_description_text;

  /// No description provided for @app_tokens_border_width_label.
  ///
  /// In en, this message translates to:
  /// **'Width'**
  String get app_tokens_border_width_label;

  /// No description provided for @app_tokens_border_radius_label.
  ///
  /// In en, this message translates to:
  /// **'Radius'**
  String get app_tokens_border_radius_label;

  /// No description provided for @app_tokens_border_style_label.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get app_tokens_border_style_label;

  /// No description provided for @app_components_maturity_draft_label.
  ///
  /// In en, this message translates to:
  /// **'Draft'**
  String get app_components_maturity_draft_label;

  /// No description provided for @app_components_maturity_wip_label.
  ///
  /// In en, this message translates to:
  /// **'WIP'**
  String get app_components_maturity_wip_label;

  /// No description provided for @app_components_maturity_draft_description.
  ///
  /// In en, this message translates to:
  /// **'This component is available for use, but its design is not yet finalized.'**
  String get app_components_maturity_draft_description;

  /// No description provided for @app_components_maturity_wip_description.
  ///
  /// In en, this message translates to:
  /// **'This component can be used with limited functionality and no breaking change, as its development is not yet complete.'**
  String get app_components_maturity_wip_description;

  /// No description provided for @app_components_common_color_label.
  ///
  /// In en, this message translates to:
  /// **'Color'**
  String get app_components_common_color_label;

  /// No description provided for @app_components_common_error_label.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get app_components_common_error_label;

  /// No description provided for @app_components_common_error_message.
  ///
  /// In en, this message translates to:
  /// **'Error message'**
  String get app_components_common_error_message;

  /// No description provided for @app_components_common_layout_label.
  ///
  /// In en, this message translates to:
  /// **'Layout'**
  String get app_components_common_layout_label;

  /// No description provided for @app_components_common_textOnlyLayout_label.
  ///
  /// In en, this message translates to:
  /// **'Text only'**
  String get app_components_common_textOnlyLayout_label;

  /// No description provided for @app_components_common_iconAndTextLayout_label.
  ///
  /// In en, this message translates to:
  /// **'Text + Icon'**
  String get app_components_common_iconAndTextLayout_label;

  /// No description provided for @app_components_common_label_label.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get app_components_common_label_label;

  /// No description provided for @app_components_common_onColoredBackground_label.
  ///
  /// In en, this message translates to:
  /// **'On colored background'**
  String get app_components_common_onColoredBackground_label;

  /// No description provided for @app_components_common_status_label.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get app_components_common_status_label;

  /// No description provided for @app_components_common_size_label.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get app_components_common_size_label;

  /// No description provided for @app_components_common_density_label.
  ///
  /// In en, this message translates to:
  /// **'Density'**
  String get app_components_common_density_label;

  /// No description provided for @app_components_common_textAndLoaderLayout_label.
  ///
  /// In en, this message translates to:
  /// **'Text + Loader'**
  String get app_components_common_textAndLoaderLayout_label;

  /// No description provided for @app_components_common_roundedCorner_label.
  ///
  /// In en, this message translates to:
  /// **'Rounded Corner'**
  String get app_components_common_roundedCorner_label;

  /// No description provided for @app_components_common_loader_label.
  ///
  /// In en, this message translates to:
  /// **'Loader'**
  String get app_components_common_loader_label;

  /// No description provided for @app_components_common_iconOnlyLayout_label.
  ///
  /// In en, this message translates to:
  /// **'Icon only'**
  String get app_components_common_iconOnlyLayout_label;

  /// No description provided for @app_components_common_icon_a11y.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get app_components_common_icon_a11y;

  /// No description provided for @app_components_common_readOnly_label.
  ///
  /// In en, this message translates to:
  /// **'Read only'**
  String get app_components_common_readOnly_label;

  /// No description provided for @app_components_common_outlined_label.
  ///
  /// In en, this message translates to:
  /// **'Outlined'**
  String get app_components_common_outlined_label;

  /// No description provided for @app_components_common_placeholder_label.
  ///
  /// In en, this message translates to:
  /// **'Placeholder'**
  String get app_components_common_placeholder_label;

  /// No description provided for @app_components_common_helperText_label.
  ///
  /// In en, this message translates to:
  /// **'Helper text'**
  String get app_components_common_helperText_label;

  /// No description provided for @app_components_common_annotatedText_tech.
  ///
  /// In en, this message translates to:
  /// **'Annotated example text'**
  String get app_components_common_annotatedText_tech;

  /// No description provided for @app_components_common_appearance_label.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get app_components_common_appearance_label;

  /// No description provided for @app_components_common_version_label.
  ///
  /// In en, this message translates to:
  /// **'Component design version:'**
  String get app_components_common_version_label;

  /// No description provided for @app_components_common_textInputClearIcon_a11y.
  ///
  /// In en, this message translates to:
  /// **'Clear value'**
  String get app_components_common_textInputClearIcon_a11y;

  /// No description provided for @app_components_common_constrainedMaxWidth_label.
  ///
  /// In en, this message translates to:
  /// **'Constrained max width'**
  String get app_components_common_constrainedMaxWidth_label;

  /// No description provided for @app_components_common_none_label.
  ///
  /// In en, this message translates to:
  /// **'None'**
  String get app_components_common_none_label;

  /// No description provided for @app_components_common_dot_label.
  ///
  /// In en, this message translates to:
  /// **'Dot'**
  String get app_components_common_dot_label;

  /// No description provided for @app_components_common_style_label.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get app_components_common_style_label;

  /// No description provided for @app_components_common_title_label.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get app_components_common_title_label;

  /// No description provided for @app_components_common_smallSize_label.
  ///
  /// In en, this message translates to:
  /// **'Small'**
  String get app_components_common_smallSize_label;

  /// No description provided for @app_components_common_largeSize_label.
  ///
  /// In en, this message translates to:
  /// **'Large'**
  String get app_components_common_largeSize_label;

  /// No description provided for @app_components_common_action_a11y.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get app_components_common_action_a11y;

  /// No description provided for @app_components_common_trailingActionCount_label.
  ///
  /// In en, this message translates to:
  /// **'Trailing action count'**
  String get app_components_common_trailingActionCount_label;

  /// No description provided for @app_components_common_description_tech.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get app_components_common_description_tech;

  /// No description provided for @app_components_common_edgeToEdge_tech.
  ///
  /// In en, this message translates to:
  /// **'Edge to edge'**
  String get app_components_common_edgeToEdge_tech;

  /// No description provided for @app_components_common_type_tech.
  ///
  /// In en, this message translates to:
  /// **'Type'**
  String get app_components_common_type_tech;

  /// No description provided for @app_components_common_icon_tech.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get app_components_common_icon_tech;

  /// No description provided for @app_components_common_tinted_tech.
  ///
  /// In en, this message translates to:
  /// **'Tinted'**
  String get app_components_common_tinted_tech;

  /// No description provided for @app_components_common_untinted_tech.
  ///
  /// In en, this message translates to:
  /// **'Untinted'**
  String get app_components_common_untinted_tech;

  /// No description provided for @app_components_common_skeleton_tech.
  ///
  /// In en, this message translates to:
  /// **'Skeleton'**
  String get app_components_common_skeleton_tech;

  /// No description provided for @app_components_common_content_tech.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get app_components_common_content_tech;

  /// No description provided for @app_components_alert_tech.
  ///
  /// In en, this message translates to:
  /// **'Alert'**
  String get app_components_alert_tech;

  /// No description provided for @app_components_alert_description_text.
  ///
  /// In en, this message translates to:
  /// **'Alert components are UI elements that display information, system feedback or status changes.'**
  String get app_components_alert_description_text;

  /// No description provided for @app_components_alert_alertMessage_tech.
  ///
  /// In en, this message translates to:
  /// **'Alert message'**
  String get app_components_alert_alertMessage_tech;

  /// No description provided for @app_components_alert_alertMessage_description_text.
  ///
  /// In en, this message translates to:
  /// **'Alert message is a UI element that displays system feedback, status changes or required action; throughout detailed, prominent, persistent and actionable communication.'**
  String get app_components_alert_alertMessage_description_text;

  /// No description provided for @app_components_alert_alertMessage_closeButton_tech.
  ///
  /// In en, this message translates to:
  /// **'Close button'**
  String get app_components_alert_alertMessage_closeButton_tech;

  /// No description provided for @app_components_alert_alertMessage_statusIcon_tech.
  ///
  /// In en, this message translates to:
  /// **'Status icon'**
  String get app_components_alert_alertMessage_statusIcon_tech;

  /// No description provided for @app_components_alert_alertMessage_actionLink_tech.
  ///
  /// In en, this message translates to:
  /// **'Action'**
  String get app_components_alert_alertMessage_actionLink_tech;

  /// No description provided for @app_components_alert_alertMessage_actionLayout_tech.
  ///
  /// In en, this message translates to:
  /// **'Action layout'**
  String get app_components_alert_alertMessage_actionLayout_tech;

  /// No description provided for @app_components_alert_alertMessage_bulletList_tech.
  ///
  /// In en, this message translates to:
  /// **'Bullet list'**
  String get app_components_alert_alertMessage_bulletList_tech;

  /// No description provided for @app_components_alert_alertMessage_bullet_tech.
  ///
  /// In en, this message translates to:
  /// **'Bullet {bulletNumber}'**
  String app_components_alert_alertMessage_bullet_tech(int bulletNumber);

  /// No description provided for @app_components_alert_inlineAlert_tech.
  ///
  /// In en, this message translates to:
  /// **'Inline alert'**
  String get app_components_alert_inlineAlert_tech;

  /// No description provided for @app_components_alert_inlineAlert_description_text.
  ///
  /// In en, this message translates to:
  /// **'Inline alert is a lightweight UI element, placed in the content flow, that displays information, system feedback, status changes throughout short, prominent, persistent and non actionable communication.'**
  String get app_components_alert_inlineAlert_description_text;

  /// No description provided for @app_components_card_tech.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get app_components_card_tech;

  /// No description provided for @app_components_card_description_text.
  ///
  /// In en, this message translates to:
  /// **'Cards group related content into a contained surface. Choose a content card for independent actions or an action card when the whole surface represents one action.'**
  String get app_components_card_description_text;

  /// No description provided for @app_components_card_contentCard_tech.
  ///
  /// In en, this message translates to:
  /// **'Content card'**
  String get app_components_card_contentCard_tech;

  /// No description provided for @app_components_card_actionCard_tech.
  ///
  /// In en, this message translates to:
  /// **'Action card'**
  String get app_components_card_actionCard_tech;

  /// No description provided for @app_components_card_contentCard_description_text.
  ///
  /// In en, this message translates to:
  /// **'A card is a surface-like UI element that groups related information within a single non-interactive surface that can include independently interactive elements.'**
  String get app_components_card_contentCard_description_text;

  /// No description provided for @app_components_card_actionCard_description_text.
  ///
  /// In en, this message translates to:
  /// **'An action card is a surface-like UI element that groups related information within an interactive surface and allows a user to perform a single primary action or navigate to a destination.'**
  String get app_components_card_actionCard_description_text;

  /// No description provided for @app_components_card_actionCard_semantics_a11y.
  ///
  /// In en, this message translates to:
  /// **'Order Samsung Galaxy S26 FE EE'**
  String get app_components_card_actionCard_semantics_a11y;

  /// No description provided for @app_components_card_button.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get app_components_card_button;

  /// No description provided for @app_components_card_contentExampleTagLabel_label.
  ///
  /// In en, this message translates to:
  /// **'New'**
  String get app_components_card_contentExampleTagLabel_label;

  /// No description provided for @app_components_card_contentExampleTitle_tech.
  ///
  /// In en, this message translates to:
  /// **'Samsung'**
  String get app_components_card_contentExampleTitle_tech;

  /// No description provided for @app_components_card_contentExampleSubtitle_tech.
  ///
  /// In en, this message translates to:
  /// **'Galaxy S26 FE EE'**
  String get app_components_card_contentExampleSubtitle_tech;

  /// No description provided for @app_components_card_backgroundColor_tech.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get app_components_card_backgroundColor_tech;

  /// No description provided for @app_components_card_onBackgroundColor_tech.
  ///
  /// In en, this message translates to:
  /// **'Card on background'**
  String get app_components_card_onBackgroundColor_tech;

  /// No description provided for @app_components_card_alternativeBackground_tech.
  ///
  /// In en, this message translates to:
  /// **'Alternative background'**
  String get app_components_card_alternativeBackground_tech;

  /// No description provided for @app_components_card_loading_tech.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get app_components_card_loading_tech;

  /// No description provided for @app_components_card_style_filled_tech.
  ///
  /// In en, this message translates to:
  /// **'Filled'**
  String get app_components_card_style_filled_tech;

  /// No description provided for @app_components_card_style_outlined_tech.
  ///
  /// In en, this message translates to:
  /// **'Outlined'**
  String get app_components_card_style_outlined_tech;

  /// No description provided for @app_components_card_style_elevated_tech.
  ///
  /// In en, this message translates to:
  /// **'Elevated'**
  String get app_components_card_style_elevated_tech;

  /// No description provided for @app_components_card_content_exemple_tech.
  ///
  /// In en, this message translates to:
  /// **'Content example'**
  String get app_components_card_content_exemple_tech;

  /// No description provided for @app_components_bottomSheet_tech.
  ///
  /// In en, this message translates to:
  /// **'Bottom sheet'**
  String get app_components_bottomSheet_tech;

  /// No description provided for @app_components_bottomSheet_description_text.
  ///
  /// In en, this message translates to:
  /// **'Bottom sheets show secondary content anchored to the bottom of the screen.'**
  String get app_components_bottomSheet_description_text;

  /// No description provided for @app_components_bottomSheet_sheetContent_text.
  ///
  /// In en, this message translates to:
  /// **'Bottom sheet content.\n\nLorem ipsum dolor sit amet, consectetur adipiscing elit. Donec bibendum erat vel lectus bibendum ultricies. Fusce non vestibulum nibh, sed fermentum purus. Quisque at dui ipsum. Sed maximus nibh vel vestibulum aliquam. Donec porta quam blandit elit ultrices, eget rhoncus mauris faucibus. Duis a elit sit amet tellus aliquam pellentesque. Sed in felis quis ex lacinia suscipit. Vestibulum vel tempus ante, sit amet viverra sem. Proin venenatis urna sit amet tristique consequat. Phasellus ultricies odio non risus vulputate, vel pulvinar sapien pretium. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Proin suscipit purus augue, aliquet finibus libero malesuada eu. Nulla non magna mi.'**
  String get app_components_bottomSheet_sheetContent_text;

  /// No description provided for @app_components_bottomSheet_standardBottomSheet_tech.
  ///
  /// In en, this message translates to:
  /// **'Standard bottom sheet'**
  String get app_components_bottomSheet_standardBottomSheet_tech;

  /// No description provided for @app_components_bottomSheet_standardBottomSheet_description_text.
  ///
  /// In en, this message translates to:
  /// **'Standard bottom sheets co-exist with the main screen content, allowing users to interact with both simultaneously.'**
  String get app_components_bottomSheet_standardBottomSheet_description_text;

  /// No description provided for @app_components_bottomSheet_standardBottomSheet_sheetPeekHeight_tech.
  ///
  /// In en, this message translates to:
  /// **'Sheet peek height'**
  String
  get app_components_bottomSheet_standardBottomSheet_sheetPeekHeight_tech;

  /// No description provided for @app_components_bottomSheet_standardBottomSheet_sheetPeekHeightSuffix_tech.
  ///
  /// In en, this message translates to:
  /// **'dp'**
  String
  get app_components_bottomSheet_standardBottomSheet_sheetPeekHeightSuffix_tech;

  /// No description provided for @app_components_bottomSheet_standardBottomSheet_sheetDragHandle_tech.
  ///
  /// In en, this message translates to:
  /// **'Sheet drag handle'**
  String
  get app_components_bottomSheet_standardBottomSheet_sheetDragHandle_tech;

  /// No description provided for @app_components_bottomSheet_standardBottomSheet_sheetSwipeEnabled_tech.
  ///
  /// In en, this message translates to:
  /// **'Sheet swipe enabled'**
  String
  get app_components_bottomSheet_standardBottomSheet_sheetSwipeEnabled_tech;

  /// No description provided for @app_components_bottomSheet_standardBottomSheet_sheetValue_tech.
  ///
  /// In en, this message translates to:
  /// **'Sheet value'**
  String get app_components_bottomSheet_standardBottomSheet_sheetValue_tech;

  /// No description provided for @app_components_bottomSheet_standardBottomSheet_collapse_label.
  ///
  /// In en, this message translates to:
  /// **'Collapse'**
  String get app_components_bottomSheet_standardBottomSheet_collapse_label;

  /// No description provided for @app_components_bottomSheet_modalBottomSheet_tech.
  ///
  /// In en, this message translates to:
  /// **'Modal bottom sheet'**
  String get app_components_bottomSheet_modalBottomSheet_tech;

  /// No description provided for @app_components_bottomSheet_modalBottomSheet_description_text.
  ///
  /// In en, this message translates to:
  /// **'Modal bottom sheet displays content that temporarily blocks interaction with the main screen.'**
  String get app_components_bottomSheet_modalBottomSheet_description_text;

  /// No description provided for @app_components_bottomSheet_modalBottomSheet_dragHandle_tech.
  ///
  /// In en, this message translates to:
  /// **'Drag handle'**
  String get app_components_bottomSheet_modalBottomSheet_dragHandle_tech;

  /// No description provided for @app_components_bottomSheet_modalBottomSheet_sheetGestureEnabled_tech.
  ///
  /// In en, this message translates to:
  /// **'Sheet gestures enabled'**
  String
  get app_components_bottomSheet_modalBottomSheet_sheetGestureEnabled_tech;

  /// No description provided for @app_components_bottomSheet_modalBottomSheet_showButton_label.
  ///
  /// In en, this message translates to:
  /// **'Show bottom sheet'**
  String get app_components_bottomSheet_modalBottomSheet_showButton_label;

  /// No description provided for @app_components_bottomSheet_modalBottomSheet_close_label.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get app_components_bottomSheet_modalBottomSheet_close_label;

  /// No description provided for @app_components_button_label.
  ///
  /// In en, this message translates to:
  /// **'Button'**
  String get app_components_button_label;

  /// No description provided for @app_components_button_description_text.
  ///
  /// In en, this message translates to:
  /// **'Button is a UI element that triggers an action or event, and is used to initiate tasks or confirming an action.'**
  String get app_components_button_description_text;

  /// No description provided for @app_components_button_fullWidth_label.
  ///
  /// In en, this message translates to:
  /// **'Full width'**
  String get app_components_button_fullWidth_label;

  /// No description provided for @app_components_button_navigationButton_tech.
  ///
  /// In en, this message translates to:
  /// **'Navigation button'**
  String get app_components_button_navigationButton_tech;

  /// No description provided for @app_components_button_navigationButton_description_text.
  ///
  /// In en, this message translates to:
  /// **'A navigation button is a UI element that enables movement between different pages within a multi-page interface. The navigation button is typically arranged in a sequence to indicate the user’s current position and provide controls for accessing previous, next, or specific pages.'**
  String get app_components_button_navigationButton_description_text;

  /// No description provided for @app_components_button_navigationButton_chevron_tech.
  ///
  /// In en, this message translates to:
  /// **'Chevron'**
  String get app_components_button_navigationButton_chevron_tech;

  /// No description provided for @app_components_button_navigationButton_chevron_next_a11y.
  ///
  /// In en, this message translates to:
  /// **'Next page'**
  String get app_components_button_navigationButton_chevron_next_a11y;

  /// No description provided for @app_components_button_navigationButton_chevron_previous_a11y.
  ///
  /// In en, this message translates to:
  /// **'Previous page'**
  String get app_components_button_navigationButton_chevron_previous_a11y;

  /// No description provided for @app_components_checkbox_label.
  ///
  /// In en, this message translates to:
  /// **'Checkbox'**
  String get app_components_checkbox_label;

  /// No description provided for @app_components_checkbox_description_text.
  ///
  /// In en, this message translates to:
  /// **'Checkbox is a UI element that allows to select multiple options from a set of mutually non exclusive choices.'**
  String get app_components_checkbox_description_text;

  /// No description provided for @app_components_checkbox_checkbox_label.
  ///
  /// In en, this message translates to:
  /// **'Checkbox'**
  String get app_components_checkbox_checkbox_label;

  /// No description provided for @app_components_checkbox_checkboxItem_label.
  ///
  /// In en, this message translates to:
  /// **'Checkbox item'**
  String get app_components_checkbox_checkboxItem_label;

  /// No description provided for @app_components_checkbox_indeterminateCheckbox_label.
  ///
  /// In en, this message translates to:
  /// **'Indeterminate checkbox'**
  String get app_components_checkbox_indeterminateCheckbox_label;

  /// No description provided for @app_components_checkbox_indeterminateCheckboxItem_label.
  ///
  /// In en, this message translates to:
  /// **'Indeterminate checkbox item'**
  String get app_components_checkbox_indeterminateCheckboxItem_label;

  /// No description provided for @app_components_controlItem_icon_label.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get app_components_controlItem_icon_label;

  /// No description provided for @app_components_controlItem_divider_label.
  ///
  /// In en, this message translates to:
  /// **'Divider'**
  String get app_components_controlItem_divider_label;

  /// No description provided for @app_components_controlItem_reversed_label.
  ///
  /// In en, this message translates to:
  /// **'Reversed'**
  String get app_components_controlItem_reversed_label;

  /// No description provided for @app_components_divider_label.
  ///
  /// In en, this message translates to:
  /// **'Divider'**
  String get app_components_divider_label;

  /// No description provided for @app_components_divider_description_text.
  ///
  /// In en, this message translates to:
  /// **'Divider is a UI element that allows to structure the content by visually separating the content zones.'**
  String get app_components_divider_description_text;

  /// No description provided for @app_components_divider_horizontalDivider_label.
  ///
  /// In en, this message translates to:
  /// **'Horizontal divider'**
  String get app_components_divider_horizontalDivider_label;

  /// No description provided for @app_components_divider_verticalDivider_label.
  ///
  /// In en, this message translates to:
  /// **'Vertical divider'**
  String get app_components_divider_verticalDivider_label;

  /// No description provided for @app_components_radioButton_label.
  ///
  /// In en, this message translates to:
  /// **'Radio Button'**
  String get app_components_radioButton_label;

  /// No description provided for @app_components_radioButton_description_text.
  ///
  /// In en, this message translates to:
  /// **'Radio button is a UI element that allows to select a single option from a set of mutually exclusive choices.'**
  String get app_components_radioButton_description_text;

  /// No description provided for @app_components_radioButton_radioButton_label.
  ///
  /// In en, this message translates to:
  /// **'Radio button'**
  String get app_components_radioButton_radioButton_label;

  /// No description provided for @app_components_radioButton_radioButtonItem_label.
  ///
  /// In en, this message translates to:
  /// **'Radio Button Item'**
  String get app_components_radioButton_radioButtonItem_label;

  /// No description provided for @app_components_radioButton_radioButtonItem_extraLabel_label.
  ///
  /// In en, this message translates to:
  /// **'Extra label'**
  String get app_components_radioButton_radioButtonItem_extraLabel_label;

  /// No description provided for @app_components_skeleton_label.
  ///
  /// In en, this message translates to:
  /// **'Skeleton'**
  String get app_components_skeleton_label;

  /// No description provided for @app_components_skeleton_description_text.
  ///
  /// In en, this message translates to:
  /// **'Skeleton is a UI element that displays an animated placeholder shape while content is loading.'**
  String get app_components_skeleton_description_text;

  /// No description provided for @app_components_skeleton_animated_tech.
  ///
  /// In en, this message translates to:
  /// **'Animated'**
  String get app_components_skeleton_animated_tech;

  /// No description provided for @app_components_skeleton_hasSecurityMargin_tech.
  ///
  /// In en, this message translates to:
  /// **'Security Margin'**
  String get app_components_skeleton_hasSecurityMargin_tech;

  /// No description provided for @app_components_switch_label.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get app_components_switch_label;

  /// No description provided for @app_components_switch_switch_label.
  ///
  /// In en, this message translates to:
  /// **'Switch'**
  String get app_components_switch_switch_label;

  /// No description provided for @app_components_switch_description_text.
  ///
  /// In en, this message translates to:
  /// **'Switch is a UI element that allows to toggle between two states, typically “On” and “Off”, and used to enable or disable features, options or settings.'**
  String get app_components_switch_description_text;

  /// No description provided for @app_components_switch_switchItem_label.
  ///
  /// In en, this message translates to:
  /// **'Switch item'**
  String get app_components_switch_switchItem_label;

  /// No description provided for @app_components_switch_switch_a11y.
  ///
  /// In en, this message translates to:
  /// **'Switch content description'**
  String get app_components_switch_switch_a11y;

  /// No description provided for @app_components_badge_label.
  ///
  /// In en, this message translates to:
  /// **'Badge'**
  String get app_components_badge_label;

  /// No description provided for @app_components_badge_description_text.
  ///
  /// In en, this message translates to:
  /// **'Badge is a UI element that emphasizes system notifications, status, or the categorization of an information, throughout colour only.'**
  String get app_components_badge_description_text;

  /// No description provided for @app_components_badge_standardType_label.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get app_components_badge_standardType_label;

  /// No description provided for @app_components_badge_countType_label.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get app_components_badge_countType_label;

  /// No description provided for @app_components_badge_iconType_label.
  ///
  /// In en, this message translates to:
  /// **'Icon'**
  String get app_components_badge_iconType_label;

  /// No description provided for @app_components_badge_count_label.
  ///
  /// In en, this message translates to:
  /// **'Count'**
  String get app_components_badge_count_label;

  /// No description provided for @app_components_badge_notification_label_a11y.
  ///
  /// In en, this message translates to:
  /// **'Notification'**
  String get app_components_badge_notification_label_a11y;

  /// No description provided for @app_components_badge_success_label_a11y.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get app_components_badge_success_label_a11y;

  /// No description provided for @app_components_badge_important_label_a11y.
  ///
  /// In en, this message translates to:
  /// **'Important'**
  String get app_components_badge_important_label_a11y;

  /// No description provided for @app_components_badge_info_label_a11y.
  ///
  /// In en, this message translates to:
  /// **'Information'**
  String get app_components_badge_info_label_a11y;

  /// No description provided for @app_components_badge_warning_label_a11y.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get app_components_badge_warning_label_a11y;

  /// No description provided for @app_components_badge_negative_label_a11y.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get app_components_badge_negative_label_a11y;

  /// No description provided for @app_components_chip_label.
  ///
  /// In en, this message translates to:
  /// **'Chip'**
  String get app_components_chip_label;

  /// No description provided for @app_components_chip_description_text.
  ///
  /// In en, this message translates to:
  /// **'Chip helps people enter information, make selections, filter content, or trigger actions.'**
  String get app_components_chip_description_text;

  /// No description provided for @app_components_suggestionChip_label.
  ///
  /// In en, this message translates to:
  /// **'Suggestion Chip'**
  String get app_components_suggestionChip_label;

  /// No description provided for @app_components_chip_suggestionChip_description_text.
  ///
  /// In en, this message translates to:
  /// **'Suggestion chip is a UI element that allows to present recommended or predictive options based on user’s input or context, and is commonly used to capture filtering decisions.'**
  String get app_components_chip_suggestionChip_description_text;

  /// No description provided for @app_components_filterChip_label.
  ///
  /// In en, this message translates to:
  /// **'Filter Chip'**
  String get app_components_filterChip_label;

  /// No description provided for @app_components_chip_filterChip_description_text.
  ///
  /// In en, this message translates to:
  /// **'Filter chip is a UI element that allows to select or deselect an option within a series, and is commonly used to capture filtering decisions.'**
  String get app_components_chip_filterChip_description_text;

  /// No description provided for @app_components_tag_label.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get app_components_tag_label;

  /// No description provided for @app_components_tag_tag_label.
  ///
  /// In en, this message translates to:
  /// **'Tag'**
  String get app_components_tag_tag_label;

  /// No description provided for @app_components_tag_description_text.
  ///
  /// In en, this message translates to:
  /// **'Tag is a UI element that displays short information such as a label, a keyword or a category.'**
  String get app_components_tag_description_text;

  /// No description provided for @app_components_tag_inputTag_label.
  ///
  /// In en, this message translates to:
  /// **'Input tag'**
  String get app_components_tag_inputTag_label;

  /// No description provided for @app_components_inputTag_description_text.
  ///
  /// In en, this message translates to:
  /// **'Input tag is a UI element that allows to render an inputed value as a Tag, in order to display short information such as a label, a keyword or a category.'**
  String get app_components_inputTag_description_text;

  /// No description provided for @app_components_tag_textAndBulletLayout_label.
  ///
  /// In en, this message translates to:
  /// **'Text + Bullet'**
  String get app_components_tag_textAndBulletLayout_label;

  /// No description provided for @app_components_textInput_label.
  ///
  /// In en, this message translates to:
  /// **'Text input'**
  String get app_components_textInput_label;

  /// No description provided for @app_components_textInput_description_text.
  ///
  /// In en, this message translates to:
  /// **'Text input is a UI element that allows to type, edit, or select single line of textual data, such as names, emails or search queries.'**
  String get app_components_textInput_description_text;

  /// No description provided for @app_components_textInput_leadingIcon_label.
  ///
  /// In en, this message translates to:
  /// **'Leading icon'**
  String get app_components_textInput_leadingIcon_label;

  /// No description provided for @app_components_textInput_trailingAction_label.
  ///
  /// In en, this message translates to:
  /// **'Trailing action'**
  String get app_components_textInput_trailingAction_label;

  /// No description provided for @app_components_textInput_prefix_label.
  ///
  /// In en, this message translates to:
  /// **'Prefix'**
  String get app_components_textInput_prefix_label;

  /// No description provided for @app_components_textInput_suffix_label.
  ///
  /// In en, this message translates to:
  /// **'Suffix'**
  String get app_components_textInput_suffix_label;

  /// No description provided for @app_components_textInput_error_label.
  ///
  /// In en, this message translates to:
  /// **'This field can’t be empty.'**
  String get app_components_textInput_error_label;

  /// No description provided for @app_components_textInput_trailingAction_a11y.
  ///
  /// In en, this message translates to:
  /// **'Trailing action content description'**
  String get app_components_textInput_trailingAction_a11y;

  /// No description provided for @app_components_textInput_helperLink_label.
  ///
  /// In en, this message translates to:
  /// **'Helper link'**
  String get app_components_textInput_helperLink_label;

  /// No description provided for @app_components_textInputHelperText_label.
  ///
  /// In en, this message translates to:
  /// **'Helper Text'**
  String get app_components_textInputHelperText_label;

  /// No description provided for @app_components_phoneNumberInput_label.
  ///
  /// In en, this message translates to:
  /// **'Phone number input'**
  String get app_components_phoneNumberInput_label;

  /// No description provided for @app_components_phoneNumberInput_description_text.
  ///
  /// In en, this message translates to:
  /// **'Phone number Input is a UI element that allows to capture and validate telephone numbers, in international format.'**
  String get app_components_phoneNumberInput_description_text;

  /// No description provided for @app_components_phoneNumberInput_country_selector_label.
  ///
  /// In en, this message translates to:
  /// **'Country selector'**
  String get app_components_phoneNumberInput_country_selector_label;

  /// No description provided for @app_components_phoneNumberInput_prefix_label.
  ///
  /// In en, this message translates to:
  /// **'Prefix'**
  String get app_components_phoneNumberInput_prefix_label;

  /// No description provided for @app_components_phoneNumberInput_error_label.
  ///
  /// In en, this message translates to:
  /// **'The phone number can\'t be empty.'**
  String get app_components_phoneNumberInput_error_label;

  /// No description provided for @app_components_link_tech.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get app_components_link_tech;

  /// No description provided for @app_components_link_description_text.
  ///
  /// In en, this message translates to:
  /// **'Link is a UI element that allows to navigate from one location to another, either within the same page or across different pages in the same resource, or to an external resource.'**
  String get app_components_link_description_text;

  /// No description provided for @app_components_link_previousLayout_tech.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get app_components_link_previousLayout_tech;

  /// No description provided for @app_components_link_nextLayout_tech.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get app_components_link_nextLayout_tech;

  /// No description provided for @app_components_link_externalLayout_tech.
  ///
  /// In en, this message translates to:
  /// **'External'**
  String get app_components_link_externalLayout_tech;

  /// No description provided for @app_components_listItem_tech.
  ///
  /// In en, this message translates to:
  /// **'List item'**
  String get app_components_listItem_tech;

  /// No description provided for @app_components_listItem_label.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get app_components_listItem_label;

  /// No description provided for @app_components_listItem_description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get app_components_listItem_description;

  /// No description provided for @app_components_listItem_description_text.
  ///
  /// In en, this message translates to:
  /// **'List item is a UI element that displays a unit of information either in an interactive or non-interactive row, within a structured list.\n Card item is a UI element that displays a unit of information either in an interactive or non-interactive card, within a card layout or independently.'**
  String get app_components_listItem_description_text;

  /// No description provided for @app_components_listItem_listItem_tech.
  ///
  /// In en, this message translates to:
  /// **'List item'**
  String get app_components_listItem_listItem_tech;

  /// No description provided for @app_components_listItem_smallListItem_tech.
  ///
  /// In en, this message translates to:
  /// **'Small list item'**
  String get app_components_listItem_smallListItem_tech;

  /// No description provided for @app_components_listItem_cardItem_tech.
  ///
  /// In en, this message translates to:
  /// **'Card item'**
  String get app_components_listItem_cardItem_tech;

  /// No description provided for @app_components_listItem_cardItem_decoration_tech.
  ///
  /// In en, this message translates to:
  /// **'Decoration'**
  String get app_components_listItem_cardItem_decoration_tech;

  /// No description provided for @app_components_listItem_smallCardItem_tech.
  ///
  /// In en, this message translates to:
  /// **'Small card item'**
  String get app_components_listItem_smallCardItem_tech;

  /// No description provided for @app_components_listItem_clickable_tech.
  ///
  /// In en, this message translates to:
  /// **'Clickable'**
  String get app_components_listItem_clickable_tech;

  /// No description provided for @app_components_listItem_indicator_tech.
  ///
  /// In en, this message translates to:
  /// **'Indicator'**
  String get app_components_listItem_indicator_tech;

  /// No description provided for @app_components_listItem_verticalAlignment_tech.
  ///
  /// In en, this message translates to:
  /// **'Vertical alignment'**
  String get app_components_listItem_verticalAlignment_tech;

  /// No description provided for @app_components_listItem_static_description_text.
  ///
  /// In en, this message translates to:
  /// **'Static list item is a UI element that displays a unit of information in a non-interactive horizontal row within a structured list, and does not navigate, trigger actions, or have interactive states.'**
  String get app_components_listItem_static_description_text;

  /// No description provided for @app_components_listItem_navigation_tech.
  ///
  /// In en, this message translates to:
  /// **'Navigation'**
  String get app_components_listItem_navigation_tech;

  /// No description provided for @app_components_listItem_overline_tech.
  ///
  /// In en, this message translates to:
  /// **'Overline'**
  String get app_components_listItem_overline_tech;

  /// No description provided for @app_components_listItem_extraLabel_tech.
  ///
  /// In en, this message translates to:
  /// **'Extra label'**
  String get app_components_listItem_extraLabel_tech;

  /// No description provided for @app_components_listItem_affordance_tech.
  ///
  /// In en, this message translates to:
  /// **'Affordance'**
  String get app_components_listItem_affordance_tech;

  /// No description provided for @app_components_listItem_alignment_tech.
  ///
  /// In en, this message translates to:
  /// **'Alignment'**
  String get app_components_listItem_alignment_tech;

  /// No description provided for @app_components_listItem_imageSize_tech.
  ///
  /// In en, this message translates to:
  /// **'Image size'**
  String get app_components_listItem_imageSize_tech;

  /// No description provided for @app_components_listItem_imageRatio_tech.
  ///
  /// In en, this message translates to:
  /// **'Image ratio'**
  String get app_components_listItem_imageRatio_tech;

  /// No description provided for @app_components_listItem_imageFormat_tech.
  ///
  /// In en, this message translates to:
  /// **'Image format'**
  String get app_components_listItem_imageFormat_tech;

  /// No description provided for @app_components_listItem_statusIcon_tech.
  ///
  /// In en, this message translates to:
  /// **'Status icon'**
  String get app_components_listItem_statusIcon_tech;

  /// No description provided for @app_components_listItem_avatarBadge_label.
  ///
  /// In en, this message translates to:
  /// **'Badge on avatar'**
  String get app_components_listItem_avatarBadge_label;

  /// No description provided for @app_components_listItem_avatarSize_tech.
  ///
  /// In en, this message translates to:
  /// **'Avatar size'**
  String get app_components_listItem_avatarSize_tech;

  /// No description provided for @app_components_listItem_avatarType_tech.
  ///
  /// In en, this message translates to:
  /// **'Avatar type'**
  String get app_components_listItem_avatarType_tech;

  /// No description provided for @app_components_listItem_background_tech.
  ///
  /// In en, this message translates to:
  /// **'Background'**
  String get app_components_listItem_background_tech;

  /// No description provided for @app_components_listItem_belowTextContent_tech.
  ///
  /// In en, this message translates to:
  /// **'Below text content'**
  String get app_components_listItem_belowTextContent_tech;

  /// No description provided for @app_components_listItem_boldLabel_tech.
  ///
  /// In en, this message translates to:
  /// **'Bold label'**
  String get app_components_listItem_boldLabel_tech;

  /// No description provided for @app_components_listItem_coloredTextsExample_tech.
  ///
  /// In en, this message translates to:
  /// **'Colored texts exemple'**
  String get app_components_listItem_coloredTextsExample_tech;

  /// No description provided for @app_components_listItem_coloredTextsExample_description_tech.
  ///
  /// In en, this message translates to:
  /// **'The colors have been set to test all available options. Users can apply them to any text label.'**
  String get app_components_listItem_coloredTextsExample_description_tech;

  /// No description provided for @app_components_listItem_richTextApi_tech.
  ///
  /// In en, this message translates to:
  /// **'The Ouds Api Allows the use Rich Text mode .'**
  String get app_components_listItem_richTextApi_tech;

  /// No description provided for @app_components_listItem_labelContent_tech.
  ///
  /// In en, this message translates to:
  /// **'Label content'**
  String get app_components_listItem_labelContent_tech;

  /// No description provided for @app_components_listItem_contentExampleAlert_label.
  ///
  /// In en, this message translates to:
  /// **'Content example'**
  String get app_components_listItem_contentExampleAlert_label;

  /// No description provided for @app_components_listItem_contentExampleAlert_description.
  ///
  /// In en, this message translates to:
  /// **'Use Content for custom content that cannot be represented by another existing element.\nContent provides flexibility for specific product requirements, but it should be used as an exception rather than the default solution.'**
  String get app_components_listItem_contentExampleAlert_description;

  /// No description provided for @app_components_listItem_bottomContent_tech.
  ///
  /// In en, this message translates to:
  /// **'Bottom content'**
  String get app_components_listItem_bottomContent_tech;

  /// No description provided for @app_components_listItem_cardType_tech.
  ///
  /// In en, this message translates to:
  /// **'Card Item'**
  String get app_components_listItem_cardType_tech;

  /// No description provided for @app_components_listItem_itemType_tech.
  ///
  /// In en, this message translates to:
  /// **'List item'**
  String get app_components_listItem_itemType_tech;

  /// No description provided for @app_components_listItem_iconType_tech.
  ///
  /// In en, this message translates to:
  /// **'Icon type'**
  String get app_components_listItem_iconType_tech;

  /// No description provided for @app_components_listItem_iconSize_tech.
  ///
  /// In en, this message translates to:
  /// **'Icon size'**
  String get app_components_listItem_iconSize_tech;

  /// No description provided for @app_components_listItem_iconTint_tech.
  ///
  /// In en, this message translates to:
  /// **'Icon tint'**
  String get app_components_listItem_iconTint_tech;

  /// No description provided for @app_components_listItem_indicatorType_tech.
  ///
  /// In en, this message translates to:
  /// **'Indicator Type'**
  String get app_components_listItem_indicatorType_tech;

  /// No description provided for @app_components_listItem_icon_a11y.
  ///
  /// In en, this message translates to:
  /// **'Icon content description'**
  String get app_components_listItem_icon_a11y;

  /// No description provided for @app_components_listItem_image_a11y.
  ///
  /// In en, this message translates to:
  /// **'Image content description'**
  String get app_components_listItem_image_a11y;

  /// No description provided for @app_components_listItem_iconBadge_label.
  ///
  /// In en, this message translates to:
  /// **'Badge on icon'**
  String get app_components_listItem_iconBadge_label;

  /// No description provided for @app_components_listItem_leading_tech.
  ///
  /// In en, this message translates to:
  /// **'Leading'**
  String get app_components_listItem_leading_tech;

  /// No description provided for @app_components_listItem_roundedCornerImage_tech.
  ///
  /// In en, this message translates to:
  /// **'Rounded corner image'**
  String get app_components_listItem_roundedCornerImage_tech;

  /// No description provided for @app_components_listItem_roundedMedia_tech.
  ///
  /// In en, this message translates to:
  /// **'Rounded media'**
  String get app_components_listItem_roundedMedia_tech;

  /// No description provided for @app_components_listItem_slot_tech.
  ///
  /// In en, this message translates to:
  /// **'Slot'**
  String get app_components_listItem_slot_tech;

  /// No description provided for @app_components_listItem_trailing_tech.
  ///
  /// In en, this message translates to:
  /// **'Trailing'**
  String get app_components_listItem_trailing_tech;

  /// No description provided for @app_components_listItem_trailingText_tech.
  ///
  /// In en, this message translates to:
  /// **'Text'**
  String get app_components_listItem_trailingText_tech;

  /// No description provided for @app_components_listItem_trailingTextLabel_tech.
  ///
  /// In en, this message translates to:
  /// **'Text label'**
  String get app_components_listItem_trailingTextLabel_tech;

  /// No description provided for @app_components_listItem_trailingTextStyle_tech.
  ///
  /// In en, this message translates to:
  /// **'Text style'**
  String get app_components_listItem_trailingTextStyle_tech;

  /// No description provided for @app_components_listItem_trailingTextExtraLabel_tech.
  ///
  /// In en, this message translates to:
  /// **'Text extra label'**
  String get app_components_listItem_trailingTextExtraLabel_tech;

  /// No description provided for @app_components_listItem_trailing_textType_tech.
  ///
  /// In en, this message translates to:
  /// **'Trailing text type'**
  String get app_components_listItem_trailing_textType_tech;

  /// No description provided for @app_components_listItem_contentConfiguration_label.
  ///
  /// In en, this message translates to:
  /// **'Content'**
  String get app_components_listItem_contentConfiguration_label;

  /// No description provided for @app_components_listItem_globalConfiguration_label.
  ///
  /// In en, this message translates to:
  /// **'Global'**
  String get app_components_listItem_globalConfiguration_label;

  /// No description provided for @app_components_listItem_labelsConfiguration_label.
  ///
  /// In en, this message translates to:
  /// **'Labels'**
  String get app_components_listItem_labelsConfiguration_label;

  /// No description provided for @app_components_listItem_section_general_label.
  ///
  /// In en, this message translates to:
  /// **'General'**
  String get app_components_listItem_section_general_label;

  /// No description provided for @app_components_listItem_section_texts_label.
  ///
  /// In en, this message translates to:
  /// **'Texts'**
  String get app_components_listItem_section_texts_label;

  /// No description provided for @app_components_listItem_cardItem_description_text.
  ///
  /// In en, this message translates to:
  /// **'Static card item is a UI element that displays a unit of information in an non-interactive, self-contained card, that does not navigate, trigger actions or have interactive states.'**
  String get app_components_listItem_cardItem_description_text;

  /// No description provided for @app_components_listItem_smallCardItem_description_text.
  ///
  /// In en, this message translates to:
  /// **'A compact card-formatted variant of list item for read-only summaries.'**
  String get app_components_listItem_smallCardItem_description_text;

  /// No description provided for @app_components_listItem_smallListItem_description_text.
  ///
  /// In en, this message translates to:
  /// **'A compact list item for smaller content presentations.'**
  String get app_components_listItem_smallListItem_description_text;

  /// No description provided for @app_components_passwordInput_label.
  ///
  /// In en, this message translates to:
  /// **'Password input'**
  String get app_components_passwordInput_label;

  /// No description provided for @app_components_passwordInput_description_text.
  ///
  /// In en, this message translates to:
  /// **'Password input is a UI element that allows to securely and confidentially capture a user’s password.'**
  String get app_components_passwordInput_description_text;

  /// No description provided for @app_components_passwordInput_error_label.
  ///
  /// In en, this message translates to:
  /// **'Your password can\'t be empty'**
  String get app_components_passwordInput_error_label;

  /// No description provided for @app_components_pinCodeInput_label.
  ///
  /// In en, this message translates to:
  /// **'Pin code input'**
  String get app_components_pinCodeInput_label;

  /// No description provided for @app_components_pinCodeInput_length_label.
  ///
  /// In en, this message translates to:
  /// **'Length'**
  String get app_components_pinCodeInput_length_label;

  /// No description provided for @app_components_pinCodeInput_description_text.
  ///
  /// In en, this message translates to:
  /// **'PIN code input is a UI element that allows to capture short, fixed-length numeric codes, typically for authentication or confirmation purposes, such as a four, six or height-digit personal identification number (PIN).'**
  String get app_components_pinCodeInput_description_text;

  /// No description provided for @app_components_pinCodeInput_helperText_description_text_4.
  ///
  /// In en, this message translates to:
  /// **'Enter the **4-digit code** sent to your phone.'**
  String get app_components_pinCodeInput_helperText_description_text_4;

  /// No description provided for @app_components_pinCodeInput_helperText_description_text_6.
  ///
  /// In en, this message translates to:
  /// **'Enter the **6-digit code** sent to your phone.'**
  String get app_components_pinCodeInput_helperText_description_text_6;

  /// No description provided for @app_components_pinCodeInput_helperText_description_text_8.
  ///
  /// In en, this message translates to:
  /// **'Enter the **8-digit code** sent to your phone.'**
  String get app_components_pinCodeInput_helperText_description_text_8;

  /// No description provided for @app_components_pinCodeInput_error_label.
  ///
  /// In en, this message translates to:
  /// **'Please enter the verification code.'**
  String get app_components_pinCodeInput_error_label;

  /// No description provided for @app_components_pinCodeInput_verification_error_label.
  ///
  /// In en, this message translates to:
  /// **'Verification failed. Check and enter the correct code.'**
  String get app_components_pinCodeInput_verification_error_label;

  /// No description provided for @app_components_pinCodeInput_hidden_character_tech.
  ///
  /// In en, this message translates to:
  /// **'Hidden character'**
  String get app_components_pinCodeInput_hidden_character_tech;

  /// No description provided for @app_components_pinCodeInput_keyboardType_label.
  ///
  /// In en, this message translates to:
  /// **'Keyboard type'**
  String get app_components_pinCodeInput_keyboardType_label;

  /// No description provided for @app_components_pinCodeInput_keyboardType_numeric_label.
  ///
  /// In en, this message translates to:
  /// **'Numeric'**
  String get app_components_pinCodeInput_keyboardType_numeric_label;

  /// No description provided for @app_components_pinCodeInput_keyboardType_alphanumeric_label.
  ///
  /// In en, this message translates to:
  /// **'Alphanumeric'**
  String get app_components_pinCodeInput_keyboardType_alphanumeric_label;

  /// No description provided for @app_components_progressIndicator_tech.
  ///
  /// In en, this message translates to:
  /// **'Progress indicator'**
  String get app_components_progressIndicator_tech;

  /// No description provided for @app_components_progressIndicator_description_text.
  ///
  /// In en, this message translates to:
  /// **'Progress indicator shows the progress of a task providing visual feedback. It can show a specific value (determinate) or just that something is in progress (indeterminate).'**
  String get app_components_progressIndicator_description_text;

  /// No description provided for @app_components_progressIndicator_circularProgressIndicator_tech.
  ///
  /// In en, this message translates to:
  /// **'Circular progress indicator'**
  String get app_components_progressIndicator_circularProgressIndicator_tech;

  /// No description provided for @app_components_progressIndicator_circularProgressIndicator_description_text.
  ///
  /// In en, this message translates to:
  /// **'A circular progress indicator shows the progress of a task using a circle. Useful when you need more visual focus or when space is limited.'**
  String
  get app_components_progressIndicator_circularProgressIndicator_description_text;

  /// No description provided for @app_components_progressIndicator_animated_tech.
  ///
  /// In en, this message translates to:
  /// **'Animated'**
  String get app_components_progressIndicator_animated_tech;

  /// No description provided for @app_components_progressIndicator_determinate_tech.
  ///
  /// In en, this message translates to:
  /// **'Determinate'**
  String get app_components_progressIndicator_determinate_tech;

  /// No description provided for @app_components_progressIndicator_indeterminate_tech.
  ///
  /// In en, this message translates to:
  /// **'Indeterminate'**
  String get app_components_progressIndicator_indeterminate_tech;

  /// No description provided for @app_components_progressIndicator_progress_tech.
  ///
  /// In en, this message translates to:
  /// **'Progress'**
  String get app_components_progressIndicator_progress_tech;

  /// No description provided for @app_components_progressIndicator_track_tech.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get app_components_progressIndicator_track_tech;

  /// No description provided for @app_components_progressIndicator_gapSize_tech.
  ///
  /// In en, this message translates to:
  /// **'Gap size'**
  String get app_components_progressIndicator_gapSize_tech;

  /// No description provided for @app_components_progressIndicator_progress_helper_label.
  ///
  /// In en, this message translates to:
  /// **'Enter a value between 0 and 100'**
  String get app_components_progressIndicator_progress_helper_label;

  /// No description provided for @app_components_progressIndicator_linearProgressIndicator_tech.
  ///
  /// In en, this message translates to:
  /// **'Linear progress indicator'**
  String get app_components_progressIndicator_linearProgressIndicator_tech;

  /// No description provided for @app_components_progressIndicator_linearProgressIndicator_description_text.
  ///
  /// In en, this message translates to:
  /// **'A linear progress indicator shows the progress of a task using a horizontal line. Best used inside layouts to show progress.'**
  String
  get app_components_progressIndicator_linearProgressIndicator_description_text;

  /// No description provided for @app_components_progressIndicator_linearProgressIndicator_stopIndicator_tech.
  ///
  /// In en, this message translates to:
  /// **'Stop indicator'**
  String
  get app_components_progressIndicator_linearProgressIndicator_stopIndicator_tech;

  /// No description provided for @app_components_progressIndicator_helperTextAlignment_tech.
  ///
  /// In en, this message translates to:
  /// **'Label alignment'**
  String get app_components_progressIndicator_helperTextAlignment_tech;

  /// No description provided for @app_components_progressIndicator_helperTextProgressAlignment_tech.
  ///
  /// In en, this message translates to:
  /// **'Progress alignment'**
  String get app_components_progressIndicator_helperTextProgressAlignment_tech;

  /// No description provided for @app_components_progressIndicator_helperTextPercentage_tech.
  ///
  /// In en, this message translates to:
  /// **'Helper text progress'**
  String get app_components_progressIndicator_helperTextPercentage_tech;

  /// No description provided for @app_components_progressIndicator_helperTextLabel_tech.
  ///
  /// In en, this message translates to:
  /// **'Helper text label'**
  String get app_components_progressIndicator_helperTextLabel_tech;

  /// No description provided for @app_components_progressIndicator_progress_a11y.
  ///
  /// In en, this message translates to:
  /// **'Uploading file'**
  String get app_components_progressIndicator_progress_a11y;

  /// No description provided for @app_components_navigationBar_label.
  ///
  /// In en, this message translates to:
  /// **'Bottom Bar'**
  String get app_components_navigationBar_label;

  /// No description provided for @app_components_navigationBar_description_text.
  ///
  /// In en, this message translates to:
  /// **'The Bottom bar provides access to an app’s primary destinations using 3 to 5 persistent tabs. Each destination is represented by an icon and optionally a text label.'**
  String get app_components_navigationBar_description_text;

  /// No description provided for @app_components_navigationBar_itemCount_label.
  ///
  /// In en, this message translates to:
  /// **'Item count'**
  String get app_components_navigationBar_itemCount_label;

  /// No description provided for @app_components_navigationBar_lastItemBadge_label.
  ///
  /// In en, this message translates to:
  /// **'Last item badge'**
  String get app_components_navigationBar_lastItemBadge_label;

  /// No description provided for @app_components_navigationBar_badge_count_a11y.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1 {1 unread notification} other {{count} unread notifications}}'**
  String app_components_navigationBar_badge_count_a11y(int count);

  /// No description provided for @app_components_navigationBar_badge_dot_a11y.
  ///
  /// In en, this message translates to:
  /// **'Unread notification'**
  String get app_components_navigationBar_badge_dot_a11y;

  /// No description provided for @app_components_tabs_tech.
  ///
  /// In en, this message translates to:
  /// **'Tabs'**
  String get app_components_tabs_tech;

  /// No description provided for @app_components_tabs_description_text.
  ///
  /// In en, this message translates to:
  /// **'Tabs switch between related sections within a screen. Choose the line or contained variant'**
  String get app_components_tabs_description_text;

  /// No description provided for @app_components_tabs_lineTabs_tech.
  ///
  /// In en, this message translates to:
  /// **'Line Tabs'**
  String get app_components_tabs_lineTabs_tech;

  /// No description provided for @app_components_tabs_lineTabs_description_text.
  ///
  /// In en, this message translates to:
  /// **'Line tabs are UI elements with an underline style that let users switch between related views or sections within a page, product, or app.'**
  String get app_components_tabs_lineTabs_description_text;

  /// No description provided for @app_components_tabs_containedTabs_tech.
  ///
  /// In en, this message translates to:
  /// **'Contained Tabs'**
  String get app_components_tabs_containedTabs_tech;

  /// No description provided for @app_components_tabs_containedTabs_description_text.
  ///
  /// In en, this message translates to:
  /// **'Contained tabs is UI a element with a contained style that let users switch between related views or sections within a defined container or content area.'**
  String get app_components_tabs_containedTabs_description_text;

  /// No description provided for @app_components_tabs_gridMargin_label.
  ///
  /// In en, this message translates to:
  /// **'Grid margin'**
  String get app_components_tabs_gridMargin_label;

  /// No description provided for @app_components_tabs_dividerFullWidth_label.
  ///
  /// In en, this message translates to:
  /// **'Divider full width'**
  String get app_components_tabs_dividerFullWidth_label;

  /// No description provided for @app_components_tabs_labelStrong_tech.
  ///
  /// In en, this message translates to:
  /// **'Label strong'**
  String get app_components_tabs_labelStrong_tech;

  /// No description provided for @app_components_tabs_itemCount_tech.
  ///
  /// In en, this message translates to:
  /// **'Item count'**
  String get app_components_tabs_itemCount_tech;

  /// No description provided for @app_components_topAppBar_label.
  ///
  /// In en, this message translates to:
  /// **'Top bar'**
  String get app_components_topAppBar_label;

  /// No description provided for @app_components_topAppBar_description_text.
  ///
  /// In en, this message translates to:
  /// **'Top bar is a top-aligned component that displays the screen title and provides access to key actions and navigation elements.'**
  String get app_components_topAppBar_description_text;

  /// No description provided for @app_components_topAppBar_centerAligned_label.
  ///
  /// In en, this message translates to:
  /// **'Center aligned'**
  String get app_components_topAppBar_centerAligned_label;

  /// No description provided for @app_components_topAppBar_mediumSize_label.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get app_components_topAppBar_mediumSize_label;

  /// No description provided for @app_components_topAppBar_navigationIcon_label.
  ///
  /// In en, this message translates to:
  /// **'Navigation icon'**
  String get app_components_topAppBar_navigationIcon_label;

  /// No description provided for @app_components_topAppBar_actionIconBadge_label.
  ///
  /// In en, this message translates to:
  /// **'Action icon badge'**
  String get app_components_topAppBar_actionIconBadge_label;

  /// No description provided for @app_components_topAppBar_actionAvatar_label.
  ///
  /// In en, this message translates to:
  /// **'Action avatar'**
  String get app_components_topAppBar_actionAvatar_label;

  /// No description provided for @app_components_topAppBar_showAvatar_label.
  ///
  /// In en, this message translates to:
  /// **'Show avatar'**
  String get app_components_topAppBar_showAvatar_label;

  /// No description provided for @app_components_topAppBar_actionAvatarMonogram_label.
  ///
  /// In en, this message translates to:
  /// **'Action avatar monogram'**
  String get app_components_topAppBar_actionAvatarMonogram_label;

  /// No description provided for @app_components_topAppBar_expandedHeight_label.
  ///
  /// In en, this message translates to:
  /// **'Expanded Height'**
  String get app_components_topAppBar_expandedHeight_label;

  /// No description provided for @app_components_topAppBar_titleMaxLines_label.
  ///
  /// In en, this message translates to:
  /// **'Title max lines'**
  String get app_components_topAppBar_titleMaxLines_label;

  /// No description provided for @app_components_topAppBar_mediumHelperTextHeight_label.
  ///
  /// In en, this message translates to:
  /// **'Specify the maximum value of the app bar height, default value 112. Note that this proposed value is set to support one line of text and you should expand it to support more.'**
  String get app_components_topAppBar_mediumHelperTextHeight_label;

  /// No description provided for @app_components_topAppBar_largeHelperTextHeight_label.
  ///
  /// In en, this message translates to:
  /// **'Specify the maximum value of the app bar height, default value 152. Note that this proposed value is set to support 2 lines of text and you should expand it to support more.'**
  String get app_components_topAppBar_largeHelperTextHeight_label;

  /// No description provided for @app_components_topAppBar_titleMaxLineHelperText_label.
  ///
  /// In en, this message translates to:
  /// **'Specify the maximum lines for the title, default value 1.'**
  String get app_components_topAppBar_titleMaxLineHelperText_label;

  /// No description provided for @app_components_topAppBar_mediumErrorMessage_label.
  ///
  /// In en, this message translates to:
  /// **'The value must be at least 112.'**
  String get app_components_topAppBar_mediumErrorMessage_label;

  /// No description provided for @app_components_topAppBar_largeErrorMessage_label.
  ///
  /// In en, this message translates to:
  /// **'The value must be at least 152.'**
  String get app_components_topAppBar_largeErrorMessage_label;

  /// No description provided for @app_components_toolbarTop_leadingActionType_label.
  ///
  /// In en, this message translates to:
  /// **'Leading action type'**
  String get app_components_toolbarTop_leadingActionType_label;

  /// No description provided for @app_components_toolbarTop_trailingActionType_label.
  ///
  /// In en, this message translates to:
  /// **'Trailing action type'**
  String get app_components_toolbarTop_trailingActionType_label;

  /// No description provided for @app_components_toolbarTop_leadingLabel_label.
  ///
  /// In en, this message translates to:
  /// **'Leading label'**
  String get app_components_toolbarTop_leadingLabel_label;

  /// No description provided for @app_components_toolbarTop_trailingLabel_label.
  ///
  /// In en, this message translates to:
  /// **'Trailing label'**
  String get app_components_toolbarTop_trailingLabel_label;

  /// No description provided for @app_components_toolbarTop_leadingActionCount_label.
  ///
  /// In en, this message translates to:
  /// **'Leading action count'**
  String get app_components_toolbarTop_leadingActionCount_label;

  /// No description provided for @app_components_toolbarTop_previousPageTitle_label.
  ///
  /// In en, this message translates to:
  /// **'Previous page title'**
  String get app_components_toolbarTop_previousPageTitle_label;

  /// No description provided for @app_components_toolbarTop_actionEnabled_label.
  ///
  /// In en, this message translates to:
  /// **'Action enabled'**
  String get app_components_toolbarTop_actionEnabled_label;

  /// No description provided for @app_components_typography_tech.
  ///
  /// In en, this message translates to:
  /// **'Typography'**
  String get app_components_typography_tech;

  /// No description provided for @app_components_typography_description_text.
  ///
  /// In en, this message translates to:
  /// **'Typography components provide a comprehensive system of text styles for creating clear hierarchies and readable interfaces.'**
  String get app_components_typography_description_text;

  /// No description provided for @app_components_typography_display_tech.
  ///
  /// In en, this message translates to:
  /// **'Display'**
  String get app_components_typography_display_tech;

  /// No description provided for @app_components_typography_display_description_text.
  ///
  /// In en, this message translates to:
  /// **'Display is a UI element that styles typography for impactful content like landing pages, marketing campaigns, and key messages.'**
  String get app_components_typography_display_description_text;

  /// No description provided for @app_components_typography_heading_tech.
  ///
  /// In en, this message translates to:
  /// **'Heading'**
  String get app_components_typography_heading_tech;

  /// No description provided for @app_components_typography_heading_description_text.
  ///
  /// In en, this message translates to:
  /// **'Heading is a UI element that styles typography to structure content and define the hierarchy of information within an interface.'**
  String get app_components_typography_heading_description_text;

  /// No description provided for @app_components_typography_body_tech.
  ///
  /// In en, this message translates to:
  /// **'Body'**
  String get app_components_typography_body_tech;

  /// No description provided for @app_components_typography_body_description_text.
  ///
  /// In en, this message translates to:
  /// **'Body is a UI element that styles typography for common text content like paragraphs, descriptions, and informational messages.'**
  String get app_components_typography_body_description_text;

  /// No description provided for @app_components_typography_label_tech.
  ///
  /// In en, this message translates to:
  /// **'Label'**
  String get app_components_typography_label_tech;

  /// No description provided for @app_components_typography_label_description_text.
  ///
  /// In en, this message translates to:
  /// **'Label is a UI element that styles typography for compact interface components such as buttons, form fields, badges, and other small elements.'**
  String get app_components_typography_label_description_text;

  /// No description provided for @app_components_typography_code_tech.
  ///
  /// In en, this message translates to:
  /// **'Code'**
  String get app_components_typography_code_tech;

  /// No description provided for @app_components_typography_code_description_text.
  ///
  /// In en, this message translates to:
  /// **'Code element is a UI element that styles typography for technical content like code snippets, commands, system values, and identifiers.'**
  String get app_components_typography_code_description_text;

  /// No description provided for @app_components_typography_heading_marker_tech.
  ///
  /// In en, this message translates to:
  /// **'Marker'**
  String get app_components_typography_heading_marker_tech;

  /// No description provided for @app_components_typography_weight_tech.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get app_components_typography_weight_tech;

  /// No description provided for @app_components_typography_annotatedTextExample_tech.
  ///
  /// In en, this message translates to:
  /// **'Annotated text example'**
  String get app_components_typography_annotatedTextExample_tech;

  /// No description provided for @app_components_typography_headingAndDisplayText_annotatedText_text.
  ///
  /// In en, this message translates to:
  /// **'Text with [color:contentBrandPrimary]'**
  String get app_components_typography_headingAndDisplayText_annotatedText_text;

  /// No description provided for @app_components_typography_bodyAndLabelText_annotatedText_text.
  ///
  /// In en, this message translates to:
  /// **'Account [successfully:contentStatusPositive] created '**
  String get app_components_typography_bodyAndLabelText_annotatedText_text;

  /// No description provided for @app_about_name_label.
  ///
  /// In en, this message translates to:
  /// **'Design System Toolbox'**
  String get app_about_name_label;

  /// No description provided for @app_about_privacyPolicy_label.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get app_about_privacyPolicy_label;

  /// No description provided for @app_about_legalInformation_label.
  ///
  /// In en, this message translates to:
  /// **'Legal information'**
  String get app_about_legalInformation_label;

  /// No description provided for @app_about_materialComponents_label.
  ///
  /// In en, this message translates to:
  /// **'Material 3 components'**
  String get app_about_materialComponents_label;

  /// No description provided for @app_about_changelog_label.
  ///
  /// In en, this message translates to:
  /// **'Changelog'**
  String get app_about_changelog_label;

  /// No description provided for @app_about_appSettings_label.
  ///
  /// In en, this message translates to:
  /// **'Open the app settings'**
  String get app_about_appSettings_label;

  /// No description provided for @app_about_details_themeCoreVersion.
  ///
  /// In en, this message translates to:
  /// **'Ouds core tokens library version:'**
  String get app_about_details_themeCoreVersion;

  /// No description provided for @app_about_details_themeOrangeCoreVersion.
  ///
  /// In en, this message translates to:
  /// **'Orange core tokens library version:'**
  String get app_about_details_themeOrangeCoreVersion;

  /// No description provided for @app_about_details_themeOrangeBrandVersion.
  ///
  /// In en, this message translates to:
  /// **'Orange brand tokens library version:'**
  String get app_about_details_themeOrangeBrandVersion;

  /// No description provided for @app_about_details_themeOrangeCompactBrandVersion.
  ///
  /// In en, this message translates to:
  /// **'Orange compact brand tokens library version:'**
  String get app_about_details_themeOrangeCompactBrandVersion;

  /// No description provided for @app_about_details_themeSoshCoreVersion.
  ///
  /// In en, this message translates to:
  /// **'Sosh core tokens library version:'**
  String get app_about_details_themeSoshCoreVersion;

  /// No description provided for @app_about_details_themeSoshBrandVersion.
  ///
  /// In en, this message translates to:
  /// **'Sosh brand tokens library version:'**
  String get app_about_details_themeSoshBrandVersion;

  /// No description provided for @app_about_details_themeWireframeCoreVersion.
  ///
  /// In en, this message translates to:
  /// **'Wireframe core tokens library version:'**
  String get app_about_details_themeWireframeCoreVersion;

  /// No description provided for @app_about_details_themeWireframeBrandVersion.
  ///
  /// In en, this message translates to:
  /// **'Wireframe brand tokens library version:'**
  String get app_about_details_themeWireframeBrandVersion;

  /// No description provided for @app_about_details_androidCoreVersion.
  ///
  /// In en, this message translates to:
  /// **'Android core tokens library version:'**
  String get app_about_details_androidCoreVersion;

  /// No description provided for @app_about_details_androidSystemVersion.
  ///
  /// In en, this message translates to:
  /// **'Android system tokens library version:'**
  String get app_about_details_androidSystemVersion;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
    case 'fr':
      return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
