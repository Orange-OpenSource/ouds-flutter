/// @nodoc
library;

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'ouds_flutter_app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get app_name => 'DesignToolbox';

  @override
  String get app_common_back_a11y => 'Back';

  @override
  String get app_common_copyCode_a11y => 'Copy code';

  @override
  String get app_common_selected_a11y => 'Selected';

  @override
  String get app_common_unselected_a11y => 'Unselected';

  @override
  String get app_common_codeCopied_text => 'Code copied to the clipboard';

  @override
  String get app_common_collapsed_a11y => 'Collapsed';

  @override
  String get app_common_expanded_a11y => 'Expanded';

  @override
  String get app_common_customize_label => 'Customize';

  @override
  String get app_common_enabled_label => 'Enabled';

  @override
  String get app_common_customizeChipList_a11y => 'Chip list';

  @override
  String get app_common_customizeChipsHint_a11y =>
      'Please select a chip by navigating through the options';

  @override
  String get app_common_selected_tech => 'Selected';

  @override
  String get app_topBar_theme_button_a11y => 'Change theme';

  @override
  String get app_topBar_themeSettings_button_a11y => 'Change theme settings';

  @override
  String get app_topBar_darkMode_button_a11y => 'Apply dark mode';

  @override
  String get app_topBar_lightMode_button_a11y => 'Apply light mode';

  @override
  String get app_topBar_systemMode_button_a11y => 'Apply system mode';

  @override
  String get app_bottomBar_tokens_label => 'Tokens';

  @override
  String get app_bottomBar_components_label => 'Components';

  @override
  String get app_bottomBar_about_label => 'About';

  @override
  String get app_themeDialog_label => 'Change theme';

  @override
  String get app_themeSettingsDialog_apply_label => 'Apply';

  @override
  String get app_themeSettingsDialog_cancel_label => 'Cancel';

  @override
  String get app_themeSettingsDialog_label => 'Change theme settings';

  @override
  String get app_themeSettingsDialog_roundedCornerButtons_label =>
      'Rounded corner button';

  @override
  String get app_themeSettingsDialog_roundedCornerTextInputs_label =>
      'Rounded corner text inputs';

  @override
  String get app_themeSettingsDialog_roundedCornerAlertMessage_label =>
      'Rounded corner alert message';

  @override
  String get app_themeSettingsDialog_roundedCornerCardItems_label =>
      'Rounded corner card items';

  @override
  String get app_themeSettingsDialog_roundedCornerCards_label =>
      'Rounded corner cards';

  @override
  String get app_themeSettingsDialog_roundedCornerProgressIndicators_label =>
      'Rounded corner progress indicators';

  @override
  String get app_tokens_viewCodeExample_label => 'View token code example';

  @override
  String get app_tokens_color_label => 'Color';

  @override
  String get app_tokens_color_description_text =>
      'Colour reinforces our brand identity and ensures consistency across all product experiences. The semantic tokens described are the onse you should use when building a mobile app.';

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
      'Shadows are used to give the impression of distance or elevation between surfaces, which adds depth to our designs.';

  @override
  String get app_tokens_opacity_label => 'Opacity';

  @override
  String get app_tokens_opacity_description_text =>
      'Opacity can help distinguish foreground elements from background elements, making content easier to read and important actions more noticeable.';

  @override
  String get app_tokens_typography_label => 'Typography';

  @override
  String get app_tokens_typography_description_text =>
      'Typography is our system of fonts and text styles. They enhance communication and reinforce the brand style.';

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
      'Borders are used for the stroke colours on components and also for the colours of divider lines for components like tables.';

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
      'Alert components are UI elements that display information, system feedback or status changes.';

  @override
  String get app_components_alert_alertMessage_tech => 'Alert message';

  @override
  String get app_components_alert_alertMessage_description_text =>
      'Alert message is a UI element that displays system feedback, status changes or required action; throughout detailed, prominent, persistent and actionable communication.';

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
      'Inline alert is a lightweight UI element, placed in the content flow, that displays information, system feedback, status changes throughout short, prominent, persistent and non actionable communication.';

  @override
  String get app_components_card_tech => 'Card';

  @override
  String get app_components_card_description_text =>
      'Cards group related content into a contained surface. Choose a content card for independent actions or an action card when the whole surface represents one action.';

  @override
  String get app_components_card_contentCard_tech => 'Content card';

  @override
  String get app_components_card_actionCard_tech => 'Action card';

  @override
  String get app_components_card_contentCard_description_text =>
      'A card is a surface-like UI element that groups related information within a single non-interactive surface that can include independently interactive elements.';

  @override
  String get app_components_card_actionCard_description_text =>
      'An action card is a surface-like UI element that groups related information within an interactive surface and allows a user to perform a single primary action or navigate to a destination.';

  @override
  String get app_components_card_actionCard_semantics_a11y =>
      'Order Samsung Galaxy S26 FE EE';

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
      'Bottom sheets show secondary content anchored to the bottom of the screen.';

  @override
  String get app_components_bottomSheet_sheetContent_text =>
      'Bottom sheet content.\n\nLorem ipsum dolor sit amet, consectetur adipiscing elit. Donec bibendum erat vel lectus bibendum ultricies. Fusce non vestibulum nibh, sed fermentum purus. Quisque at dui ipsum. Sed maximus nibh vel vestibulum aliquam. Donec porta quam blandit elit ultrices, eget rhoncus mauris faucibus. Duis a elit sit amet tellus aliquam pellentesque. Sed in felis quis ex lacinia suscipit. Vestibulum vel tempus ante, sit amet viverra sem. Proin venenatis urna sit amet tristique consequat. Phasellus ultricies odio non risus vulputate, vel pulvinar sapien pretium. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Proin suscipit purus augue, aliquet finibus libero malesuada eu. Nulla non magna mi.';

  @override
  String get app_components_bottomSheet_standardBottomSheet_tech =>
      'Standard bottom sheet';

  @override
  String get app_components_bottomSheet_standardBottomSheet_description_text =>
      'Standard bottom sheets co-exist with the main screen content, allowing users to interact with both simultaneously.';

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
      'Collapse';

  @override
  String get app_components_bottomSheet_modalBottomSheet_tech =>
      'Modal bottom sheet';

  @override
  String get app_components_bottomSheet_modalBottomSheet_description_text =>
      'Modal bottom sheet displays content that temporarily blocks interaction with the main screen.';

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
  String get app_components_bottomSheet_modalBottomSheet_close_label => 'Close';

  @override
  String get app_components_button_label => 'Button';

  @override
  String get app_components_button_description_text =>
      'Button is a UI element that triggers an action or event, and is used to initiate tasks or confirming an action.';

  @override
  String get app_components_button_fullWidth_label => 'Full width';

  @override
  String get app_components_button_navigationButton_tech => 'Navigation button';

  @override
  String get app_components_button_navigationButton_description_text =>
      'A navigation button is a UI element that enables movement between different pages within a multi-page interface. The navigation button is typically arranged in a sequence to indicate the user’s current position and provide controls for accessing previous, next, or specific pages.';

  @override
  String get app_components_button_navigationButton_chevron_tech => 'Chevron';

  @override
  String get app_components_button_navigationButton_chevron_next_a11y =>
      'Next page';

  @override
  String get app_components_button_navigationButton_chevron_previous_a11y =>
      'Previous page';

  @override
  String get app_components_checkbox_label => 'Checkbox';

  @override
  String get app_components_checkbox_description_text =>
      'Checkbox is a UI element that allows to select multiple options from a set of mutually non exclusive choices.';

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
      'Divider is a UI element that allows to structure the content by visually separating the content zones.';

  @override
  String get app_components_divider_horizontalDivider_label =>
      'Horizontal divider';

  @override
  String get app_components_divider_verticalDivider_label => 'Vertical divider';

  @override
  String get app_components_radioButton_label => 'Radio Button';

  @override
  String get app_components_radioButton_description_text =>
      'Radio button is a UI element that allows to select a single option from a set of mutually exclusive choices.';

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
      'Skeleton is a UI element that displays an animated placeholder shape while content is loading.';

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
      'Switch is a UI element that allows to toggle between two states, typically “On” and “Off”, and used to enable or disable features, options or settings.';

  @override
  String get app_components_switch_switchItem_label => 'Switch item';

  @override
  String get app_components_switch_switch_a11y => 'Switch content description';

  @override
  String get app_components_badge_label => 'Badge';

  @override
  String get app_components_badge_description_text =>
      'Badge is a UI element that emphasizes system notifications, status, or the categorization of an information, throughout colour only.';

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
  String get app_components_badge_success_label_a11y => 'Success';

  @override
  String get app_components_badge_important_label_a11y => 'Important';

  @override
  String get app_components_badge_info_label_a11y => 'Information';

  @override
  String get app_components_badge_warning_label_a11y => 'Warning';

  @override
  String get app_components_badge_negative_label_a11y => 'Error';

  @override
  String get app_components_chip_label => 'Chip';

  @override
  String get app_components_chip_description_text =>
      'Chip helps people enter information, make selections, filter content, or trigger actions.';

  @override
  String get app_components_suggestionChip_label => 'Suggestion Chip';

  @override
  String get app_components_chip_suggestionChip_description_text =>
      'Suggestion chip is a UI element that allows to present recommended or predictive options based on user’s input or context, and is commonly used to capture filtering decisions.';

  @override
  String get app_components_filterChip_label => 'Filter Chip';

  @override
  String get app_components_chip_filterChip_description_text =>
      'Filter chip is a UI element that allows to select or deselect an option within a series, and is commonly used to capture filtering decisions.';

  @override
  String get app_components_tag_label => 'Tag';

  @override
  String get app_components_tag_tag_label => 'Tag';

  @override
  String get app_components_tag_description_text =>
      'Tag is a UI element that displays short information such as a label, a keyword or a category.';

  @override
  String get app_components_tag_inputTag_label => 'Input tag';

  @override
  String get app_components_inputTag_description_text =>
      'Input tag is a UI element that allows to render an inputed value as a Tag, in order to display short information such as a label, a keyword or a category.';

  @override
  String get app_components_tag_textAndBulletLayout_label => 'Text + Bullet';

  @override
  String get app_components_textInput_label => 'Text input';

  @override
  String get app_components_textInput_description_text =>
      'Text input is a UI element that allows to type, edit, or select single line of textual data, such as names, emails or search queries.';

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
      'Trailing action content description';

  @override
  String get app_components_textInput_helperLink_label => 'Helper link';

  @override
  String get app_components_textInputHelperText_label => 'Helper Text';

  @override
  String get app_components_phoneNumberInput_label => 'Phone number input';

  @override
  String get app_components_phoneNumberInput_description_text =>
      'Phone number Input is a UI element that allows to capture and validate telephone numbers, in international format.';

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
      'Link is a UI element that allows to navigate from one location to another, either within the same page or across different pages in the same resource, or to an external resource.';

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
      'List item is a UI element that displays a unit of information either in an interactive or non-interactive row, within a structured list.\n Card item is a UI element that displays a unit of information either in an interactive or non-interactive card, within a card layout or independently.';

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
      'Static list item is a UI element that displays a unit of information in a non-interactive horizontal row within a structured list, and does not navigate, trigger actions, or have interactive states.';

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
  String get app_components_listItem_avatarBadge_label => 'Badge on avatar';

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
      'Content example';

  @override
  String get app_components_listItem_contentExampleAlert_description =>
      'Use Content for custom content that cannot be represented by another existing element.\nContent provides flexibility for specific product requirements, but it should be used as an exception rather than the default solution.';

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
  String get app_components_listItem_icon_a11y => 'Icon content description';

  @override
  String get app_components_listItem_image_a11y => 'Image content description';

  @override
  String get app_components_listItem_iconBadge_label => 'Badge on icon';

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
  String get app_components_listItem_contentConfiguration_label => 'Content';

  @override
  String get app_components_listItem_globalConfiguration_label => 'Global';

  @override
  String get app_components_listItem_labelsConfiguration_label => 'Labels';

  @override
  String get app_components_listItem_section_general_label => 'General';

  @override
  String get app_components_listItem_section_texts_label => 'Texts';

  @override
  String get app_components_listItem_cardItem_description_text =>
      'Static card item is a UI element that displays a unit of information in an non-interactive, self-contained card, that does not navigate, trigger actions or have interactive states.';

  @override
  String get app_components_listItem_smallCardItem_description_text =>
      'A compact card-formatted variant of list item for read-only summaries.';

  @override
  String get app_components_listItem_smallListItem_description_text =>
      'A compact list item for smaller content presentations.';

  @override
  String get app_components_passwordInput_label => 'Password input';

  @override
  String get app_components_passwordInput_description_text =>
      'Password input is a UI element that allows to securely and confidentially capture a user’s password.';

  @override
  String get app_components_passwordInput_error_label =>
      'Your password can\'t be empty';

  @override
  String get app_components_pinCodeInput_label => 'Pin code input';

  @override
  String get app_components_pinCodeInput_length_label => 'Length';

  @override
  String get app_components_pinCodeInput_description_text =>
      'PIN code input is a UI element that allows to capture short, fixed-length numeric codes, typically for authentication or confirmation purposes, such as a four, six or height-digit personal identification number (PIN).';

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
      'Progress indicator shows the progress of a task providing visual feedback. It can show a specific value (determinate) or just that something is in progress (indeterminate).';

  @override
  String get app_components_progressIndicator_circularProgressIndicator_tech =>
      'Circular progress indicator';

  @override
  String
  get app_components_progressIndicator_circularProgressIndicator_description_text =>
      'A circular progress indicator shows the progress of a task using a circle. Useful when you need more visual focus or when space is limited.';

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
      'Enter a value between 0 and 100';

  @override
  String get app_components_progressIndicator_linearProgressIndicator_tech =>
      'Linear progress indicator';

  @override
  String
  get app_components_progressIndicator_linearProgressIndicator_description_text =>
      'A linear progress indicator shows the progress of a task using a horizontal line. Best used inside layouts to show progress.';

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
  String get app_components_progressIndicator_progress_a11y => 'Uploading file';

  @override
  String get app_components_navigationBar_label => 'Bottom Bar';

  @override
  String get app_components_navigationBar_description_text =>
      'The Bottom bar provides access to an app’s primary destinations using 3 to 5 persistent tabs. Each destination is represented by an icon and optionally a text label.';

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
      other: '$count unread notifications',
      one: '1 unread notification',
    );
    return '$_temp0';
  }

  @override
  String get app_components_navigationBar_badge_dot_a11y =>
      'Unread notification';

  @override
  String get app_components_tabs_tech => 'Tabs';

  @override
  String get app_components_tabs_description_text =>
      'Tabs switch between related sections within a screen. Choose the line or contained variant';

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
  String get app_components_tabs_gridMargin_label => 'Grid margin';

  @override
  String get app_components_tabs_dividerFullWidth_label => 'Divider full width';

  @override
  String get app_components_tabs_labelStrong_tech => 'Label strong';

  @override
  String get app_components_tabs_itemCount_tech => 'Item count';

  @override
  String get app_components_topAppBar_label => 'Top bar';

  @override
  String get app_components_topAppBar_description_text =>
      'Top bar is a top-aligned component that displays the screen title and provides access to key actions and navigation elements.';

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
      'Typography components provide a comprehensive system of text styles for creating clear hierarchies and readable interfaces.';

  @override
  String get app_components_typography_display_tech => 'Display';

  @override
  String get app_components_typography_display_description_text =>
      'Display is a UI element that styles typography for impactful content like landing pages, marketing campaigns, and key messages.';

  @override
  String get app_components_typography_heading_tech => 'Heading';

  @override
  String get app_components_typography_heading_description_text =>
      'Heading is a UI element that styles typography to structure content and define the hierarchy of information within an interface.';

  @override
  String get app_components_typography_body_tech => 'Body';

  @override
  String get app_components_typography_body_description_text =>
      'Body is a UI element that styles typography for common text content like paragraphs, descriptions, and informational messages.';

  @override
  String get app_components_typography_label_tech => 'Label';

  @override
  String get app_components_typography_label_description_text =>
      'Label is a UI element that styles typography for compact interface components such as buttons, form fields, badges, and other small elements.';

  @override
  String get app_components_typography_code_tech => 'Code';

  @override
  String get app_components_typography_code_description_text =>
      'Code element is a UI element that styles typography for technical content like code snippets, commands, system values, and identifiers.';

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
      'Text with [color:contentBrandPrimary]';

  @override
  String get app_components_typography_bodyAndLabelText_annotatedText_text =>
      'Account [successfully:contentStatusPositive] created ';

  @override
  String get app_about_name_label => 'Design System Toolbox';

  @override
  String get app_about_privacyPolicy_label => 'Privacy policy';

  @override
  String get app_about_legalInformation_label => 'Legal information';

  @override
  String get app_about_materialComponents_label => 'Material 3 components';

  @override
  String get app_about_changelog_label => 'Changelog';

  @override
  String get app_about_appSettings_label => 'Open the app settings';

  @override
  String get app_about_details_themeCoreVersion =>
      'Ouds core tokens library version:';

  @override
  String get app_about_details_themeOrangeCoreVersion =>
      'Orange core tokens library version:';

  @override
  String get app_about_details_themeOrangeBrandVersion =>
      'Orange brand tokens library version:';

  @override
  String get app_about_details_themeOrangeCompactBrandVersion =>
      'Orange compact brand tokens library version:';

  @override
  String get app_about_details_themeSoshCoreVersion =>
      'Sosh core tokens library version:';

  @override
  String get app_about_details_themeSoshBrandVersion =>
      'Sosh brand tokens library version:';

  @override
  String get app_about_details_themeWireframeCoreVersion =>
      'Wireframe core tokens library version:';

  @override
  String get app_about_details_themeWireframeBrandVersion =>
      'Wireframe brand tokens library version:';

  @override
  String get app_about_details_androidCoreVersion =>
      'Android core tokens library version:';

  @override
  String get app_about_details_androidSystemVersion =>
      'Android system tokens library version:';
}
