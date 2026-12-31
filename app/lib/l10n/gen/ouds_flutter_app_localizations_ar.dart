/// @nodoc
library;

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'ouds_flutter_app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class AppLocalizationsAr extends AppLocalizations {
  AppLocalizationsAr([String locale = 'ar']) : super(locale);

  @override
  String get app_name => 'DesignToolbox';

  @override
  String get app_common_back_a11y => 'رجوع';

  @override
  String get app_common_copyCode_a11y => 'نسخ الكود';

  @override
  String get app_common_selected_a11y => 'محدد';

  @override
  String get app_common_unselected_a11y => 'غير محدد';

  @override
  String get app_common_codeCopied_text => 'تم نسخ الكود إلى الحافظة';

  @override
  String get app_common_collapsed_a11y => 'مطوي';

  @override
  String get app_common_expanded_a11y => 'موسّع';

  @override
  String get app_common_customize_label => 'تخصيص';

  @override
  String get app_common_enabled_label => 'Enabled';

  @override
  String get app_common_customizeChipList_a11y => 'قائمة Chips';

  @override
  String get app_common_customizeChipsHint_a11y =>
      'يرجى اختيار Chip من خلال التنقل بين الخيارات';

  @override
  String get app_common_selected_tech => 'Selected';

  @override
  String get app_topBar_theme_button_a11y => 'تغيير السمة';

  @override
  String get app_topBar_themeSettings_button_a11y => 'تغيير إعدادات السمة';

  @override
  String get app_topBar_darkMode_button_a11y => 'تفعيل الوضع الداكن';

  @override
  String get app_topBar_lightMode_button_a11y => 'تفعيل الوضع الفاتح';

  @override
  String get app_topBar_systemMode_button_a11y => 'تفعيل الوضع حسب النظام';

  @override
  String get app_bottomBar_tokens_label => 'الرموز';

  @override
  String get app_bottomBar_components_label => 'المكوّنات';

  @override
  String get app_bottomBar_about_label => 'حول';

  @override
  String get app_themeDialog_label => 'تغيير السمة';

  @override
  String get app_themeSettingsDialog_apply_label => 'تطبيق';

  @override
  String get app_themeSettingsDialog_cancel_label => 'إلغاء';

  @override
  String get app_themeSettingsDialog_label => 'تغيير إعدادات السمة';

  @override
  String get app_themeSettingsDialog_roundedCornerButtons_label =>
      'زر بزوايا مستديرة';

  @override
  String get app_themeSettingsDialog_roundedCornerTextInputs_label =>
      'حقول إدخال نص بزوايا مستديرة';

  @override
  String get app_themeSettingsDialog_roundedCornerAlertMessage_label =>
      'رسالة تنبيه بزوايا مستديرة';

  @override
  String get app_themeSettingsDialog_roundedCornerCardItems_label =>
      'عناصر البطاقة بزوايا مستديرة';

  @override
  String get app_themeSettingsDialog_roundedCornerCards_label =>
      'بطاقات بزوايا مستديرة';

  @override
  String get app_themeSettingsDialog_roundedCornerProgressIndicators_label =>
      'مؤشرات التقدم ذات الزوايا المستديرة';

  @override
  String get app_tokens_viewCodeExample_label => 'عرض مثال على كود الرمز';

  @override
  String get app_tokens_color_label => 'Color';

  @override
  String get app_tokens_color_description_text =>
      'يعزز اللون هوية علامتنا التجارية ويضمن الاتساق في تجربة المستخدم عبر جميع المنتجات. الرموز الدلالية الموضحة هنا هي التي ينبغي استخدامها عند بناء تطبيقات الجوال.';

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
      'تُستخدم الظلال لإعطاء انطباع بالمسافة أو الارتفاع بين الأسطح، مما يضيف عمقًا لتصميماتنا.';

  @override
  String get app_tokens_opacity_label => 'Opacity';

  @override
  String get app_tokens_opacity_description_text =>
      'الشفافية يمكن أن تساعد في تمييز العناصر الأمامية عن الخلفية، مما يسهل قراءة المحتوى وجعل الإجراءات الهامة أكثر وضوحًا.';

  @override
  String get app_tokens_typography_label => 'Typography';

  @override
  String get app_tokens_typography_description_text =>
      'الخط هي نظامنا للخطوط وأنماط النصوص. فهي تُحسّن التواصل وتُعزز أسلوب علامتنا التجارية.';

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
      'الحدود تستخدم لألوان الإطار على المكونات وكذلك لألوان خطوط الفواصل للمكونات مثل الجداول.';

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
  String get app_components_common_version_label => 'إصدار التصميم المرجعي:';

  @override
  String get app_components_common_textInputClearIcon_a11y => 'مسح المدخلات';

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
  String get app_components_common_action_a11y => 'إجراء';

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
      'مكونات alerte هي عناصر واجهة المستخدم التي تعرض معلومات، ردود فعل النظام أو تغييرات الحالة.';

  @override
  String get app_components_alert_alertMessage_tech => 'Alert message';

  @override
  String get app_components_alert_alertMessage_description_text =>
      'Alert message (أو رسالة التحذير) هي عنصر من عناصر واجهة المستخدم التي تعرض معلومات النظام، تغييرات الحالة أو إجراء مطلوب؛ وذلك من خلال تواصل مفصل، مرئي، مستمر وقابل للاستخدام.';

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
      'Inline alert هو عنصر واجهة مستخدم خفيف الوزن، يتم وضعه داخل تدفّق المحتوى، ويُستخدم لعرض المعلومات أو ملاحظات النظام أو تغيّرات الحالة، من خلال رسائل قصيرة وواضحة وبارزة ومستمرّة، وغير قابلة لاتخاذ إجراء.';

  @override
  String get app_components_card_tech => 'Card';

  @override
  String get app_components_card_description_text =>
      'تجمع البطاقات المحتوى المرتبط ضمن مساحة محددة. استخدم بطاقة المحتوى للإجراءات المستقلة، أو بطاقة الإجراء عندما تمثل المساحة كلها إجراءً واحدًا.';

  @override
  String get app_components_card_contentCard_tech => 'Content card';

  @override
  String get app_components_card_actionCard_tech => 'Action card';

  @override
  String get app_components_card_contentCard_description_text =>
      'Card هي عنصر في واجهة المستخدم يشبه السطح. تجمع معلومات مترابطة ضمن سطح واحد غير تفاعلي، وقد تتضمن عناصر تفاعلية مستقلة.';

  @override
  String get app_components_card_actionCard_description_text =>
      'Action card هي عنصر في واجهة المستخدم يشبه السطح. تجمع معلومات مترابطة ضمن سطح تفاعلي، وتتيح للمستخدم تنفيذ إجراء رئيسي واحد أو الانتقال إلى وجهة.';

  @override
  String get app_components_card_actionCard_semantics_a11y =>
      'اطلب Samsung Galaxy S26 FE EE';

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
      'تعرض Bottom Sheet محتوى ثانوياً مثبتاً في أسفل الشاشة.';

  @override
  String get app_components_bottomSheet_sheetContent_text =>
      'محتوى الـ Bottom Sheet.\n\nLorem ipsum dolor sit amet, consectetur adipiscing elit. Donec bibendum erat vel lectus bibendum ultricies. Fusce non vestibulum nibh, sed fermentum purus. Quisque at dui ipsum. Sed maximus nibh vel vestibulum aliquam. Donec porta quam blandit elit ultrices, eget rhoncus mauris faucibus. Duis a elit sit amet tellus aliquam pellentesque. Sed in felis quis ex lacinia suscipit. Vestibulum vel tempus ante, sit amet viverra sem. Proin venenatis urna sit amet tristique consequat. Phasellus ultricies odio non risus vulputate, vel pulvinar sapien pretium. Class aptent taciti sociosqu ad litora torquent per conubia nostra, per inceptos himenaeos. Proin suscipit purus augue, aliquet finibus libero malesuada eu. Nulla non magna mi.';

  @override
  String get app_components_bottomSheet_standardBottomSheet_tech =>
      'Standard bottom sheet';

  @override
  String get app_components_bottomSheet_standardBottomSheet_description_text =>
      'تتعايش الـ Bottom Sheet القياسية مع محتوى الشاشة الرئيسية، مما يتيح التفاعل مع الاثنين في نفس الوقت.';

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
      'طي';

  @override
  String get app_components_bottomSheet_modalBottomSheet_tech =>
      'Modal bottom sheet';

  @override
  String get app_components_bottomSheet_modalBottomSheet_description_text =>
      'تعرض الـ Bottom Sheet النموذجية محتوى يحجب مؤقتاً التفاعل مع الشاشة الرئيسية.';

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
  String get app_components_bottomSheet_modalBottomSheet_close_label => 'إغلاق';

  @override
  String get app_components_button_label => 'Button';

  @override
  String get app_components_button_description_text =>
      'Button هو عنصر واجهة مستخدم يُستخدم لتحفيز إجراء أو حدث، ويستخدم لبدء المهام أو تأكيد إجراء معين.';

  @override
  String get app_components_button_fullWidth_label => 'Full width';

  @override
  String get app_components_button_navigationButton_tech => 'Navigation button';

  @override
  String get app_components_button_navigationButton_description_text =>
      ' Navigation button هو عنصر واجهة مستخدم يتيح التنقل بين صفحات مختلفة داخل واجهة متعددة الصفحات. يتم عادةً ترتيب Navigation button ضمن تسلسل للإشارة إلى موضع المستخدم الحالي وتوفير عناصر تحكم للوصول إلى الصفحة السابقة أو التالية أو إلى صفحات محددة.';

  @override
  String get app_components_button_navigationButton_chevron_tech => 'Chevron';

  @override
  String get app_components_button_navigationButton_chevron_next_a11y =>
      'الصفحة التالية';

  @override
  String get app_components_button_navigationButton_chevron_previous_a11y =>
      'الصفحة السابقة';

  @override
  String get app_components_checkbox_label => 'Checkbox';

  @override
  String get app_components_checkbox_description_text =>
      'Checkbox هو عنصر واجهة مستخدم يسمح باختيار خيارات متعددة من مجموعة من الخيارات غير الحصرية.';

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
      'Divider هو عنصر واجهة مستخدم يسمح بتنظيم المحتوى عن طريق فصل مناطق المحتوى بصريًا';

  @override
  String get app_components_divider_horizontalDivider_label =>
      'Horizontal divider';

  @override
  String get app_components_divider_verticalDivider_label => 'Vertical divider';

  @override
  String get app_components_radioButton_label => 'Radio Button';

  @override
  String get app_components_radioButton_description_text =>
      'Radio button هو عنصر واجهة مستخدم يسمح باختيار خيار واحد فقط من مجموعة من الخيارات المتعارضة.';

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
      'Skeleton هو عنصر واجهة مستخدم يعرض شكلاً متحركًا مؤقتًا أثناء تحميل المحتوى.';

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
      'Switch هو عنصر واجهة مستخدم يسمح بالتبديل بين حالتين، عادةً \"تشغيل\" و \"إيقاف\"، ويستخدم لتمكين أو تعطيل الميزات أو الخيارات أو الإعدادات.';

  @override
  String get app_components_switch_switchItem_label => 'Switch item';

  @override
  String get app_components_switch_switch_a11y => 'وصف محتوى المفتاح';

  @override
  String get app_components_badge_label => 'Badge';

  @override
  String get app_components_badge_description_text =>
      'Badge هي عنصر صغير في واجهة المستخدم يُستخدم لتسليط الضوء على الحالة أو الإشعارات أو التصنيف داخل الواجهة. غالبًا ما يتم عرضها كعلامة أو مؤشر بلون خلفية مميز ونص.';

  @override
  String get app_components_badge_standardType_label => 'Standard';

  @override
  String get app_components_badge_countType_label => 'Count';

  @override
  String get app_components_badge_iconType_label => 'Icon';

  @override
  String get app_components_badge_count_label => 'Count';

  @override
  String get app_components_badge_notification_label_a11y => 'إشعار';

  @override
  String get app_components_badge_success_label_a11y => 'نجاح';

  @override
  String get app_components_badge_important_label_a11y => 'مهم';

  @override
  String get app_components_badge_info_label_a11y => 'معلومة';

  @override
  String get app_components_badge_warning_label_a11y => 'تحذير';

  @override
  String get app_components_badge_negative_label_a11y => 'خطأ';

  @override
  String get app_components_chip_label => 'Chip';

  @override
  String get app_components_chip_description_text =>
      'تساعد Chips   المستخدمين على إدخال المعلومات، القيام باختيارات، تصفية المحتوى، أو تنفيذ إجراءات.';

  @override
  String get app_components_suggestionChip_label => 'Suggestion Chip';

  @override
  String get app_components_chip_suggestionChip_description_text =>
      'Suggestion Chip هي عنصر واجهة مستخدم يسمح بعرض الخيارات الموصى بها أو التنبئية استنادًا إلى مدخلات المستخدم أو السياق، وتُستخدم عادةً لالتقاط قرارات التصفية.';

  @override
  String get app_components_filterChip_label => 'Filter Chip';

  @override
  String get app_components_chip_filterChip_description_text =>
      'Filter Chip هي عنصر واجهة مستخدم يسمح باختيار أو إلغاء اختيار خيار ضمن سلسلة، وتُستخدم عادةً لالتقاط قرارات التصفية.';

  @override
  String get app_components_tag_label => 'Tag';

  @override
  String get app_components_tag_tag_label => 'Tag';

  @override
  String get app_components_tag_description_text =>
      'Tag هي عنصر واجهة مستخدم يعرض معلومات قصيرة مثل تسمية أو كلمة مفتاحية أو فئة';

  @override
  String get app_components_tag_inputTag_label => 'Input tag';

  @override
  String get app_components_inputTag_description_text =>
      'Input tag هي عنصر واجهة مستخدم يسمح بعرض القيمة المدخلة كعلامة، لعرض معلومات قصيرة مثل تسمية، كلمة مفتاحية أو فئة';

  @override
  String get app_components_tag_textAndBulletLayout_label => 'Text + Bullet';

  @override
  String get app_components_textInput_label => 'Text input';

  @override
  String get app_components_textInput_description_text =>
      'Text input هو عنصر واجهة مستخدم يسمح بكتابة أو تحرير أو اختيار سطر واحد من البيانات النصية، مثل الأسماء أو البريد الإلكتروني أو استعلامات البحث.';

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
      'وصف محتوى أيقونة النهاية';

  @override
  String get app_components_textInput_helperLink_label => 'Helper link';

  @override
  String get app_components_textInputHelperText_label => 'Helper Text';

  @override
  String get app_components_phoneNumberInput_label => 'Phone number input';

  @override
  String get app_components_phoneNumberInput_description_text =>
      'Phone Number Input هو عنصر واجهة مستخدم يسمح بالتقاط والتحقق من أرقام الهواتف، بصيغة دولية.';

  @override
  String get app_components_phoneNumberInput_country_selector_label =>
      'Country selector';

  @override
  String get app_components_phoneNumberInput_prefix_label => 'Prefix';

  @override
  String get app_components_phoneNumberInput_error_label =>
      'لا يمكن أن يكون رقم الهاتف فارغًا.';

  @override
  String get app_components_link_tech => 'Link';

  @override
  String get app_components_link_description_text =>
      'Link هو عنصر واجهة مستخدم يسمح بالتنقل من مكان إلى آخر، سواء داخل نفس الصفحة أو عبر صفحات مختلفة في نفس المورد، أو إلى مورد خارجي';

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
      'List item هو عنصر واجهة مستخدم  يعرض وحدة من المعلومات في صف تفاعلي أو غير تفاعلي ضمن قائمة منظمة.\n Card item هو عنصر واجهة مستخدم يعرض وحدة من المعلومات في بطاقة تفاعلية أو غير تفاعلية، ضمن تخطيط بطاقات أو بشكل مستقل.';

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
  String get app_components_listItem_avatarBadge_label =>
      'شارة على الصورة الرمزية';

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
      'مثال على المحتوى';

  @override
  String get app_components_listItem_contentExampleAlert_description =>
      'استخدم Content للمحتوى المخصص الذي لا يمكن تمثيله بعنصر آخر موجود.\nيوفر Content مرونة لمتطلبات المنتج المحددة، لكن يجب استخدامه كاستثناء وليس كالحل الافتراضي.';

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
  String get app_components_listItem_icon_a11y => 'وصف الأيقونة';

  @override
  String get app_components_listItem_image_a11y => 'وصف الصورة';

  @override
  String get app_components_listItem_iconBadge_label => 'شارة على الأيقونة';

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
  String get app_components_listItem_contentConfiguration_label => 'المحتوى';

  @override
  String get app_components_listItem_globalConfiguration_label => 'عام';

  @override
  String get app_components_listItem_labelsConfiguration_label => 'التسميات';

  @override
  String get app_components_listItem_section_general_label => 'General';

  @override
  String get app_components_listItem_section_texts_label => 'Texts';

  @override
  String get app_components_listItem_cardItem_description_text =>
      'عنصر البطاقة الثابتة هو عنصر واجهة مستخدم يعرض وحدة من المعلومات في بطاقة مستقلة وغير تفاعلية، لا تتيح التنقل أو تشغيل الإجراءات أو امتلاك حالات تفاعلية.';

  @override
  String get app_components_listItem_smallCardItem_description_text =>
      'نوع بطاقة مضغوط من عنصر القائمة للملخصات للقراءة فقط.';

  @override
  String get app_components_listItem_smallListItem_description_text =>
      'عنصر قائمة مضغوط لعروض المحتوى الأصغر.';

  @override
  String get app_components_passwordInput_label => 'Password input';

  @override
  String get app_components_passwordInput_description_text =>
      'Password Input هو حقل نموذج مصمم خصيصًا لالتقاط كلمة مرور المستخدم بسرية. يقوم بإخفاء الأحرف أثناء الكتابة، عادةً باستبدالها بنقاط، لحماية الإدخال من قراءته من قبل الآخرين القريبين. بينما الهدف الأساسي هو تعزيز الخصوصية والأمان، قد يتضمن الحقل أيضًا ميزات سهولة الاستخدام مثل تبديل إظهار/إخفاء كلمة المرور ونص المساعدة لتوجيه إنشاء كلمة المرور.';

  @override
  String get app_components_passwordInput_error_label =>
      'Your password can\'t be empty';

  @override
  String get app_components_pinCodeInput_label => 'Pin code input';

  @override
  String get app_components_pinCodeInput_length_label => 'Length';

  @override
  String get app_components_pinCodeInput_description_text =>
      'PIN Code Input هو عنصر واجهة مستخدم يسمح بالتقاط رموز رقمية قصيرة ذات طول ثابت، عادةً لأغراض المصادقة أو التأكيد، مثل رقم التعريف الشخصي (PIN) المكون من أربعة أو ستة أو ثمانية أرقام.';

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
      'Progress indicator يُظهر تقدم مهمة ما ويقدم تغذية بصرية. يمكن أن يُظهر قيمة محددة (محدد) أو فقط أن شيئًا ما قيد التقدم (غير محدد).';

  @override
  String get app_components_progressIndicator_circularProgressIndicator_tech =>
      'Circular progress indicator';

  @override
  String
  get app_components_progressIndicator_circularProgressIndicator_description_text =>
      'Circular progress indicator يُظهر تقدم مهمة باستخدام دائرة. مفيد عندما تحتاج إلى تركيز بصري أكثر أو عندما يكون المساحة محدودة.';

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
      'أدخل قيمة بين 0 و 100';

  @override
  String get app_components_progressIndicator_linearProgressIndicator_tech =>
      'Linear progress indicator';

  @override
  String
  get app_components_progressIndicator_linearProgressIndicator_description_text =>
      'Linear progress indicator يُظهر تقدم مهمة باستخدام خط أفقي. يُستخدم بشكل أفضل داخل التصاميم لعرض التقدم.';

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
      'جارٍ تحميل الملف';

  @override
  String get app_components_navigationBar_label => 'Bottom Bar';

  @override
  String get app_components_navigationBar_description_text =>
      'Bottom bars يوفر الوصول إلى الوجهات الرئيسية للتطبيق باستخدام 3 إلى 5 علامات تبويب دائمة. يتم تمثيل كل وجهة بواسطة أيقونة وعلامة نصية اختيارية.';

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
      other: '$count إشعار غير مقروء',
      many: '$count إشعارًا غير مقروء',
      few: '$count إشعارات غير مقروءة',
      two: 'إشعاران غير مقروءين',
      one: 'إشعار واحد غير مقروء',
      zero: 'لا توجد إشعارات غير مقروءة',
    );
    return '$_temp0';
  }

  @override
  String get app_components_navigationBar_badge_dot_a11y => 'إشعار غير مقروء';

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
      'Top bar هو مكون موجه من الأعلى يعرض عنوان الشاشة ويوفر الوصول إلى الإجراءات الرئيسية وعناصر التنقل.';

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
      'حدد القيمة القصوى لارتفاع App bar، القيمة الافتراضية 112. لاحظ أن هذه القيمة المقترحة مصممة لدعم سطر واحد من النص ويجب توسيعها لدعم المزيد.';

  @override
  String get app_components_topAppBar_largeHelperTextHeight_label =>
      'حدد القيمة القصوى لارتفاع App bar، القيمة الافتراضية 152. لاحظ أن هذه القيمة المقترحة مصممة لدعم سطرين من النص ويجب توسيعها لدعم المزيد.';

  @override
  String get app_components_topAppBar_titleMaxLineHelperText_label =>
      'حدد الحد الأقصى لعدد الأسطر للعنوان، القيمة الأولية 1.';

  @override
  String get app_components_topAppBar_mediumErrorMessage_label =>
      'يجب أن تكون القيمة على الأقل 112.';

  @override
  String get app_components_topAppBar_largeErrorMessage_label =>
      'يجب أن تكون القيمة على الأقل 152.';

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
      'توفر Typography نظاماً شاملاً لأنماط النصوص، مما يتيح إنشاء تسلسلات هرمية واضحة وواجهات سهلة القراءة.';

  @override
  String get app_components_typography_display_tech => 'Display';

  @override
  String get app_components_typography_display_description_text =>
      'أنماط Display هو عنصر واجهة المستخدم الذي ينسق الطباعة لتقديم محتوى مؤثر مثل صفحات الهبوط، الحملات التسويقية، والرسائل الرئيسية.';

  @override
  String get app_components_typography_heading_tech => 'Heading';

  @override
  String get app_components_typography_heading_description_text =>
      'أنماط Heading هو عنصر واجهة المستخدم الذي ينسق الطباعة لتنظيم المحتوى وتحديد تسلسل المعلومات داخل الواجهة.';

  @override
  String get app_components_typography_body_tech => 'Body';

  @override
  String get app_components_typography_body_description_text =>
      'أنماط Body هو عنصر واجهة المستخدم الذي ينسق الطباعة للمحتوى النصي الشائع مثل الفقرات، الوصف، والرسائل المعلوماتية.';

  @override
  String get app_components_typography_label_tech => 'Label';

  @override
  String get app_components_typography_label_description_text =>
      'أنماط Label ههو عنصر واجهة المستخدم الذي ينسق الطباعة لمكونات الواجهة المدمجة مثل الأزرار، حقول النموذج، الشارات، وغيرها من العناصر الصغيرة';

  @override
  String get app_components_typography_code_tech => 'Code';

  @override
  String get app_components_typography_code_description_text =>
      'أنماط Code هو عنصر واجهة المستخدم الذي ينسق الطباعة للمحتوى الفني مثل مقتطفات الكود، الأوامر، القيم النظامية، والمعرفات.';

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
      'نص مع [اللون:contentBrandPrimary]';

  @override
  String get app_components_typography_bodyAndLabelText_annotatedText_text =>
      'الحساب [بنجاح:contentStatusPositive] تم الإنشاء ';

  @override
  String get app_about_name_label => 'أداة نظام التصميم';

  @override
  String get app_about_privacyPolicy_label => 'سياسة الخصوصية';

  @override
  String get app_about_legalInformation_label => 'المعلومات القانونية';

  @override
  String get app_about_materialComponents_label => 'مكوّنات Material 3';

  @override
  String get app_about_changelog_label => 'سجل التغييرات';

  @override
  String get app_about_appSettings_label => 'افتح إعدادات التطبيق';

  @override
  String get app_about_details_themeCoreVersion =>
      'إصدار الرمز المميز الأساسي Ouds core:';

  @override
  String get app_about_details_themeOrangeCoreVersion =>
      'إصدار مكتبة رموز Orange core:';

  @override
  String get app_about_details_themeOrangeBrandVersion =>
      'إصدار مكتبة رموز العلامة التجارية Orange brand:';

  @override
  String get app_about_details_themeOrangeCompactBrandVersion =>
      'إصدار مكتبة رموز العلامة التجارية Orange compact brand:';

  @override
  String get app_about_details_themeSoshCoreVersion =>
      ' إصدار مكتبة رموز Sosh core:';

  @override
  String get app_about_details_themeSoshBrandVersion =>
      'إصدار مكتبة رموز العلامة التجارية Sosh brand:';

  @override
  String get app_about_details_themeWireframeCoreVersion =>
      ' إصدار مكتبة رموز Wireframe core:';

  @override
  String get app_about_details_themeWireframeBrandVersion =>
      'إصدار مكتبة رموز العلامة التجارية Wireframe brand:';

  @override
  String get app_about_details_androidCoreVersion =>
      'إصدار مكتبة الرموز Android core:';

  @override
  String get app_about_details_androidSystemVersion =>
      'إصدار مكتبة الرموز النظامية في Android:';
}
