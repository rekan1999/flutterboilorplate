# Flutter Boilerplate

Reusable Flutter starter with the pieces that are usually repeated for every new project:

- Riverpod-based app state and sample feature logic
- GoRouter-based navigation shell
- English and Arabic localization with automatic RTL layout support
- Central light, dark, and system themes
- Global Cairo font wiring through both themes
- Runtime app configuration from a single JSON file
- Persisted theme mode and locale using shared preferences
- Global reusable widgets in `lib/core/widgets` for cards, buttons, and text fields

Read `docs/boilerplate_guide.md` for a layer-by-layer explanation of how the boilerplate works.

## Quick Start

1. Run `flutter pub get`.
2. Edit `assets/config/app_config.json` for project branding, default locale, and seed color.
3. Replace the sample home feature in `lib/features` with your own modules.
4. Keep the app shell, settings provider, theme, and localization files as the reusable base.

## Main Files

- `assets/config/app_config.json`: starter app name, locale defaults, theme seed, and hero copy
- `lib/app`: root app widget and global providers
- `lib/app/router`: centralized `go_router` configuration
- `lib/core/config`: runtime config model and loader
- `lib/core/theme`: shared theme factory
- `lib/core/widgets`: reusable project-wide UI primitives
- `lib/features/home`: sample feature and UI shell
- `lib/features/home/presentation/components`: reusable UI pieces for the sample feature
- `lib/l10n`: English and Arabic translations

## Validation

- `flutter analyze`
- `flutter test`
