/// @nodoc
library;

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'ouds_flutter_app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get app_name => 'DesignToolbox';

  @override
  String get app_common_back_a11y => 'Retour';

  @override
  String get app_common_copyCode_a11y => 'Copier le code';

  @override
  String get app_common_selected_a11y => 'Sélectionné';

  @override
  String get app_common_unselected_a11y => 'Non sélectionné';

  @override
  String get app_common_codeCopied_text => 'Code copié dans le presse-papiers';

  @override
  String get app_common_collapsed_a11y => 'Replié';

  @override
  String get app_common_expanded_a11y => 'Déplié';

  @override
  String get app_common_customize_label => 'Personnaliser';

  @override
  String get app_common_enabled_label => 'Enabled';

  @override
  String get app_common_customizeChipList_a11y => 'Liste de puces';

  @override
  String get app_common_customizeChipsHint_a11y =>
      'Veuillez sélectionner une puce en naviguant parmi les options';

  @override
  String get app_common_selected_tech => 'Selected';

  @override
  String get app_topBar_theme_button_a11y => 'Changer le thème';

  @override
  String get app_topBar_themeSettings_button_a11y =>
      'Changer les réglages du thème';

  @override
  String get app_topBar_darkMode_button_a11y => 'Appliquer le mode sombre';

  @override
  String get app_topBar_lightMode_button_a11y => 'Appliquer le mode clair';

  @override
  String get app_topBar_systemMode_button_a11y => 'Appliquer le mode système';

  @override
  String get app_bottomBar_tokens_label => 'Tokens';

  @override
  String get app_bottomBar_components_label => 'Composants';

  @override
  String get app_bottomBar_about_label => 'À propos';

  @override
  String get app_themeDialog_label => 'Changer le thème';

  @override
  String get app_themeSettingsDialog_apply_label => 'Appliquer';

  @override
  String get app_themeSettingsDialog_cancel_label => 'Annuler';

  @override
  String get app_themeSettingsDialog_label => 'Changer les réglages du thème';

  @override
  String get app_themeSettingsDialog_roundedCornerButtons_label =>
      'Buttons avec coins arrondis';

  @override
  String get app_themeSettingsDialog_roundedCornerTextInputs_label =>
      'Text Inputs avec coins arrondis';

  @override
  String get app_themeSettingsDialog_roundedCornerAlertMessage_label =>
      'Message d’alerte à coins arrondis';

  @override
  String get app_themeSettingsDialog_roundedCornerCardItems_label =>
      'Éléments de card à coins arrondis';

  @override
  String get app_themeSettingsDialog_roundedCornerCards_label =>
      'Cartes à coins arrondis';

  @override
  String get app_themeSettingsDialog_roundedCornerProgressIndicators_label =>
      'Progress indicators avec coins arrondis';

  @override
  String get app_tokens_viewCodeExample_label =>
      'Voir l\'exemple de code du token';

  @override
  String get app_tokens_color_label => 'Color';

  @override
  String get app_tokens_color_description_text =>
      'La couleur renforce notre identité de marque et garantit une expérience utilisateur cohérente sur tous nos produits. Les tokens sémantiques décrits ici sont ceux à utiliser lors du développement d\'une application mobile.';

  @override
  String get app_tokens_color_action_label => 'Action';

  @override
  String get app_tokens_color_always_label => 'Always';

  @override
  String get app_tokens_color_background_label => 'Background';

  @override
  String get app_tokens_color_border_label => 'Border';

  @override
  String get app_tokens_color_brand_label => 'Brand';

  @override
  String get app_tokens_color_content_label => 'Content';

  @override
  String get app_tokens_color_overlay_label => 'Overlay';

  @override
  String get app_tokens_color_repository_label => 'Repository';

  @override
  String get app_tokens_color_surface_label => 'Surface';

  @override
  String get app_tokens_elevation_label => 'Elevation';

  @override
  String get app_tokens_elevation_description_text =>
      'L\'élévation est utilisée pour donner une impression de distance entre les surfaces, ajoutant ainsi de la profondeur à nos designs.';

  @override
  String get app_tokens_opacity_label => 'Opacity';

  @override
  String get app_tokens_opacity_description_text =>
      'L\'opacité peut aider à distinguer les éléments en premier plan de ceux en arrière-plan, rendant le contenu plus lisible et les actions importantes plus visibles.';

  @override
  String get app_tokens_typography_label => 'Typography';

  @override
  String get app_tokens_typography_description_text =>
      'La typographie est notre système de polices et de styles de texte. Elle améliore la communication et renforce l\'identité de la marque.';

  @override
  String app_tokens_typography_family_tech(String family) {
    return 'Family: ($family)';
  }

  @override
  String app_tokens_typography_size_tech(String size) {
    return 'Size: ($size)';
  }

  @override
  String app_tokens_typography_weight_tech(String weight) {
    return 'Weight: ($weight)';
  }

  @override
  String app_tokens_typography_letterSpacing_tech(String letterSpacing) {
    return 'Letter spacing: ($letterSpacing)';
  }

  @override
  String app_tokens_typography_lineHeight_tech(String lineHeight) {
    return 'Line height: ($lineHeight)';
  }

  @override
  String get app_tokens_border_label => 'Border';

  @override
  String get app_tokens_border_description_text =>
      'Les bordures servent à définir la couleur des traits dans les composants, ainsi que la couleur des lignes de séparation des composants tels que les tableaux.';

  @override
  String get app_tokens_border_width_label => 'Width';

  @override
  String get app_tokens_border_radius_label => 'Radius';

  @override
  String get app_tokens_border_style_label => 'Style';

  @override
  String get app_components_maturity_draft_label => 'Draft';

  @override
  String get app_components_maturity_wip_label => 'WIP';

  @override
  String get app_components_maturity_draft_description =>
      'This component is available for use, but its design is not yet finalized.';

  @override
  String get app_components_maturity_wip_description =>
      'This component can be used with limited functionality and no breaking change, as its development is not yet complete.';

  @override
  String get app_components_common_color_label => 'Color';

  @override
  String get app_components_common_error_label => 'Error';

  @override
  String get app_components_common_error_message => 'Error message';

  @override
  String get app_components_common_layout_label => 'Layout';

  @override
  String get app_components_common_textOnlyLayout_label => 'Text only';

  @override
  String get app_components_common_iconAndTextLayout_label => 'Text + Icon';

  @override
  String get app_components_common_label_label => 'Label';

  @override
  String get app_components_common_onColoredBackground_label =>
      'On colored background';

  @override
  String get app_components_common_status_label => 'Status';

  @override
  String get app_components_common_size_label => 'Size';

  @override
  String get app_components_common_density_label => 'Density';

  @override
  String get app_components_common_textAndLoaderLayout_label => 'Text + Loader';

  @override
  String get app_components_common_roundedCorner_label => 'Rounded Corner';

  @override
  String get app_components_common_loader_label => 'Loader';

  @override
  String get app_components_common_iconOnlyLayout_label => 'Icon only';

  @override
  String get app_components_common_icon_a11y => 'Icon';

  @override
  String get app_components_common_readOnly_label => 'Read only';

  @override
  String get app_components_common_outlined_label => 'Outlined';

  @override
  String get app_components_common_placeholder_label => 'Placeholder';

  @override
  String get app_components_common_helperText_label => 'Helper text';

  @override
  String get app_components_common_annotatedText_tech =>
      'Annotated example text';

  @override
  String get app_components_common_appearance_label => 'Appearance';

  @override
  String get app_components_common_version_label => 'Component design version:';

  @override
  String get app_components_common_textInputClearIcon_a11y => 'Clear value';

  @override
  String get app_components_common_constrainedMaxWidth_label =>
      'Constrained max width';

  @override
  String get app_components_common_none_label => 'None';

  @override
  String get app_components_common_dot_label => 'Dot';

  @override
  String get app_components_common_style_label => 'Style';

  @override
  String get app_components_common_title_label => 'Title';

  @override
  String get app_components_common_smallSize_label => 'Small';

  @override
  String get app_components_common_largeSize_label => 'Large';

  @override
  String get app_components_common_action_a11y => 'Action';

  @override
  String get app_components_common_trailingActionCount_label =>
      'Trailing action count';

  @override
  String get app_components_common_description_tech => 'Description';

  @override
  String get app_components_common_edgeToEdge_tech => 'Edge to edge';

  @override
  String get app_components_common_type_tech => 'Type';

  @override
  String get app_components_common_icon_tech => 'Icon';

  @override
  String get app_components_common_tinted_tech => 'Tinted';

  @override
  String get app_components_common_untinted_tech => 'Untinted';

  @override
  String get app_components_common_skeleton_tech => 'Skeleton';

  @override
  String get app_components_common_content_tech => 'Content';

  @override
  String get app_components_alert_tech => 'Alert';

  @override
  String get app_components_alert_description_text =>
      'Les composants d\'alerte sont des éléments d\'interface utilisateur qui affichent des informations, des retours système ou des changements d\'état.';

  @override
  String get app_components_alert_alertMessage_tech => 'Alert message';

  @override
  String get app_components_alert_alertMessage_description_text =>
      'Un Alert message (ou message d\'alerte) est un élément d\'interface utilisateur qui affiche des informations système, des changements d\'état ou une action requise; le tout grâce à une communication détaillée, visible, persistante et exploitable.';

  @override
  String get app_components_alert_alertMessage_closeButton_tech =>
      'Close button';

  @override
  String get app_components_alert_alertMessage_statusIcon_tech => 'Status icon';

  @override
  String get app_components_alert_alertMessage_actionLink_tech => 'Action';

  @override
  String get app_components_alert_alertMessage_actionLayout_tech =>
      'Action layout';

  @override
  String get app_components_alert_alertMessage_bulletList_tech => 'Bullet list';

  @override
  String app_components_alert_alertMessage_bullet_tech(int bulletNumber) {
    return 'Bullet $bulletNumber';
  }

  @override
  String get app_components_alert_inlineAlert_tech => 'Inline alert';

  @override
  String get app_components_alert_inlineAlert_description_text =>
      'Une Inline alert est un élément d\'interface utilisateur léger, placé dans le flux de contenu, qui affiche des informations, des commentaires système et des changements d\'état au moyen d\'une communication courte, visible, persistante et non exploitable.';

  @override
  String get app_components_card_tech => 'Card';

  @override
  String get app_components_card_description_text =>
      'Les cartes regroupent des contenus liés dans une surface délimitée. Choisissez une carte de contenu pour des actions indépendantes ou une carte action lorsque toute la surface représente une seule action.';

  @override
  String get app_components_card_contentCard_tech => 'Content card';

  @override
  String get app_components_card_actionCard_tech => 'Action card';

  @override
  String get app_components_card_contentCard_description_text =>
      'Un card (ou une carte) est un élément d’interface semblable à une surface. Il regroupe des informations liées au sein d’une surface non interactive unique, qui peut contenir des éléments interactifs indépendants.';

  @override
  String get app_components_card_actionCard_description_text =>
      'Un action card (ou une carte d’action) est un élément d’interface semblable à une surface. Il regroupe des informations liées au sein d’une surface interactive et permet à l’utilisateur d’effectuer une action principale ou d’accéder à une destination.';

  @override
  String get app_components_card_actionCard_semantics_a11y =>
      'Commander Samsung Galaxy S26 FE EE';

  @override
  String get app_components_card_button => 'Order';

  @override
  String get app_components_card_contentExampleTagLabel_label => 'New';

  @override
  String get app_components_card_contentExampleTitle_tech => 'Samsung';

  @override
  String get app_components_card_contentExampleSubtitle_tech =>
      'Galaxy S26 FE EE';

  @override
  String get app_components_card_backgroundColor_tech => 'Background';

  @override
  String get app_components_card_onBackgroundColor_tech => 'Card on background';

  @override
  String get app_components_card_alternativeBackground_tech =>
      'Alternative background';

  @override
  String get app_components_card_loading_tech => 'Loading';

  @override
  String get app_components_card_style_filled_tech => 'Filled';

  @override
  String get app_components_card_style_outlined_tech => 'Outlined';

  @override
  String get app_components_card_style_elevated_tech => 'Elevated';

  @override
  String get app_components_card_content_exemple_tech => 'Content example';

  @override
  String get app_components_bottomSheet_tech => 'Bottom sheet';

  @override
  String get app_components_bottomSheet_description_text =>
      'Les bottom sheets affichent du contenu secondaire ancré en bas de l\'écran.';

  @override
  String get app_components_bottomSheet_sheetContent_text =>
      'Contenu de la bottom sheet.\n\nLorem ipsum dolor sit amet, consectetur adipiscing elit. Donec bibendum erat vel lectus bibendum ultricies. Fusce non vestibulum nibh, sed fermentum purus. Quisque at dui ipsum. Sed maximus nibh vel vestibulum aliquam. Donec porta quam blandit elit ultrices, eget rhoncus mauris faucibus. Duis a elit sit amet tellus aliquam pellentesque. Sed in felis quis ex lacinia suscipit. Vestibulum vel tempus ante, sit amet viverra sem. Proin venenatis urna sit amet tristique consequat. Phasellus ultricies odio non risus vulputate, vel pulvinar sapien pretium. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Proin suscipit purus augue, aliquet finibus libero malesuada eu. Nulla non magna mi.';

  @override
  String get app_components_bottomSheet_standardBottomSheet_tech =>
      'Standard bottom sheet';

  @override
  String get app_components_bottomSheet_standardBottomSheet_description_text =>
      'Les bottom sheets standards coexistent avec le contenu de l\'écran principal, permettant aux utilisateurs d\'interagir simultanément avec les deux.';

  @override
  String
  get app_components_bottomSheet_standardBottomSheet_sheetPeekHeight_tech =>
      'Sheet peek height';

  @override
  String
  get app_components_bottomSheet_standardBottomSheet_sheetPeekHeightSuffix_tech =>
      'dp';

  @override
  String
  get app_components_bottomSheet_standardBottomSheet_sheetDragHandle_tech =>
      'Sheet drag handle';

  @override
  String
  get app_components_bottomSheet_standardBottomSheet_sheetSwipeEnabled_tech =>
      'Sheet swipe enabled';

  @override
  String get app_components_bottomSheet_standardBottomSheet_sheetValue_tech =>
      'Sheet value';

  @override
  String get app_components_bottomSheet_standardBottomSheet_collapse_label =>
      'Replier';

  @override
  String get app_components_bottomSheet_modalBottomSheet_tech =>
      'Modal bottom sheet';

  @override
  String get app_components_bottomSheet_modalBottomSheet_description_text =>
      'La bottom sheet modale affiche un contenu qui bloque temporairement toute interaction avec l\'écran principal.';

  @override
  String get app_components_bottomSheet_modalBottomSheet_dragHandle_tech =>
      'Drag handle';

  @override
  String
  get app_components_bottomSheet_modalBottomSheet_sheetGestureEnabled_tech =>
      'Sheet gestures enabled';

  @override
  String get app_components_bottomSheet_modalBottomSheet_showButton_label =>
      'Show bottom sheet';

  @override
  String get app_components_bottomSheet_modalBottomSheet_close_label =>
      'Fermer';

  @override
  String get app_components_button_label => 'Button';

  @override
  String get app_components_button_description_text =>
      'Un Button (ou bouton) est un élément d\'interface utilisateur qui déclenche une action ou un événement, et sert à lancer des tâches ou à confirmer une action.';

  @override
  String get app_components_button_fullWidth_label => 'Full width';

  @override
  String get app_components_button_navigationButton_tech => 'Navigation button';

  @override
  String get app_components_button_navigationButton_description_text =>
      'Un Navigation bouton (ou button de navigation) est un élément d’interface utilisateur qui permet de naviguer entre différentes pages au sein d’une interface multipage. Le Navigation button est généralement organisé dans une séquence afin d’indiquer la position actuelle de l’utilisateur et de fournir des contrôles permettant d’accéder à la page précédente, suivante ou à des pages spécifiques.';

  @override
  String get app_components_button_navigationButton_chevron_tech => 'Chevron';

  @override
  String get app_components_button_navigationButton_chevron_next_a11y =>
      'Page suivante';

  @override
  String get app_components_button_navigationButton_chevron_previous_a11y =>
      'Page précédente';

  @override
  String get app_components_checkbox_label => 'Checkbox';

  @override
  String get app_components_checkbox_description_text =>
      'Une Checkbox (ou case à cocher) est un élément d\'interface utilisateur qui permet de sélectionner plusieurs options parmi un ensemble de choix non exclusifs.';

  @override
  String get app_components_checkbox_checkbox_label => 'Checkbox';

  @override
  String get app_components_checkbox_checkboxItem_label => 'Checkbox item';

  @override
  String get app_components_checkbox_indeterminateCheckbox_label =>
      'Indeterminate checkbox';

  @override
  String get app_components_checkbox_indeterminateCheckboxItem_label =>
      'Indeterminate checkbox item';

  @override
  String get app_components_controlItem_icon_label => 'Icon';

  @override
  String get app_components_controlItem_divider_label => 'Divider';

  @override
  String get app_components_controlItem_reversed_label => 'Reversed';

  @override
  String get app_components_divider_label => 'Divider';

  @override
  String get app_components_divider_description_text =>
      'Un Divider (ou séparateur) est un élément d\'interface utilisateur qui permet de structurer le contenu en séparant visuellement les zones de contenu.';

  @override
  String get app_components_divider_horizontalDivider_label =>
      'Horizontal divider';

  @override
  String get app_components_divider_verticalDivider_label => 'Vertical divider';

  @override
  String get app_components_radioButton_label => 'Radio Button';

  @override
  String get app_components_radioButton_description_text =>
      'Un Radio button (ou bouton radio) est un élément d\'interface utilisateur qui permet de sélectionner une seule option parmi un ensemble de choix mutuellement exclusifs.';

  @override
  String get app_components_radioButton_radioButton_label => 'Radio button';

  @override
  String get app_components_radioButton_radioButtonItem_label =>
      'Radio Button Item';

  @override
  String get app_components_radioButton_radioButtonItem_extraLabel_label =>
      'Extra label';

  @override
  String get app_components_skeleton_label => 'Skeleton';

  @override
  String get app_components_skeleton_description_text =>
      'Un Skeleton (ou squelette) est un élément d\'interface utilisateur qui affiche une forme animée servant de repère visuel pendant le chargement du contenu.';

  @override
  String get app_components_skeleton_animated_tech => 'Animated';

  @override
  String get app_components_skeleton_hasSecurityMargin_tech =>
      'Security Margin';

  @override
  String get app_components_switch_label => 'Switch';

  @override
  String get app_components_switch_switch_label => 'Switch';

  @override
  String get app_components_switch_description_text =>
      'Un Switch (ou interrupteur) est un élément d\'interface utilisateur qui permet de basculer entre deux états, généralement « Marche » et « Arrêt », et qui sert à activer ou désactiver des fonctionnalités, des options ou des paramètres.';

  @override
  String get app_components_switch_switchItem_label => 'Switch item';

  @override
  String get app_components_switch_switch_a11y =>
      'Description du contenu de l\'interrupteur';

  @override
  String get app_components_badge_label => 'Badge';

  @override
  String get app_components_badge_description_text =>
      'Un Badge est un élément d\'interface utilisateur qui met en évidence les notifications système, l\'état ou la catégorisation d\'une information, uniquement par le biais de la couleur.';

  @override
  String get app_components_badge_standardType_label => 'Standard';

  @override
  String get app_components_badge_countType_label => 'Count';

  @override
  String get app_components_badge_iconType_label => 'Icon';

  @override
  String get app_components_badge_count_label => 'Count';

  @override
  String get app_components_badge_notification_label_a11y => 'Notification';

  @override
  String get app_components_badge_success_label_a11y => 'Succès';

  @override
  String get app_components_badge_important_label_a11y => 'Important';

  @override
  String get app_components_badge_info_label_a11y => 'Information';

  @override
  String get app_components_badge_warning_label_a11y => 'Avertissement';

  @override
  String get app_components_badge_negative_label_a11y => 'Erreur';

  @override
  String get app_components_chip_label => 'Chip';

  @override
  String get app_components_chip_description_text =>
      'Un Chip aide les utilisateurs à saisir des informations, faire des sélections, filtrer du contenu ou déclencher des actions.';

  @override
  String get app_components_suggestionChip_label => 'Suggestion Chip';

  @override
  String get app_components_chip_suggestionChip_description_text =>
      'Un suggestion chip est un petit élément d\'interface utilisé pour présenter des options recommandées ou prédictives basées sur la saisie ou le contexte de l\'utilisateur. Souvent trouvée dans les barres de recherche, formulaires ou interfaces de messagerie, elle aide l\'utilisateur à sélectionner rapidement parmi des suggestions pertinentes. Elle n\'est généralement pas sélectionnée par défaut et peut être tapée ou cliquée pour appliquer la suggestion, simplifiant la saisie et améliorant l\'utilisabilité.';

  @override
  String get app_components_filterChip_label => 'Filter Chip';

  @override
  String get app_components_chip_filterChip_description_text =>
      'Un filter chip est un petit élément d\'interface utilisé dans un système de conception pour représenter une option de filtre qui peut être sélectionnée ou désélectionnée par l\'utilisateur. Elle permet de préciser le contenu ou les données en appliquant un ou plusieurs filtres de manière visuelle et interactive.';

  @override
  String get app_components_tag_label => 'Tag';

  @override
  String get app_components_tag_tag_label => 'Tag';

  @override
  String get app_components_tag_description_text =>
      'Un Tag (ou étiquette) est un élément d\'interface utilisateur qui affiche de courtes informations telles qu\'un libellé, un mot-clé ou une catégorie.';

  @override
  String get app_components_tag_inputTag_label => 'Input tag';

  @override
  String get app_components_inputTag_description_text =>
      'Un Input Tag (ou étiquette de saisie) est un élément d\'interface utilisateur qui permettant de saisir plusieurs valeurs, chacune étant représentée par une étiquette. Lorsque l\'utilisateur saisit et valide des valeurs (généralement en appuyant sur Entrée, virgule ou tabulation), chaque valeur est transformée en une étiquette. Le champ de saisie est souvent utilisé pour ajouter des libellés, des catégories ou des participants.';

  @override
  String get app_components_tag_textAndBulletLayout_label => 'Text + Bullet';

  @override
  String get app_components_textInput_label => 'Text input';

  @override
  String get app_components_textInput_description_text =>
      'Un Text input (ou champ de saisie de texte) est un élément d\'interface utilisateur qui permet de saisir, de modifier ou de sélectionner une seule ligne de données textuelles, telles que des noms, des adresses électroniques ou des requêtes de recherche.';

  @override
  String get app_components_textInput_leadingIcon_label => 'Leading icon';

  @override
  String get app_components_textInput_trailingAction_label => 'Trailing action';

  @override
  String get app_components_textInput_prefix_label => 'Prefix';

  @override
  String get app_components_textInput_suffix_label => 'Suffix';

  @override
  String get app_components_textInput_error_label =>
      'This field can’t be empty.';

  @override
  String get app_components_textInput_trailingAction_a11y =>
      'Description du contenu de l\'action de fin';

  @override
  String get app_components_textInput_helperLink_label => 'Helper link';

  @override
  String get app_components_textInputHelperText_label => 'Helper Text';

  @override
  String get app_components_phoneNumberInput_label => 'Phone number input';

  @override
  String get app_components_phoneNumberInput_description_text =>
      'Un Phone Number (ou champ de saisie de numéro de téléphone) est un élément d’interface utilisateur qui permet de saisir et de valider des numéros de téléphone au format international.';

  @override
  String get app_components_phoneNumberInput_country_selector_label =>
      'Country selector';

  @override
  String get app_components_phoneNumberInput_prefix_label => 'Prefix';

  @override
  String get app_components_phoneNumberInput_error_label =>
      'The phone number can\'t be empty.';

  @override
  String get app_components_link_tech => 'Link';

  @override
  String get app_components_link_description_text =>
      'Un Link (ou lien) est un élément d\'interface utilisateur qui permet de naviguer d\'un emplacement à un autre, que ce soit au sein de la même page, entre différentes pages de la même ressource ou vers une ressource externe.';

  @override
  String get app_components_link_previousLayout_tech => 'Previous';

  @override
  String get app_components_link_nextLayout_tech => 'Next';

  @override
  String get app_components_link_externalLayout_tech => 'External';

  @override
  String get app_components_listItem_tech => 'List item';

  @override
  String get app_components_listItem_label => 'Label';

  @override
  String get app_components_listItem_description => 'Description';

  @override
  String get app_components_listItem_description_text =>
      'L\'élément de liste est un composant d\'interface utilisateur qui affiche une unité d\'information dans une ligne interactive ou non interactive, au sein d\'une liste structurée.\n L\'élément de carte est un composant d\'interface utilisateur qui affiche une unité d\'information dans une carte interactive ou non interactive, au sein d\'une disposition en cartes ou de manière indépendante.';

  @override
  String get app_components_listItem_listItem_tech => 'List item';

  @override
  String get app_components_listItem_smallListItem_tech => 'Small list item';

  @override
  String get app_components_listItem_cardItem_tech => 'Card item';

  @override
  String get app_components_listItem_cardItem_decoration_tech => 'Decoration';

  @override
  String get app_components_listItem_smallCardItem_tech => 'Small card item';

  @override
  String get app_components_listItem_clickable_tech => 'Clickable';

  @override
  String get app_components_listItem_indicator_tech => 'Indicator';

  @override
  String get app_components_listItem_verticalAlignment_tech =>
      'Vertical alignment';

  @override
  String get app_components_listItem_static_description_text =>
      'L\'élément de liste statique est un composant d\'interface utilisateur qui affiche une unité d\'information dans une ligne horizontale non interactive au sein d\'une liste structurée, et ne permet pas de naviguer, de déclencher des actions ou d\'avoir des états interactifs.';

  @override
  String get app_components_listItem_navigation_tech => 'Navigation';

  @override
  String get app_components_listItem_overline_tech => 'Overline';

  @override
  String get app_components_listItem_extraLabel_tech => 'Extra label';

  @override
  String get app_components_listItem_affordance_tech => 'Affordance';

  @override
  String get app_components_listItem_alignment_tech => 'Alignment';

  @override
  String get app_components_listItem_imageSize_tech => 'Image size';

  @override
  String get app_components_listItem_imageRatio_tech => 'Image ratio';

  @override
  String get app_components_listItem_imageFormat_tech => 'Image format';

  @override
  String get app_components_listItem_statusIcon_tech => 'Status icon';

  @override
  String get app_components_listItem_avatarBadge_label => 'Badge sur l\'avatar';

  @override
  String get app_components_listItem_avatarSize_tech => 'Avatar size';

  @override
  String get app_components_listItem_avatarType_tech => 'Avatar type';

  @override
  String get app_components_listItem_background_tech => 'Background';

  @override
  String get app_components_listItem_belowTextContent_tech =>
      'Below text content';

  @override
  String get app_components_listItem_boldLabel_tech => 'Bold label';

  @override
  String get app_components_listItem_coloredTextsExample_tech =>
      'Colored texts exemple';

  @override
  String get app_components_listItem_coloredTextsExample_description_tech =>
      'The colors have been set to test all available options. Users can apply them to any text label.';

  @override
  String get app_components_listItem_richTextApi_tech =>
      'The Ouds Api Allows the use Rich Text mode .';

  @override
  String get app_components_listItem_labelContent_tech => 'Label content';

  @override
  String get app_components_listItem_contentExampleAlert_label =>
      'Exemple de contenu';

  @override
  String get app_components_listItem_contentExampleAlert_description =>
      'Utilisez Content pour un contenu personnalisé qui ne peut pas être représenté par un autre élément existant.\nContent offre de la flexibilité pour des besoins produit spécifiques, mais il doit rester une exception et non la solution par défaut.';

  @override
  String get app_components_listItem_bottomContent_tech => 'Bottom content';

  @override
  String get app_components_listItem_cardType_tech => 'Card Item';

  @override
  String get app_components_listItem_itemType_tech => 'List item';

  @override
  String get app_components_listItem_iconType_tech => 'Icon type';

  @override
  String get app_components_listItem_iconSize_tech => 'Icon size';

  @override
  String get app_components_listItem_iconTint_tech => 'Icon tint';

  @override
  String get app_components_listItem_indicatorType_tech => 'Indicator Type';

  @override
  String get app_components_listItem_icon_a11y => 'Description de l\'icône';

  @override
  String get app_components_listItem_image_a11y => 'Description de l\'image';

  @override
  String get app_components_listItem_iconBadge_label => 'Badge sur l\'icône';

  @override
  String get app_components_listItem_leading_tech => 'Leading';

  @override
  String get app_components_listItem_roundedCornerImage_tech =>
      'Rounded corner image';

  @override
  String get app_components_listItem_roundedMedia_tech => 'Rounded media';

  @override
  String get app_components_listItem_slot_tech => 'Slot';

  @override
  String get app_components_listItem_trailing_tech => 'Trailing';

  @override
  String get app_components_listItem_trailingText_tech => 'Text';

  @override
  String get app_components_listItem_trailingTextLabel_tech => 'Text label';

  @override
  String get app_components_listItem_trailingTextStyle_tech => 'Text style';

  @override
  String get app_components_listItem_trailingTextExtraLabel_tech =>
      'Text extra label';

  @override
  String get app_components_listItem_trailing_textType_tech =>
      'Trailing text type';

  @override
  String get app_components_listItem_contentConfiguration_label => 'Contenu';

  @override
  String get app_components_listItem_globalConfiguration_label => 'Global';

  @override
  String get app_components_listItem_labelsConfiguration_label => 'Étiquettes';

  @override
  String get app_components_listItem_section_general_label => 'General';

  @override
  String get app_components_listItem_section_texts_label => 'Texts';

  @override
  String get app_components_listItem_cardItem_description_text =>
      'L\'élément de carte statique est un composant d\'interface utilisateur qui affiche une unité d\'information dans une carte autonome et non interactive, qui ne permet pas de naviguer, de déclencher des actions ou d\'avoir des états interactifs.';

  @override
  String get app_components_listItem_smallCardItem_description_text =>
      'Une variante carte compacte de l\'élément de liste pour les résumés en lecture seule.';

  @override
  String get app_components_listItem_smallListItem_description_text =>
      'Un élément de liste compact pour les présentations de contenu réduites.';

  @override
  String get app_components_passwordInput_label => 'Password input';

  @override
  String get app_components_passwordInput_description_text =>
      'Un Password input (ou champ de saisie de mot de passe) est un élément d\'interface utilisateur qui permet de capturer de manière sécurisée et confidentielle le mot de passe d\'un utilisateur.';

  @override
  String get app_components_passwordInput_error_label =>
      'Your password can\'t be empty';

  @override
  String get app_components_pinCodeInput_label => 'Pin code input';

  @override
  String get app_components_pinCodeInput_length_label => 'Length';

  @override
  String get app_components_pinCodeInput_description_text =>
      'Un PIN code input (ou champ de saisie de code PIN) est un élément d\'interface utilisateur qui permet de capturer des codes numériques courts et de longueur fixe, généralement à des fins d\'authentification ou de confirmation, tels qu\'un numéro d\'identification personnel (PIN) à quatre, six ou huit chiffres.';

  @override
  String get app_components_pinCodeInput_helperText_description_text_4 =>
      'Enter the **4-digit code** sent to your phone.';

  @override
  String get app_components_pinCodeInput_helperText_description_text_6 =>
      'Enter the **6-digit code** sent to your phone.';

  @override
  String get app_components_pinCodeInput_helperText_description_text_8 =>
      'Enter the **8-digit code** sent to your phone.';

  @override
  String get app_components_pinCodeInput_error_label =>
      'Please enter the verification code.';

  @override
  String get app_components_pinCodeInput_verification_error_label =>
      'Verification failed. Check and enter the correct code.';

  @override
  String get app_components_pinCodeInput_hidden_character_tech =>
      'Hidden character';

  @override
  String get app_components_pinCodeInput_keyboardType_label => 'Keyboard type';

  @override
  String get app_components_pinCodeInput_keyboardType_numeric_label =>
      'Numeric';

  @override
  String get app_components_pinCodeInput_keyboardType_alphanumeric_label =>
      'Alphanumeric';

  @override
  String get app_components_progressIndicator_tech => 'Progress indicator';

  @override
  String get app_components_progressIndicator_description_text =>
      'Un Progress indicator affiche l\'avancement d\'une tâche et fournit un retour visuel. Il peut afficher une valeur précise (déterminée) ou simplement indiquer qu\'une action est en cours (indéterminée).';

  @override
  String get app_components_progressIndicator_circularProgressIndicator_tech =>
      'Circular progress indicator';

  @override
  String
  get app_components_progressIndicator_circularProgressIndicator_description_text =>
      'Un Circular progress indicator permet de visualiser la progression d\'une tâche à l\'aide d\'un cercle. Il est particulièrement utile lorsque la concentration visuelle est nécessaire ou lorsque l\'espace est limité.';

  @override
  String get app_components_progressIndicator_animated_tech => 'Animated';

  @override
  String get app_components_progressIndicator_determinate_tech => 'Determinate';

  @override
  String get app_components_progressIndicator_indeterminate_tech =>
      'Indeterminate';

  @override
  String get app_components_progressIndicator_progress_tech => 'Progress';

  @override
  String get app_components_progressIndicator_track_tech => 'Track';

  @override
  String get app_components_progressIndicator_gapSize_tech => 'Gap size';

  @override
  String get app_components_progressIndicator_progress_helper_label =>
      'Saisissez une valeur comprise entre 0 et 100';

  @override
  String get app_components_progressIndicator_linearProgressIndicator_tech =>
      'Linear progress indicator';

  @override
  String
  get app_components_progressIndicator_linearProgressIndicator_description_text =>
      'Un Linear progress indicator affiche l\'avancement d\'une tâche à l\'aide d\'une ligne horizontale. Il est particulièrement adapté à une utilisation dans les mises en page pour visualiser la progression.';

  @override
  String
  get app_components_progressIndicator_linearProgressIndicator_stopIndicator_tech =>
      'Stop indicator';

  @override
  String get app_components_progressIndicator_helperTextAlignment_tech =>
      'Label alignment';

  @override
  String
  get app_components_progressIndicator_helperTextProgressAlignment_tech =>
      'Progress alignment';

  @override
  String get app_components_progressIndicator_helperTextPercentage_tech =>
      'Helper text progress';

  @override
  String get app_components_progressIndicator_helperTextLabel_tech =>
      'Helper text label';

  @override
  String get app_components_progressIndicator_progress_a11y =>
      'Téléchargement du fichier';

  @override
  String get app_components_navigationBar_label => 'Bottom Bar';

  @override
  String get app_components_navigationBar_description_text =>
      'Une Bottom bar (ou barre inférieure) permet d\'accéder aux principales destinations d\'une application grâce à 3 à 5 onglets permanents. Chaque destination est représentée par une icône et, éventuellement, par un libellé textuel.';

  @override
  String get app_components_navigationBar_itemCount_label => 'Item count';

  @override
  String get app_components_navigationBar_lastItemBadge_label =>
      'Last item badge';

  @override
  String app_components_navigationBar_badge_count_a11y(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notifications non lues',
      one: '1 notification non lue',
    );
    return '$_temp0';
  }

  @override
  String get app_components_navigationBar_badge_dot_a11y =>
      'Notification non lue';

  @override
  String get app_components_tabs_tech => 'Onglets';

  @override
  String get app_components_tabs_description_text =>
      'Les onglets permettent de naviguer entre différentes sections au sein d\'un même écran. Choisissez la variante sous forme de ligne ou contenue.';

  @override
  String get app_components_tabs_lineTabs_tech => 'Line Tabs';

  @override
  String get app_components_tabs_lineTabs_description_text =>
      'Line tabs are UI elements with an underline style that let users switch between related views or sections within a page, product, or app.';

  @override
  String get app_components_tabs_containedTabs_tech => 'Contained Tabs';

  @override
  String get app_components_tabs_containedTabs_description_text =>
      'Contained tabs is UI a element with a contained style that let users switch between related views or sections within a defined container or content area.';

  @override
  String get app_components_tabs_gridMargin_label => 'Marge de grille';

  @override
  String get app_components_tabs_dividerFullWidth_label =>
      'Pleine largeur du séparateur';

  @override
  String get app_components_tabs_labelStrong_tech => 'Label strong';

  @override
  String get app_components_tabs_itemCount_tech => 'Item count';

  @override
  String get app_components_topAppBar_label => 'Top bar';

  @override
  String get app_components_topAppBar_description_text =>
      'L\'app bar (ou barre d\'application) est un composant situé en haut de l\'ecran qui affiche le titre et donne accès aux actions principales et aux éléments de navigation.';

  @override
  String get app_components_topAppBar_centerAligned_label => 'Center aligned';

  @override
  String get app_components_topAppBar_mediumSize_label => 'Medium';

  @override
  String get app_components_topAppBar_navigationIcon_label => 'Navigation icon';

  @override
  String get app_components_topAppBar_actionIconBadge_label =>
      'Action icon badge';

  @override
  String get app_components_topAppBar_actionAvatar_label => 'Action avatar';

  @override
  String get app_components_topAppBar_showAvatar_label => 'Show avatar';

  @override
  String get app_components_topAppBar_actionAvatarMonogram_label =>
      'Action avatar monogram';

  @override
  String get app_components_topAppBar_expandedHeight_label => 'Expanded Height';

  @override
  String get app_components_topAppBar_titleMaxLines_label => 'Title max lines';

  @override
  String get app_components_topAppBar_mediumHelperTextHeight_label =>
      'Specify the maximum value of the app bar height, default value 112. Note that this proposed value is set to support one line of text and you should expand it to support more.';

  @override
  String get app_components_topAppBar_largeHelperTextHeight_label =>
      'Specify the maximum value of the app bar height, default value 152. Note that this proposed value is set to support 2 lines of text and you should expand it to support more.';

  @override
  String get app_components_topAppBar_titleMaxLineHelperText_label =>
      'Specify the maximum lines for the title, default value 1.';

  @override
  String get app_components_topAppBar_mediumErrorMessage_label =>
      'The value must be at least 112.';

  @override
  String get app_components_topAppBar_largeErrorMessage_label =>
      'The value must be at least 152.';

  @override
  String get app_components_toolbarTop_leadingActionType_label =>
      'Leading action type';

  @override
  String get app_components_toolbarTop_trailingActionType_label =>
      'Trailing action type';

  @override
  String get app_components_toolbarTop_leadingLabel_label => 'Leading label';

  @override
  String get app_components_toolbarTop_trailingLabel_label => 'Trailing label';

  @override
  String get app_components_toolbarTop_leadingActionCount_label =>
      'Leading action count';

  @override
  String get app_components_toolbarTop_previousPageTitle_label =>
      'Previous page title';

  @override
  String get app_components_toolbarTop_actionEnabled_label => 'Action enabled';

  @override
  String get app_components_typography_tech => 'Typography';

  @override
  String get app_components_typography_description_text =>
      'Les composants de typographie offrent un système complet de styles de texte pour créer des hiérarchies claires et des interfaces lisibles.';

  @override
  String get app_components_typography_display_tech => 'Display';

  @override
  String get app_components_typography_display_description_text =>
      'Display (ou l\'affichage) est un élément d\'interface utilisateur qui stylise la typographie pour un contenu percutant comme les pages de destination, les campagnes marketing et les messages clés.';

  @override
  String get app_components_typography_heading_tech => 'Heading';

  @override
  String get app_components_typography_heading_description_text =>
      'Heading (ou le titre) est un élément d\'interface utilisateur qui stylise la typographie pour structurer le contenu et définir la hiérarchie de l\'information au sein d\'une interface.';

  @override
  String get app_components_typography_body_tech => 'Body';

  @override
  String get app_components_typography_body_description_text =>
      'Body (ou le corps) du texte est un élément d\'interface utilisateur qui stylise la typographie pour le contenu textuel courant comme les paragraphes, descriptions et messages informatifs.';

  @override
  String get app_components_typography_label_tech => 'Label';

  @override
  String get app_components_typography_label_description_text =>
      'Label (ou l\'étiquette) est un élément d\'interface utilisateur qui stylise la typographie pour des composants d\'interface compacts tels que les boutons, les champs de formulaire, les badges et autres petits éléments.';

  @override
  String get app_components_typography_code_tech => 'Code';

  @override
  String get app_components_typography_code_description_text =>
      'Code (ou l\'élément de code) est un élément d\'interface utilisateur qui stylise la typographie pour le contenu technique comme les extraits de code, commandes, valeurs système et identifiants.';

  @override
  String get app_components_typography_heading_marker_tech => 'Marker';

  @override
  String get app_components_typography_weight_tech => 'Weight';

  @override
  String get app_components_typography_annotatedTextExample_tech =>
      'Annotated text example';

  @override
  String
  get app_components_typography_headingAndDisplayText_annotatedText_text =>
      'Texte affiché avec [couleur:contentBrandPrimary]';

  @override
  String get app_components_typography_bodyAndLabelText_annotatedText_text =>
      'Compte [créé avec succès:contentStatusPositive] créé ';

  @override
  String get app_about_name_label => 'Boîte à outils du système de conception';

  @override
  String get app_about_privacyPolicy_label => 'Politique de confidentialité';

  @override
  String get app_about_legalInformation_label => 'Informations légales';

  @override
  String get app_about_materialComponents_label => 'Composants Material 3';

  @override
  String get app_about_changelog_label => 'Journal des modifications';

  @override
  String get app_about_appSettings_label =>
      'Ouvrir les paramètres de l\'application';

  @override
  String get app_about_details_themeCoreVersion =>
      'Version de la bibliothèque de tokens core Ouds :';

  @override
  String get app_about_details_themeOrangeCoreVersion =>
      'Version de la bibliothèque de tokens core Orange :';

  @override
  String get app_about_details_themeOrangeBrandVersion =>
      'Version de la bibliothèque de tokens de la marque Orange :';

  @override
  String get app_about_details_themeOrangeCompactBrandVersion =>
      'Version de la bibliothèque de tokens compacte de la marque Orange :';

  @override
  String get app_about_details_themeSoshCoreVersion =>
      'Version de la bibliothèque de tokens core Sosh :';

  @override
  String get app_about_details_themeSoshBrandVersion =>
      'Version de la bibliothèque de tokens de la marque Sosh :';

  @override
  String get app_about_details_themeWireframeCoreVersion =>
      'Version de la bibliothèque de tokens core Wireframe :';

  @override
  String get app_about_details_themeWireframeBrandVersion =>
      'Version de la bibliothèque de tokens de la marque Wireframe :';

  @override
  String get app_about_details_androidCoreVersion =>
      'Version de la bibliothèque de tokens core Android :';

  @override
  String get app_about_details_androidSystemVersion =>
      'Version de la bibliothèque de tokens système Android :';
}
