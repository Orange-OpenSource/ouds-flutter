---
name: ouds-flutter-migration-guide
description: How to migrate to OUDS Flutter — from native Flutter components, custom/branded components, or across OUDS library versions — with before/after mappings and required actions
license: MIT
---

# OUDS Flutter Migration Guide

> **Agent optimization**: See [copilot-instructions.md §9](../../.github/copilot-instructions.md#9-agent-response-optimization-) for token-efficient response guidelines.

This skill applies to migration work in the OUDS Flutter repository. Use it for Flutter adoption and version migrations, not for OUDS web, Android native, or iOS native platforms.

Use this skill when a user asks how to:

- **adopt** OUDS Flutter in a new or existing app (from native Flutter widgets or custom components)
- **migrate** existing OUDS Flutter code across library versions
- **understand** breaking changes between released OUDS versions

> ⚙️ Always load **`ouds-flutter-framework-usage`** alongside this skill to get accurate component APIs, token accessors and state patterns.

---

## Part 1 — Adoption: Native Flutter / Material → OUDS Flutter

Since **v4.0.0**, all five typography widgets (`OudsDisplayText`, `OudsHeadingText`,
`OudsBodyText`, `OudsLabelText`, `OudsCodeText`) support an optional
`colorBuilder: (context) => ...` in plain and `.rich` constructors.
**Breaking change:** the `color` parameter and property are removed, not
deprecated. Replace every typography `color: ...` argument with
`colorBuilder: (context) => ...`. Calls without color overrides are unchanged.
Constructors remain `const`, but remove `const` from calls using inline
callbacks (or pass a top-level/static function tear-off).
**Use `colorBuilder` to apply OUDS color tokens.** Define the callback in the
app and resolve the token inside it using its supplied context, not a captured
ancestor context or pre-resolved color. The widget invokes it with its local
context on each build, so reused widgets follow light/dark theme overrides.
For example:
`colorBuilder: (context) => OudsTheme.of(context).colorScheme(context).contentStatusPositive`.
An absent callback or null result falls back to `contentDefault`.
Annotated segment colors remain higher priority.
For explicit fixed colors, use `colorBuilder: (_) => fixedColor`.
For annotated segments use
`withColor((context) => ..., ...)` with the same deferred token resolution.

Since **v4.0.0**, list/card item text fields accept only `OudsListItemText`,
replacing String arguments (breaking). Use `OudsListItemText(text: 'Title', color: optionalColor)`
for plain/Markdown text, or `OudsListItemText.rich(text: annotatedText, color: ...)`
for annotated segments. These immutable values are declared in
`ouds_list_item.dart` and group text and color, without a separate widget or
global configuration. There are no parallel rich fields or item `.rich`
constructors. The custom `.labelContent` constructor remains available.
Typography's `OudsLabelText.rich` handles rendering and Markdown; field sizes
and weights are preserved for base text. Only descriptions and helper text
interpret inline `**strong**`; labels, extra labels and overlines retain
Markdown literally. Inline `**strong**` always uses the
full Label/Medium/Strong token. All other Markdown syntax stays literal:
no underline, strikethrough or link actions; nested `**strong**` is still
interpreted. Keep strong marker pairs within a single appended segment.
This restriction applies only to
standard list/card text fields, not custom slots or other components.
Choose semantic content colors, verify contrast on the actual background, and
keep meaning understandable without color; these remain usage responsibilities.
Omitted colors retain the field defaults. Use
`buildOudsAnnotatedText` and `builder.withColor((context) => ..., () { ... })`
for independently colored segments resolved against the consuming widget's
theme. Segment colors override the field color; null inherits the field color.
Helper text retains its default muted color regardless of field or segment
colors; strong emphasis remains supported.
Only label, extra label, overline and description support color customization,
using any appropriate OUDS content color token. Disabled items use
`contentDisabled` instead of field or segment colors. Use emphasis and color
sparingly and consistently; neither replaces clear writing, and color must not
be used solely for visual emphasis.
See `MIGRATION.md` for a complete example.

### 1.1 Quick decision checklist

Before touching any widget, answer these questions:

1. Is the app already wrapped in `OudsTheme`? → if not, do §1.2 first.
2. Does a direct OUDS equivalent exist for the widget? → use the mapping table in §1.3.
3. Does the widget use hardcoded colors / sizes / text styles? → replace them using §1.4.
4. Is the widget interactive? → verify accessibility in §1.6.

---

### 1.2 App setup — add `OudsTheme` once

**Before:**

```dart
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(colorSchemeSeed: Colors.orange),
      home: const HomeScreen(),
    );
  }
}
```

**After:**

```dart
import 'package:ouds_theme_contract/ouds_theme.dart';
import 'package:ouds_theme_orange/orange_theme.dart';
import 'package:ouds_theme_orange/orange_font_service.dart';
import 'package:ouds_core/l10n/gen/ouds_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  OrangeFontService.instance.loadFromCdn();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = OrangeTheme(OrangeFontService.instance.fontFamily);
    return MaterialApp(
      theme: theme.themeData,
      darkTheme: theme.darkThemeData,
      builder: (context, child) => OudsTheme(
        themeContract: theme,
        themeMode: ThemeMode.system,
        onColoredSurface: false,
        child: child ?? const SizedBox.shrink(),
      ),
      localizationsDelegates: const [
        OudsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: OudsLocalizations.supportedLocales,
      home: const HomeScreen(),
    );
  }
}
```

> Choose the theme that matches the brand: `OrangeTheme`, `OrangeCompactTheme`, `SoshTheme`, `WireframeTheme`.

---

### 1.3 Component mapping — Material / Flutter → OUDS

| Native Flutter / Material | OUDS equivalent | Import path |
|---------------------------|-----------------|-------------|
| `ElevatedButton` / `FilledButton` / `OutlinedButton` / `TextButton` | `OudsButton` (use `appearance:`) | `package:ouds_core/components/button/ouds_button.dart` |
| `TextField` / `TextFormField` | `OudsTextField` | `package:ouds_core/components/form_input/ouds_text_input.dart` |
| `Switch` | `OudsSwitch` | `package:ouds_core/components/switch/ouds_switch.dart` |
| `Checkbox` | `OudsCheckbox` | `package:ouds_core/components/checkbox/ouds_checkbox.dart` |
| `Radio` / `RadioListTile` | `OudsRadioButton` | `package:ouds_core/components/radio_button/ouds_radio_button.dart` |
| `FilterChip` | `OudsFilterChip` | `package:ouds_core/components/chip/ouds_filter_chip.dart` |
| `ActionChip` / `SuggestionChip` | `OudsSuggestionChip` | `package:ouds_core/components/chip/ouds_suggestion_chip.dart` |
| `Divider` / `VerticalDivider` | `OudsDivider.horizontal()` / `OudsDivider.vertical()` | `package:ouds_core/components/divider/ouds_divider.dart` |
| `InkWell` / `GestureDetector` (link) | `OudsLink` | `package:ouds_core/components/link/ouds_link.dart` |
| `NavigationBar` / `BottomNavigationBar` | `OudsNavigationBar` | `package:ouds_core/components/navigation/ouds_navigation_bar.dart` |
| `AppBar` / `SliverAppBar` | `OudsTopBar` / `OudsTopAppBar` | `package:ouds_core/components/top_bar/` |
| `SnackBar` / `Banner` | `OudsAlertMessage` / `OudsInlineAlert` | `package:ouds_core/components/alert/` |
| `Card` (content container) | `OudsCard` | `package:ouds_core/components/card/ouds_card.dart` |
| Clickable `Card` / `InkWell` around card content | `OudsActionCard` | `package:ouds_core/components/card/ouds_action_card.dart` |
| `showModalBottomSheet` | `OudsModalBottomSheet` | `package:ouds_core/components/bottom_sheet/ouds_modal_bottom_sheet.dart` |
| `DraggableScrollableSheet` (persistent) | `OudsBottomSheetScaffold` | `package:ouds_core/components/bottom_sheet/ouds_bottom_sheet_scaffold.dart` |
| `CircularProgressIndicator` | `OudsCircularProgressIndicator` | `package:ouds_core/components/progress/` |
| `Badge` (Material 3) | `OudsBadge.standard()` / `.count()` / `.icon()` | `package:ouds_core/components/badge/ouds_badge.dart` |
| `Chip` (read-only label) | `OudsTag.text()` / `.icon()` / `.bullet()` | `package:ouds_core/components/tag/ouds_tag.dart` |

> If no OUDS equivalent exists yet, keep the native widget but replace hardcoded style values with OUDS tokens (see §1.4).

---

### 1.4 Replacing hardcoded values with OUDS tokens

Always use `OudsTheme.of(context)` — never hardcode colors, sizes or text styles.

#### Colors

```dart
// Before
Container(color: const Color(0xFFFF7900))

// After
final colors = OudsTheme.of(context).colorScheme(context);
Container(color: colors.actionEnabled)
```

Common semantic color accessors:

| Intent | Token example |
|--------|---------------|
| Primary action | `colors.actionEnabled` |
| Destructive / error | `colors.feedbackNegativeText` |
| Surface background | `colors.bgPrimary` |
| On-surface text | `colors.contentDefault` |
| Disabled | `colors.actionDisabled` |

#### Typography

```dart
// Before
Text('Title', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))

// After
final typography = OudsTheme.of(context).typographyTokens;
Text('Title', style: typography.typeHeadingMediumLarge(context))
```

Common typography token families: `typeDisplayLarge`, `typeHeadingMediumLarge`, `typeLabelDefaultMedium`, `typeBodyDefaultMedium`, `typeCodeMedium`.

#### Spacing

```dart
// Before
Padding(padding: const EdgeInsets.all(16))

// After
final spaces = OudsTheme.of(context).spaceScheme(context);
Padding(padding: EdgeInsets.all(spaces.fixedMedium))
```

Common space tokens: `fixedNone`, `fixedSmash`, `fixedShortest`, `fixedShorter`, `fixedShort`, `fixedMedium`, `fixedTall`, `fixedTaller`, `fixedTallest`.

---

### 1.5 Key migration examples

#### `ElevatedButton` → `OudsButton`

```dart
// Before
ElevatedButton(
  onPressed: () {},
  child: const Text('Confirm'),
)

// After
import 'package:ouds_core/components/button/ouds_button.dart';

OudsButton(
  label: 'Confirm',
  appearance: OudsButtonAppearance.defaultAppearance,
  onPressed: () {},
)
```

Available appearances: `defaultAppearance`, `strong`, `minimal`, `loading`, `negative`.

> ⚠️ `OudsButton` is full-width by default. Wrap in `SizedBox` or `IntrinsicWidth` if you need content-sized behavior.

---

#### `TextField` / `TextFormField` → `OudsTextField`

```dart
// Before
TextField(
  decoration: const InputDecoration(
    labelText: 'Email',
    hintText: 'you@example.com',
    errorText: 'Invalid email',
  ),
)

// After
import 'package:ouds_core/components/form_input/ouds_text_input.dart';

OudsTextField(
  decoration: OudsInputDecoration(
    labelText: 'Email',
    hintText: 'you@example.com',
    errorText: 'Invalid email',
  ),
)
```

State parameters: `readOnly`, `enabled`, `OudsInputDecoration(loader: true)`.
`OudsTextField` automatically omits supported Markdown delimiters from content
announcements outside editing, without an activation parameter. During editing,
the original text remains accessible and unchanged.
> **⛔ Forbidden**: `loader: true` + `errorText != null` simultaneously → assertion error.

---

#### `Switch` → `OudsSwitch`

```dart
// Before
Switch(value: isOn, onChanged: (v) => setState(() => isOn = v))

// After
import 'package:ouds_core/components/switch/ouds_switch.dart';

OudsSwitch(
  value: isOn,
  onChanged: (v) => setState(() => isOn = v),
)
```

Disabled: `onChanged: null`. Read-only: `readOnly: true` (keep `onChanged` set).

---

#### `Checkbox` → `OudsCheckbox`

```dart
// Before
Checkbox(value: isChecked, onChanged: (v) => setState(() => isChecked = v ?? false))

// After
import 'package:ouds_core/components/checkbox/ouds_checkbox.dart';

OudsCheckbox(
  value: isChecked,
  onChanged: (v) => setState(() => isChecked = v),
)
```

Error state: add `isError: true`. Tristate / indeterminate: add `tristate: true, value: null`.

---

#### `BottomNavigationBar` / `NavigationBar` → `OudsNavigationBar`

```dart
// Before
BottomNavigationBar(
  currentIndex: _selectedIndex,
  onTap: (index) => setState(() => _selectedIndex = index),
  items: const [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Search'),
  ],
)

// After
import 'package:ouds_core/components/navigation/ouds_navigation_bar.dart';

OudsNavigationBar(
  destinations: [
    OudsNavigationBarItem(icon: 'assets/home.svg', label: 'Home'),
    OudsNavigationBarItem(icon: 'assets/search.svg', label: 'Search'),
  ],
  selectedIndex: _selectedIndex,
  onDestinationSelected: (index) => setState(() => _selectedIndex = index),
)
```

Supports 3–5 destinations. Translucent variant: add `translucent: true` + `Scaffold(extendBody: true)`.

---

#### `AppBar` → `OudsTopBar`

```dart
// Before
AppBar(
  title: const Text('Settings'),
  leading: BackButton(),
)

// After
import 'package:ouds_core/components/top_bar/ouds_top_bar.dart';

OudsTopBar(
  title: 'Settings',
  leadingActions: [
    OudsTopBarActionConfig.back(
      previousPageTitle: 'Back',
      onActionPressed: () {},
    ),
  ],
)
```

---

#### `SnackBar` → `OudsAlertMessage` / `OudsInlineAlert`

```dart
// Before
ScaffoldMessenger.of(context).showSnackBar(
  const SnackBar(content: Text('Profile updated')),
)

// After — persistent alert in the content tree
import 'package:ouds_core/components/alert/ouds_alert_message.dart';

OudsAlertMessage(
  label: 'Profile updated.',
  status: Positive(),
  onClose: () {},
)

// After — lightweight inline alert (no close button)
import 'package:ouds_core/components/alert/ouds_inline_alert.dart';

OudsInlineAlert(label: 'Profile updated.', status: Positive())
```

---

### 1.6 Accessibility — migration-specific points

> For the full a11y reference, load the **`ouds-flutter-accessibility`** skill.

Migration-specific actions to perform after replacing native widgets with OUDS equivalents:

- [ ] Remove hardcoded `Semantics(label: '...')` strings → use `OudsLocalizations.of(context)` instead
- [ ] Remove `MediaQuery.textScalerOf(context)` overrides — OUDS typography tokens handle scaling automatically
- [ ] Remove `SystemChrome.setPreferredOrientations` locks — OUDS supports both orientations
- [ ] Replace `Icon(Icons.xxx)` with SVG asset paths where OUDS components require it (e.g. `OudsNavigationBarItem(icon: 'assets/...')`)
- [ ] Add `semanticsLabel` on every `OudsBadge` — color is the only visual differentiator
- [ ] Run TalkBack (Android) and VoiceOver (iOS) to verify after migration

---

## Part 2 — Adoption: Custom / branded components → OUDS Flutter

### 2.1 Decision tree

```
Custom component
       │
       ▼
Does an OUDS equivalent exist? (see §1.3)
  ├─ Yes → Replace entirely
  └─ No  ─┐
           ▼
   Is the custom widget purely visual (no interaction)?
     ├─ Yes → Keep widget structure, replace hardcoded values with OUDS tokens (§2.2 – §2.4)
     └─ No  → Wrap in Semantics, replace state management patterns (§2.5)
```

---

### 2.2 Migrating custom colors → OUDS color tokens

Custom components often define their own color palette (constants, extension on `ThemeData`, or `ColorScheme` overrides). Replace all of these with the OUDS color scheme.

**Before:**

```dart
class AppColors {
  static const primary = Color(0xFFFF7900);
  static const error   = Color(0xFFCD3C14);
  static const surface = Color(0xFFFFFFFF);
}

Container(color: AppColors.primary)
```

**After:**

```dart
final colors = OudsTheme.of(context).colorScheme(context);
Container(color: colors.actionEnabled)
```

**Mapping approach:**

| Semantic intent | OUDS accessor example |
|-----------------|-----------------------|
| Brand / primary action | `colors.actionEnabled` |
| Hover / pressed action | `colors.actionHover` / `colors.actionPressed` |
| Error / destructive | `colors.feedbackNegativeText` |
| Success | `colors.feedbackPositiveText` |
| Warning | `colors.feedbackWarningText` |
| Informational | `colors.feedbackInfoText` |
| Text on surface | `colors.contentDefault` |
| Muted / secondary text | `colors.contentMuted` |
| Background primary | `colors.bgPrimary` |
| Background secondary | `colors.bgSecondary` |
| Overlay / scrim | `colors.overlayDefault` |

> Browse the full list in `ouds_theme_contract/lib/tokens/semantic/` (generated by Tokenator — read-only).

---

### 2.3 Migrating custom text styles → OUDS typography tokens

**Before:**

```dart
const TextStyle titleStyle = TextStyle(
  fontFamily: 'HelvNeue',
  fontSize: 24,
  fontWeight: FontWeight.w700,
  height: 1.25,
);

Text('Title', style: titleStyle)
```

**After:**

```dart
final typography = OudsTheme.of(context).typographyTokens;
Text('Title', style: typography.typeHeadingMediumLarge(context))
```

**Typography token families:**

| Role                    | Token example |
|-------------------------|---------------|
| Hero / display          | `typeDisplayLarge(context)` |
| Section heading (large) | `typeHeadingMediumLarge(context)` |
| Section heading (small) | `typeHeadingMediumSmall(context)` |
| Label / button text     | `typeLabelDefaultMedium(context)` |
| Body paragraph          | `typeBodyDefaultMedium(context)` |
| Caption / hint          | `typeBodyDefaultSmall(context)` |
| Menlo / code            | `typeCodeMedium(context)` |

> All tokens automatically respect the system font scale — never override `MediaQuery.textScalerOf`.

---

### 2.4 Migrating custom spacing → OUDS space tokens

**Before:**

```dart
const double kPaddingSmall  = 8.0;
const double kPaddingMedium = 16.0;
const double kPaddingLarge  = 24.0;

Padding(padding: const EdgeInsets.all(kPaddingMedium))
```

**After:**

```dart
final spaces = OudsTheme.of(context).spaceScheme(context);
Padding(padding: EdgeInsets.all(spaces.fixedMedium))
```

**Space token reference:**

| Custom value (example) | OUDS token |
|------------------------|------------|
| 0 | `spaces.fixedNone` |
| 2 | `spaces.fixedSmash` |
| 4 | `spaces.fixedShortest` |
| 8 | `spaces.fixedShorter` |
| 12 | `spaces.fixedShort` |
| 16 | `spaces.fixedMedium` |
| 24 | `spaces.fixedTall` |
| 32 | `spaces.fixedTaller` |
| 40+ | `spaces.fixedTallest` |

---

### 2.5 Migrating custom interactive components

Custom interactive widgets (custom buttons, toggles, selectors) usually combine a `GestureDetector` / `InkWell`, a custom `BoxDecoration` for visual state, and a `StatefulWidget` for selected / pressed / disabled states.

**Migration steps:**

1. Check §1.3 — if an OUDS equivalent exists, replace entirely.
2. If not, keep the widget skeleton and:
   - Replace `BoxDecoration` colors with `OudsTheme.of(context).colorScheme(context)`.
   - Replace `TextStyle` with `OudsTheme.of(context).typographyTokens`.
   - Replace padding / border-radius constants with `spaceScheme` / `sizeScheme` tokens.
   - Wrap the root in `Semantics` with the appropriate flags.

**Before — custom toggle button:**

```dart
class CustomToggle extends StatefulWidget {
  final bool value;
  final ValueChanged<bool> onChanged;
  const CustomToggle({required this.value, required this.onChanged, super.key});
  @override
  State<CustomToggle> createState() => _CustomToggleState();
}

class _CustomToggleState extends State<CustomToggle> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => widget.onChanged(!widget.value),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: 52,
        height: 28,
        decoration: BoxDecoration(
          color: widget.value ? const Color(0xFFFF7900) : const Color(0xFFCCCCCC),
          borderRadius: BorderRadius.circular(14),
        ),
      ),
    );
  }
}
```

**After — replace with `OudsSwitch` (preferred):**

```dart
import 'package:ouds_core/components/switch/ouds_switch.dart';

OudsSwitch(
  value: _isEnabled,
  onChanged: (v) => setState(() => _isEnabled = v),
)
```

**After — if no OUDS equivalent, apply tokens + Semantics:**

```dart
class _CustomToggleState extends State<CustomToggle> {
  @override
  Widget build(BuildContext context) {
    final colors = OudsTheme.of(context).colorScheme(context);
    final sizes  = OudsTheme.of(context).sizeScheme(context);

    return Semantics(
      toggled: widget.value,
      button: true,
      child: GestureDetector(
        onTap: () => widget.onChanged(!widget.value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: sizes.iconWithLabelSizeShort,
          height: sizes.iconSizeMedium,
          decoration: BoxDecoration(
            color: widget.value
                ? colors.actionEnabled   // replaces hardcoded orange
                : colors.actionDisabled, // replaces hardcoded grey
            borderRadius: BorderRadius.circular(sizes.iconSizeMedium / 2),
          ),
        ),
      ),
    );
  }
}
```

---

### 2.6 Migrating custom cards and containers

Use `OudsCard` for a non-interactive container with independently accessible
children, or `OudsActionCard` for a single action covering the entire surface.
Provide a concise, localized `semanticsLabel` when a card needs an accessible
group or action name; do not concatenate all slot text. `OudsActionCard`
requires this label, while it is optional on `OudsCard`. Choose a content-card
variant with `OudsCard.elevated()`, `OudsCard.filled()` or
`OudsCard.outlined()`. Action cards use `OudsActionCard.elevated()`,
`OudsActionCard.filled()` or `OudsActionCard.outlined()`. Both components
expose only named variant constructors and no `style` parameter. Both support
`backgroundColor`, `divider` (filled only), `enabled` and `skeleton`. Action
cards require `onPressed` and also accept
`loader: OudsCardLoader(progress: ...)`. Their slot is presentation-only: no
descendant focus or independent actions. Nested visual actions must reinforce
the same primary action; their interaction styling is not automatically
synchronized with the card.

| What | Replace with |
|------|-------------|
| `color: const Color(0xFF...)` | `colors.bgSecondary` or `colors.bgPrimary` |
| `border: Border.all(color: ...)` | `colors.borderDefault` or `colors.borderStrong` |
| `borderRadius: BorderRadius.circular(12)` | `theme.sizeScheme(context)` radius tokens when available |
| `Padding(padding: const EdgeInsets.all(16))` | `spaces.fixedMedium` |

**Before:**

```dart
Container(
  padding: const EdgeInsets.all(16),
  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: const Color(0xFFDDDDDD)),
  ),
  child: content,
)
```

**After:**

```dart
final spaces = OudsTheme.of(context).spaceScheme(context);

OudsThemeConfigModel(
  card: OudsCardConfig(rounded: true),
  child: OudsCard.outlined(
    semanticsLabel: localizedCardName,
    child: Padding(
      padding: EdgeInsets.all(spaces.fixedMedium),
      child: content,
    ),
  ),
)
```

Import `package:ouds_theme_contract/config/component/ouds_card_config.dart`.
Move the former `rounded` argument on either card variant to
`OudsThemeConfigModel.card`. Both variants share this configuration; square
corners remain the default when it is absent.

There is no implicit slot padding. `enabled: false` blocks pointer, keyboard and
accessibility activation. Pass disabled state to child controls explicitly
(for example, null callbacks) for appropriate visuals and announcements.
When migrating from the former unnamed card constructors, use the named
`.elevated` constructor or choose `.filled` or `.outlined`.

---

### 2.7 Customization via `OudsThemeConfigModel` and `OudsThemeTweak`

When migrating a component that had local visual overrides (rounded corners, inverted theme), use the OUDS config and tweak mechanisms instead of custom style parameters.

```dart
// Local config override (e.g. non-rounded buttons in a specific area)
OudsThemeConfigModel(
  button: OudsButtonConfig(rounded: false),
  textInput: OudsTextInputConfig(rounded: true),
  child: MySection(),
)

// Force dark mode locally (e.g. hero banner on a colored surface)
OudsThemeTweak(
  tweak: OudsThemeTweakType.forceDark,
  child: MyHeroBanner(),
)
```

---

### 2.8 Migration validation checklist (custom components)

- [ ] No `Color(0xFF...)` literal remaining — all colors from `colorScheme(context)`
- [ ] No `TextStyle(fontSize: ...)` literal remaining — all styles from `typographyTokens`
- [ ] No magic number padding/margin — all values from `spaceScheme(context)` or `sizeScheme(context)`
- [ ] All user-facing strings use `OudsLocalizations.of(context)` or app localizations
- [ ] `dart format .` → `flutter analyze --no-pub` → zero errors
- [ ] Full accessibility checklist completed → load **`ouds-flutter-accessibility`** skill for details

---

## Part 3 — OUDS version-to-version migration

Use this part when the codebase **already uses OUDS Flutter** and you need to update to a newer OUDS version.

### 3.1 Quick triage

Before proposing changes:

1. Identify the source version and target version.
2. Check whether the migration is additive, deprecated-but-compatible, or breaking.
3. Search for deprecated constructors and theme config usage in the affected code.
4. Prefer direct API migrations shown in `MIGRATION.md` over guessed replacements.

---

### 3.2 Version summary

| Migration | Compatibility | Migration required | Main topics |
|-----------|---------------|--------------------|-------------|
| `v3.2.0 → v4.0.0` | No | Yes | Flutter SDK bumped to `>=3.47.0`; minimum supported OS raised to Android API 24 (7.0) and iOS 15.0; OUDS packages migrated from `flutter/material.dart`/`flutter/cupertino.dart` to the standalone `material_ui`/`cupertino_ui` packages;deprecated button loading, chip avatar/content-description, and link layout/icon APIs removed (breaking); `OudsColoredBox` now switches the theme mode of its content on inverse colors (non-breaking, may change rendered token values) and provides its background to descendant elevated cards | typography `color` replaced by `colorBuilder` (breaking); list/card item text fields now take `OudsListItemText` with rich text (Markdown) and colored text support (breaking) |
| `v3.1.0 → v3.2.0` | Partial | Yes | List item icon slots (`OudsListItemLeadingIcon`, `OudsListItemTrailingIcon`, `OudsSmallListItemLeadingIcon`, `OudsSmallListItemTrailingIcon`) no longer accept the `Accent` status (breaking, use `Neutral` with a custom icon); `OudsListItemLeadingText`/`LeadingFlag`/`LeadingAvatar`/`TrailingFlag`/`TrailingAvatar` slots removed in favor of `OudsListItemLeadingContent`/`OudsListItemTrailingContent` (breaking, flag/avatar back in v1.0); non-breaking list item additions: `labelContent`, `belowTextContent`/`bottomContent`, small-item badge/tag trailing, `skeleton` parameter, async image slot `.provider` with `placeholder` |
| `v2.1.0 → v3.0.0` | No | Yes | Shared `OudsIcon` type replacing `OudsLinkIcon`/`OudsChipIcon`/`OudsTextInputPrefixIcon`/`OudsControlItemIcon` (breaking) across `OudsButton`, `OudsLink`, `OudsFilterChip`, `OudsSuggestionChip`, `OudsCheckboxItem`, `OudsRadioButtonItem`, `OudsSwitchButtonItem`, typed `OudsTextInput`/`OudsPhoneNumberInput` prefix/suffix icons; `OudsProgressIndicator` — `semanticLabel` → `semanticsLabel`, helper text API refactored, `left`/`right` → `start`/`end` (breaking); `OudsIconStatus.Neutral`/`Accent` gained `tinted`/`backgroundColor`/`semanticsLabel` (non-breaking); `Link` v2.4.0, icon pack v2.3.0, `OudsListItem` (new component), typography tokens |
| `v2.0.0 → v2.1.0` | Full | No | `OudsNavigationButton`, `OudsCircularProgressIndicator`, `OudsLinearProgressIndicator`, tokens v2.6.0 |
| `v1.3.1 → v2.0.0` | Partial | Yes for deprecated APIs | `OudsLink` named constructors (`.icon`, `.previous`, `.next`, `.external`), Markdown support, token/icon updates |
| `v1.3.0 → v1.3.1` | Full | No | Maintenance release, bug fixes, accessibility improvements |
| `v1.2.0 → v1.3.0` | Partial | Yes for deprecated APIs | `OudsTag` named constructors, `OudsBadge` named constructors, `OudsPinCodeInput.keyboardType`, new alert/bottom-sheet components |
| `v1.1.x → v1.2.0` | No | Yes | `OudsTagConfig` removal from theme config, status icon updates, top bar components, French support |
| `v1.0.0 → v1.1.1` | Partial | Usually yes | `OrangeTheme` deprecation, `OudsButton` full-width behavior, Orange Compact theme, token updates |

---

### 3.3 High-impact migrations

#### 3.3.-1 Flutter SDK bumped to `>=3.47.0` — minimum OS raised (`v3.2.0 → v4.0.0`)

The Flutter SDK requirement moves from `>=3.35.0` to `>=3.47.0`. Flutter 3.47's Gradle plugin defaults `minSdkVersion` to API 24 (Android 7.0) instead of API 21 (Android 5.0), and its iOS tooling migrates the Xcode project's `IPHONEOS_DEPLOYMENT_TARGET` to 15.0 instead of 13.0.

**Impact**: High (breaking for end users on devices running Android 5.0–6.0 or iOS 13–14 — the app will no longer be installable on these OS versions)

**Required actions:**

- Upgrade the local Flutter SDK to `>=3.47.0`.
- Align any explicit `minSdk` override in `android/app/build.gradle` to at least `24`.
- Align any explicit `IPHONEOS_DEPLOYMENT_TARGET` override in Xcode to at least `15.0`.
- Update store listings (Play Store / App Store) if the app's own minimums were lower than these new floors.
- Re-run accessibility and functional testing on the lowest OS versions now supported (Android 7.0+, iOS 15.0+).

---

#### 3.3.-0.5 `package:flutter/material.dart` + `package:flutter/cupertino.dart` → `package:material_ui` + `package:cupertino_ui` (`v3.2.0 → v4.0.0`)

Flutter 3.47 decouples Material (and Cupertino) from the core SDK into standalone pub.dev packages (`material_ui`, `cupertino_ui`); `package:flutter/material.dart` is scheduled for formal deprecation in the Fall stable release. All OUDS Flutter packages now import `package:material_ui/material_ui.dart`. Public getters such as `OudsThemeContract.themeData`/`darkThemeData` now return `material_ui`'s `ThemeData`, a distinct type from Flutter SDK's `ThemeData`.

**Impact**: High (breaking — any app passing `themeData`/`darkThemeData` to a `flutter/material.dart`-based `MaterialApp`, or mixing OUDS widgets with `flutter/material.dart` types, fails to compile)

**Required actions:**

- Run `dart fix --apply --code=migrate_design_widgets` in your app (after `flutter pub add material_ui`, and `flutter pub add cupertino_ui` if you use Cupertino).
- Replace `GlobalMaterialLocalizations.delegate` / `GlobalCupertinoLocalizations.delegate` / `GlobalWidgetsLocalizations.delegate` (from `flutter_localizations`) with `...GlobalMaterialLocalizations.delegates` from `material_ui` — `flutter_localizations` still depends on the legacy `flutter/material.dart` and causes an ambiguous `GlobalMaterialLocalizations` import otherwise.
- Replace `GetMaterialApp` (GetX) or any other third-party app-root widget still tied to `flutter/material.dart` with the plain `MaterialApp` from `material_ui`, restoring GetX's imperative navigation via `navigatorKey: Get.key` and `navigatorObservers: [GetObserver()]`. There is no compatibility bridge for a legacy app root hosting modern `material_ui` children — `MaterialUiCompatibilityBridge` only supports the reverse (modern root, legacy child subtree).
- For other unmigrated third-party packages, wrap only their specific widget subtrees with `MaterialUiCompatibilityBridge` instead of replacing your whole app root.

---

#### 3.3.-0.4 Deprecated component APIs removed (`v3.2.0 → v4.0.0`)

Previously deprecated parameters and types are now removed from `ouds_core`.
They were removed in v4.0.0; update any remaining usage before upgrading.

- Replace `loader: Loader(...)` on `OudsButton`/`OudsNavigationButton` with
  `isLoading: true` or `false`. Loading progress values are no longer supported.
- Replace `OudsLink(layout: ...)` and the default constructor's `icon` with
  `OudsLink.previous`, `.next`, `.external`, or `.icon`. The default
  `OudsLink` constructor is text-only; `.icon` takes an `OudsIcon`.
- Replace chip `avatar` parameters with `.icon` constructors and move
  `contentDescription` to `OudsIcon(semanticsLabel: ...)`.
- Replace the internal `OudsListItemAssetBuilder.buildFlag` helper with
  `OudsFlag(countryCode)`.

**Impact**: Medium (breaking — old calls no longer compile)

---

#### 3.3.0 `OudsLink` → dedicated named constructors (`v1.3.1 → v2.0.0`)

The deprecated `layout` parameter and `OudsLinkLayout` were removed in
v4.0.0. The `Before` examples below are historical and do not compile on
v4.0.0.

**Before:**

```dart
OudsLink(
  label: 'Label',
  icon: 'assets/ic_heart.svg',
)

OudsLink(label: 'Label', layout: OudsLinkLayout.back)

OudsLink(label: 'Label', layout: OudsLinkLayout.next)
```

**After:**

```dart
OudsLink.icon(
  label: 'Label',
  icon: 'assets/ic_heart.svg',
  tinted: true,
)

OudsLink.previous(label: 'Label')

OudsLink.next(label: 'Label')

OudsLink.external(label: 'Label')
```

**Required actions:**

- Replace `OudsLink(icon: ...)` with `OudsLink.icon(icon: ..., tinted: ...)`.
- Replace `OudsLink(layout: OudsLinkLayout.back)` with `OudsLink.previous(...)`.
- Replace `OudsLink(layout: OudsLinkLayout.next)` with `OudsLink.next(...)`.
- Use `OudsLink.external(...)` for links navigating outside the current product, service or application.
- Text-only links keep using the default `OudsLink(...)` constructor unchanged.

---

#### 3.3.0bis Shared `OudsIcon` type replacing `OudsLinkIcon`, `OudsChipIcon`, `OudsTextInputPrefixIcon`, `OudsControlItemIcon` (`v2.1.0 → v3.0.0`)

Icon configuration (asset path, `tinted`, `backgroundColor`, `semanticsLabel`) is now expressed with a single shared `OudsIcon` class (`package:ouds_core/components/common/ouds_icon.dart`) used by `OudsButton`, `OudsLink`, `OudsFilterChip`, `OudsSuggestionChip`, `OudsTextInput`, `OudsPhoneNumberInput`, `OudsCheckboxItem`, `OudsRadioButtonItem` and `OudsSwitchButtonItem`. The component-specific `OudsLinkIcon`, `OudsChipIcon`, `OudsTextInputPrefixIcon` and `OudsControlItemIcon` classes are removed, and `OudsButton`'s standalone `tinted` parameter is removed (moved into `OudsIcon.tinted`). All these classes/components support tinting the icon: set `OudsIcon(tinted: false)` to keep the icon's original (multi-color) colors instead of the theme color.

**`OudsButton` — before/after:**

```dart
// Before
OudsButton(
  icon: 'assets/ic_heart.svg',
  tinted: false,
  onPressed: () {},
)

// After
OudsButton(
  icon: OudsIcon('assets/ic_heart.svg', tinted: false, backgroundColor: myBrandColor),
  onPressed: () {},
)
```

**`OudsLink` — before/after:**

```dart
// Before
OudsLink.icon(
  label: 'Label',
  icon: OudsLinkIcon('assets/ic_heart.svg', tinted: true),
  onPressed: () {},
)

// After
OudsLink.icon(
  label: 'Label',
  icon: OudsIcon('assets/ic_heart.svg', tinted: true),
  onPressed: () {},
)
```

**`OudsFilterChip` / `OudsSuggestionChip` — before/after:**

```dart
// Before
OudsFilterChip.icon(
  label: 'Label',
  icon: OudsChipIcon('assets/ic_chip_heart.svg', tinted: true),
  selected: true,
  onSelected: (bool selected) {},
)

// After
OudsFilterChip.icon(
  label: 'Label',
  icon: OudsIcon('assets/ic_chip_heart.svg', tinted: true),
  selected: true,
  onSelected: (bool selected) {},
)
```

**`OudsTextInput` / `OudsPhoneNumberInput` — before/after:**

`OudsInputDecoration`/`OudsFormInputDecoration.prefixIcon` and `suffixIcon` are no longer `String`/`VoidCallback` values. `prefixIcon` now takes an `OudsIcon` directly, and `suffixIcon` takes an `OudsTextInputSuffixIconButton` whose `icon` field is also an `OudsIcon` (its own `tinted` flag is removed — use `OudsIcon.tinted`, defaults to `true`). `onSuffixPressed` has been removed; use `OudsTextInputSuffixIconButton.onPressed` instead.

```dart
// Before
OudsInputDecoration(
  prefixIcon: 'assets/ic_heart.svg',
  suffixIcon: 'assets/ic_heart.svg',
  onSuffixPressed: () {},
)

// After
OudsInputDecoration(
  prefixIcon: OudsIcon('assets/ic_heart.svg', tinted: true),
  suffixIcon: OudsTextInputSuffixIconButton(
    icon: OudsIcon('assets/ic_heart.svg', tinted: true),
    onPressed: () {},
  ),
)
```

**`OudsCheckboxItem` / `OudsRadioButtonItem` / `OudsSwitchButtonItem` — before/after:**

```dart
// Before
OudsCheckboxItem(
  title: 'Label',
  icon: OudsControlItemIcon('assets/ic_heart.svg', tinted: true),
  value: true,
  onChanged: (value) {},
)

// After
OudsCheckboxItem(
  title: 'Label',
  icon: OudsIcon('assets/ic_heart.svg', tinted: true),
  value: true,
  onChanged: (value) {},
)
```

**Required actions:**

- Import `package:ouds_core/components/common/ouds_icon.dart`.
- Replace `OudsLinkIcon(...)`, `OudsChipIcon(...)`, `OudsTextInputPrefixIcon(icon: ...)` and `OudsControlItemIcon(...)` with `OudsIcon(...)` — the constructor signature (asset path as first positional argument, `tinted`, `backgroundColor`) is unchanged.
- On `OudsButton`/`OudsButton.small`, move the `tinted` value inside `OudsIcon(tinted: ...)`; provide `backgroundColor` on `OudsIcon` when `tinted: false` so the icon remains visible.
- On `OudsTextInputSuffixIconButton`, move the `tinted` value inside the nested `OudsIcon`.
- Move `onSuffixPressed` into `OudsTextInputSuffixIconButton.onPressed`.
- On `OudsCheckboxItem`, `OudsRadioButtonItem` and `OudsSwitchButtonItem`, replace `OudsControlItemIcon(...)` with `OudsIcon(...)`.
- Optionally use the new `semanticsLabel` parameter on `OudsIcon` where relevant.

---

#### 3.3.0quater `OudsIconStatus.Neutral`/`Accent` — added `tinted`, `backgroundColor` and `semanticsLabel` (`v2.1.0 → v3.0.0`, non-breaking)

`OudsIconStatus.Neutral` and `OudsIconStatus.Accent` (used by `OudsBadge`/`OudsTag` custom icon statuses) gained `tinted` (default `true`), `backgroundColor` (applied only when `tinted: false`) and `semanticsLabel` parameters, mirroring the same tinting model as `OudsIcon`. This is additive and non-breaking — existing `Neutral(icon: ...)`/`Accent(icon: ...)` calls keep working unchanged.

```dart
// Before — icon only
OudsBadge.icon(status: Accent(icon: 'assets/heart.svg'));

// After — optional tinting/background/accessibility control
OudsBadge.icon(
  status: Accent(
    icon: 'assets/heart.svg',
    tinted: false,
    backgroundColor: Colors.white,
    semanticsLabel: 'Favorite',
  ),
);
```

**Required actions:**

- None — this is optional. Add `tinted`, `backgroundColor` and `semanticsLabel` on `Neutral`/`Accent` only if you need untinted multi-color icons or a custom accessibility label.

---

#### 3.3.0quinquies `OudsProgressIndicator` — `semanticLabel` renamed to `semanticsLabel` and helper text API refactored (`v2.1.0 → v3.0.0`)

The accessibility label parameter shared by `OudsCircularProgressIndicator` and `OudsLinearProgressIndicator` is renamed from `semanticLabel` to `semanticsLabel`, to match Flutter's own naming convention. Additionally, `OudsLinearProgressIndicator`'s standalone `helperText` / `helperTextAlignment` / `percentage` / `spaceBeforePercentage` parameters are replaced by a single `helperText: OudsLinearProgressIndicatorHelperText` object, and `OudsCircularProgressIndicator` gains the same kind of optional helper text (always centered). The `OudsProgressIndicatorHelperTextAlignment` enum values `left`/`right` are renamed to `start`/`end`.

**`OudsLinearProgressIndicator` — before/after:**

```dart
// Before
OudsLinearProgressIndicator(
  value: 0.75,
  semanticLabel: 'Upload progress',
  helperText: 'Uploading file',
  helperTextAlignment: OudsProgressIndicatorHelperTextAlignment.center,
  percentage: false,
  spaceBeforePercentage: false,
)

// After
OudsLinearProgressIndicator(
  value: 0.75,
  semanticsLabel: 'Upload progress',
  helperText: OudsLinearProgressIndicatorHelperText(
    label: 'Uploading file',
    labelAlignment: OudsProgressIndicatorHelperTextAlignment.end,
  ),
)
```

**Required actions:**

- Rename `semanticLabel` to `semanticsLabel` on progress indicators.
- Replace `helperText: 'my text'` with `helperText: OudsLinearProgressIndicatorHelperText(label: 'my text', progress: false)`.
- Replace `percentage: true` with `helperText: OudsLinearProgressIndicatorHelperText()` (percentage is shown by default, centered) or explicitly set `progress: true`.
- Replace `helperTextAlignment` with `OudsLinearProgressIndicatorHelperText.labelAlignment` / `progressAlignment`.
- Replace `.left` with `.start` and `.right` with `.end` in `OudsProgressIndicatorHelperTextAlignment`.

---

#### 3.3.0sexies List item icon slots — `Accent` status removed (`v3.1.0 → v3.2.0`, breaking)

The leading and trailing icon slots of the list item family no longer accept the `Accent` icon status, in line with the OUDS Android list item icon statuses. Passing `Accent` now throws an `AssertionError` in debug builds.

**Before:**

```dart
OudsListItemLeadingIcon(Accent(icon: 'assets/icons/star.svg'))
OudsSmallListItemTrailingIcon(Accent(icon: 'assets/icons/star.svg'))
```

**After:**

```dart
OudsListItemLeadingIcon(Neutral(icon: 'assets/icons/star.svg'))
OudsSmallListItemTrailingIcon(Neutral(icon: 'assets/icons/star.svg'))
```

**Required actions:**

- Replace `Accent(icon: ...)` with `Neutral(icon: ...)` in all list item leading and trailing icon slots.

---

#### 3.3.0septies List item — `Text`, `Flag` and `Avatar` leading/trailing slots removed (`v3.1.0 → v3.2.0`, breaking)

The `OudsListItemLeadingText`, `OudsListItemLeadingFlag`, `OudsListItemLeadingAvatar`, `OudsListItemTrailingFlag` and `OudsListItemTrailingAvatar` slots have been removed. Use the new generic content slots `OudsListItemLeadingContent` and `OudsListItemTrailingContent` instead: they accept a builder receiving the current `OudsListItemControlState`, so any widget (text, flag, avatar, …) can be rendered with knowledge of the list item enabled state. The `flag` and `avatar` slots are temporarily removed and will be reintroduced in v1.0 alongside the `OudsFlag`/`OudsAvatar` components.

**Before:**

```dart
OudsListItem(
  leading: OudsListItemLeadingText('99€', extraLabel: 'TTC', style: OudsListItemTextStyle.labelStrong),
  trailing: OudsListItemTrailingFlag(OudsFlag('fr')),
)
OudsListItem(
  leading: OudsListItemLeadingAvatar(OudsAvatar(monogram: 'JD')),
)
```

**After:**

```dart
OudsListItem(
  leading: OudsListItemLeadingContent((context, state) => Text('99€')),
  trailing: OudsListItemTrailingContent((context, state) => OudsFlag('fr')),
)
OudsListItem(
  leading: OudsListItemLeadingContent((context, state) => OudsAvatar(monogram: 'JD')),
)
```

**Required actions:**

- Replace `OudsListItemLeadingText` / `OudsListItemLeadingFlag` / `OudsListItemLeadingAvatar` with `OudsListItemLeadingContent((context, state) => ...)`.
- Replace `OudsListItemTrailingFlag` / `OudsListItemTrailingAvatar` with `OudsListItemTrailingContent((context, state) => ...)`.

Non-breaking list item additions in `v3.1.0 → v3.2.0` (no migration needed): `OudsListItem.labelContent`/`OudsCardItem.labelContent` constructors, `belowTextContent`/`bottomContent` slots (Default size only), `OudsSmallListItemTrailingBadge`/`OudsSmallListItemTrailingTag` on `OudsSmallListItem` and `OudsSmallCardItem`, and a `skeleton` parameter on the four list item widgets.

---

#### 3.3.0octies List item — asynchronous image support (`v3.1.0 → v3.2.0`, non-breaking)

The image slots of `OudsListItem`, `OudsSmallListItem`, `OudsCardItem` and `OudsSmallCardItem` (`OudsListItemLeadingImage`/`OudsListItemTrailingImage`, `OudsSmallListItemLeadingImage`/`OudsSmallListItemTrailingImage`) now accept images loaded asynchronously. A new named constructor is available on each slot class, alongside the existing asset constructor:

- `.provider(provider: ...)` — accepts any `ImageProvider` (`NetworkImage`, `MemoryImage`, or a provider supplied by the app, e.g. from a caching library) — the Flutter counterpart of passing an async `Painter` on Android

It accepts an optional `placeholder` widget, displayed while the image is loading **and** if loading fails. When `placeholder` is `null`, the image background color (brand-primary surface) shows through as a plain placeholder. Token sizes, format ratio and rounded style apply exactly as for asset images. This is additive and non-breaking — existing `asset:` usages keep working unchanged.

```dart
// Before — local asset only
OudsListItem(
  label: 'Product',
  leading: OudsListItemLeadingImage(asset: 'assets/photo.jpg'),
);

// After — image from the network, with a custom placeholder
OudsListItem(
  label: 'Product',
  leading: OudsListItemLeadingImage.provider(
    provider: NetworkImage('https://example.com/photo.jpg'),
    semanticsLabel: 'Product photo',
    placeholder: Image.asset('assets/placeholder.jpg'),
  ),
);

// Or from any other ImageProvider (memory, file, app-provided caching library)
OudsListItem(
  label: 'Product',
  leading: OudsListItemLeadingImage.provider(
    provider: MemoryImage(bytes),
    placeholder: const ColoredBox(color: Color(0xFFEFEFEF)),
  ),
);
**Required actions:**

- None — this is optional. Use `.provider` when you need to display images loaded from outside the app, and `placeholder` to customize what is shown while loading or on error.

---

#### 3.3.0bis `OudsFilterChip` → `avatar` removed in v4.0.0; use `OudsFilterChip.icon` (`v1.3.1 → v2.0.0`)

The `avatar` parameter was removed in v4.0.0. The `Before` example below is
historical and does not compile on v4.0.0.

**Before:**

```dart
OudsFilterChip(
  label: 'Label',
  avatar: 'assets/ic_chip_heart.svg',
  selected: true,
  onSelected: (bool selected) {},
)
```

**After:**

```dart
OudsFilterChip.icon(
  label: 'Label',
  icon: 'assets/ic_chip_heart.svg',
  selected: true,
  onSelected: (bool selected) {},
)
```

**Required actions:**

- Replace `OudsFilterChip(avatar: ...)` with `OudsFilterChip.icon(icon: ...)`.
- Text-only filter chips keep using the default `OudsFilterChip(...)` constructor unchanged.

---

#### 3.3.0ter `OudsSuggestionChip` → `avatar` removed in v4.0.0; use `OudsSuggestionChip.icon` (`v1.3.1 → v2.0.0`)

The `avatar` parameter was removed in v4.0.0. The `Before` example below is
historical and does not compile on v4.0.0.

**Before:**

```dart
OudsSuggestionChip(
  label: 'Label',
  avatar: 'assets/ic_chip_heart.svg',
  onPressed: () {},
)
```

**After:**

```dart
OudsSuggestionChip.icon(
  label: 'Label',
  icon: 'assets/ic_chip_heart.svg',
  tinted: true,
  onPressed: () {},
)
```

**Required actions:**

- Replace `OudsSuggestionChip(avatar: ...)` with `OudsSuggestionChip.icon(icon: ...)`.
- Text-only suggestion chips keep using the default `OudsSuggestionChip(...)` constructor unchanged.

---

#### 3.3.1 `OudsTag` → named constructors (`v1.2.x` → `v1.3.0`)

**Before:**

```dart
OudsTag(
  label: 'My Tag',
  status: OudsTagStatus.positive,
  size: OudsTagSize.small,
)

OudsTag(
  label: 'Custom',
  layout: OudsTagLayout.textAndIcon,
  status: OudsTagStatus.neutral,
  icon: 'assets/custom_icon.svg',
)
```

**After:**

```dart
OudsTag.text(
  label: 'My Tag',
  status: Positive(),
  size: OudsTagSize.small,
)

OudsTag.icon(
  label: 'Custom',
  status: Neutral(icon: 'assets/custom_icon.svg'),
)
```

**Required actions:**

- Replace `OudsTag(...)` with `OudsTag.text(...)`, `OudsTag.icon(...)`, or `OudsTag.bullet(...)`.
- Replace `OudsTagStatus` enum values with `OudsIconStatus` classes.
- Remove `layout` and `icon` parameters — move the icon into `Accent(icon: ...)` or `Neutral(icon: ...)`.

**Status mapping:**

| Old | New |
|-----|-----|
| `OudsTagStatus.positive` | `Positive()` |
| `OudsTagStatus.negative` | `Negative()` |
| `OudsTagStatus.info` | `Info()` |
| `OudsTagStatus.warning` | `Warning()` |
| `OudsTagStatus.accent` | `Accent()` |
| `OudsTagStatus.neutral` | `Neutral()` |

---

#### 3.3.2 `OudsBadge` → named constructors (`v1.2.x` → `v1.3.0`)

**Before:**

```dart
OudsBadge(
  status: OudsBadgeStatus.positive,
  size: OudsBadgeSize.medium,
)

OudsBadge(
  status: OudsBadgeStatus.negative,
  size: OudsBadgeSize.large,
  label: '5',
)
```

**After:**

```dart
OudsBadge.standard(
  status: Positive(),
  size: OudsBadgeSize.medium,
)

OudsBadge.count(
  status: Negative(),
  size: OudsBadgeSize.large,
  label: '5',
)
```

**Required actions:**

- Replace `OudsBadge(...)` with `OudsBadge.standard(...)`, `OudsBadge.count(...)`, or `OudsBadge.icon(...)`.
- Replace `OudsBadgeStatus` with `OudsIconStatus` classes (same mapping as `OudsTag`).
- Remove the `icon` parameter — icon is now derived from `status`.

---

#### 3.3.3 Remove `OudsTagConfig` from `OudsThemeConfigModel` (`v1.1.x` → `v1.2.0`)

**Before:**

```dart
OudsThemeConfigModel(
  tag: OudsTagConfig(roundedCorners: true),
  child: MyApp(),
)
```

**After:**

```dart
OudsThemeConfigModel(
  child: MyApp(),
)

OudsTag.text(
  label: 'My Tag',
  roundedCorners: true,
  status: Positive(),
)
```

**Required actions:**

- Remove `tag: OudsTagConfig(...)` from `OudsThemeConfigModel`.
- Move tag corner styling to the widget itself via `roundedCorners`.

---

#### 3.3.4 `OrangeTheme` deprecation (`v1.0.0` → `v1.1.1`)

`MIGRATION.md` documents a move from `OrangeTheme` to `OudsOrangeTheme`.

Use `MIGRATION.md` as source of truth, but verify the currently available theme API in the repository first — the current codebase exposes `OrangeTheme` via `ouds_theme_orange/lib/orange_theme.dart`.

**Migration-safe approach:**

1. Inspect the imports and currently installed package version.
2. Align the code with the version actually installed.
3. Do not blindly apply this step without confirming the theme API surface.

---

### 3.4 Medium and low impact migrations

#### `OudsButton` full width by default (`v1.0.0` → `v1.1.1`)

If legacy UI relied on content-sized buttons, constrain width explicitly:

```dart
SizedBox(
  width: 200,
  child: OudsButton(
    label: 'Click me',
    onPressed: () {},
    appearance: OudsButtonAppearance.defaultAppearance,
  ),
)
```

Alternative: `IntrinsicWidth` wrapper.

#### `OudsPinCodeInput.keyboardType` (`v1.2.0` → `v1.3.0`)

Additive, not breaking:

```dart
OudsPinCodeInput(
  controllers: List.generate(6, (_) => TextEditingController()),
  keyboardType: OudsPinCodeKeyboardType.alphanumeric,
)
```

If not needed, keep the default numeric behavior.

#### Token updates

When the migration guide mentions token updates:

- review any custom theme overrides,
- verify that component-specific overrides still apply,
- do **not** manually edit generated token files.

---

### 3.5 New components introduced by version

#### `v2.1.0 → v3.0.0`

| Component | Class |
|-----------|-------|
| List item | `OudsListItem`, `OudsSmallListItem`, `OudsCardItem`, `OudsSmallCardItem` |
| Shared icon | `OudsIcon` (replaces `OudsLinkIcon` / `OudsChipIcon` / `OudsTextInputPrefixIcon` / `OudsControlItemIcon`) |

#### `v2.0.0 → v2.1.0`

| Component | Class |
|-----------|-------|
| Navigation button | `OudsNavigationButton` |
| Circular progress indicator | `OudsCircularProgressIndicator` |
| Linear progress indicator | `OudsLinearProgressIndicator` |

#### `v1.2.0 → v1.3.0`

| Component | Class |
|-----------|-------|
| Bottom Sheet | `OudsBottomSheetScaffold`, `OudsModalBottomSheet` |
| Alert Message | `OudsAlertMessage` |
| Inline Alert | `OudsInlineAlert` |

#### `v1.1.x → v1.2.0`

| Component | Class |
|-----------|-------|
| Toolbar Top | `OudsToolbarTop` |
| Top App Bar | `OudsTopAppBar` |

#### `v1.0.0 → v1.1.1`

| Component | Class |
|-----------|-------|
| Navigation Bar | `OudsNavigationBar` |
| Bottom Navigation | `OudsBottomBar` |
| Navigation Bar Item | `OudsNavigationBarItem` |

---

### 3.6 Migration workflow for code changes

When performing a version-to-version migration:

1. Search for deprecated symbols:
   - `OudsTag(`
   - `OudsBadge(`
   - `OudsTagStatus`
   - `OudsBadgeStatus`
   - `OudsTagConfig`
2. Replace APIs using the before/after mappings in §3.3.
3. Update related demo screens if public APIs changed.
4. Update dartdoc examples if they still show deprecated usage.
5. Run the required verification steps:

```bash
dart format .
flutter analyze --no-pub
(cd app && flutter test)
(cd ouds_core && flutter test)
```

Also run tests in every other modified package that has a `test/` directory.

---

## Support

If a migration is unclear or incomplete:

- read `MIGRATION.md` first,
- inspect current implementations in `ouds_core/lib/components/` and theme packages,
- then use the repository support channels documented in `MIGRATION.md`:
  - GitHub issues
  - GitHub discussions
  - `.github/MAINTAINERS.md`
