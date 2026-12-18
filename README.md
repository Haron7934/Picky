# PICKY Flutter starter

PICKY is a bilingual (Korean/English) playful decision and party-game app.

## Requirements
- Flutter stable SDK
- Android Studio / Xcode for device builds

## Run
```bash
flutter pub get
flutter run
```

## Current scope
- Crazy purple/yellow visual direction
- Home screen with six categories
- Korean/English home-screen toggle
- Tappable category placeholder screens

## Next implementation steps
1. Add localization using Flutter's `gen_l10n` workflow.
2. Implement shared participant registration (manual + speech input).
3. Build the randomization/game engine.
4. Add country-specific lottery rules after verifying official sources.
5. Add backend rooms for multi-device sessions.
