# Flutter Release Kit

**Push a branch, ship an app.** A ready-to-copy CI/CD setup for Flutter: checks on every PR, tester builds from `staging`, store releases from `main`, and over-the-air fixes from `patch`.

Built from the pipelines I run for apps live on the App Store and Google Play. This repo uses a small demo app, so you can read every line and copy what you need.

```mermaid
flowchart LR
  PR[Pull request] --> C[Checks<br/>format · analyze · test]
  S[staging] --> FA[Android → Firebase testers]
  S --> TF[iOS → TestFlight]
  M[main] --> SR[Shorebird release]
  SR --> GP[Google Play internal]
  SR --> AS[App Store Connect]
  P[patch] --> OTA[Shorebird OTA patch<br/>iOS + Android]
```

## Branches

| Branch | Workflow | What happens | Time |
|---|---|---|---|
| PR, `main` | [`checks.yml`](.github/workflows/checks.yml) | `dart format`, `flutter analyze`, `flutter test` + coverage | ~3 min |
| `staging` | [`staging.yml`](.github/workflows/staging.yml) | APK → Firebase App Distribution, IPA → TestFlight | ~15 min |
| `main` | [`release.yml`](.github/workflows/release.yml) | Signed Shorebird release → Play internal + App Store Connect | ~25 min |
| `patch` | [`patch.yml`](.github/workflows/patch.yml) | Shorebird patch on both platforms. No store review | ~8 min |

Every job posts ✅ or ❌ to Slack or Discord if `NOTIFY_WEBHOOK` is set.

## What's inside

```
.github/
  actions/setup-app/   Flutter pinned in .flutter-version, Java, Ruby, pub get
  actions/notify/      Slack / Discord message, skips if no webhook
  workflows/           checks · staging · release · patch
android/fastlane/      internal upload, promote to production
ios/fastlane/          match signing, beta (TestFlight), release (Shorebird)
config/                staging.json · prod.json, passed with --dart-define-from-file
scripts/               android-signing.sh: keystore + key.properties from secrets
lib/release/           demo screen: env, version, build and live patch number
```

## Design choices

- **One Flutter version everywhere.** `.flutter-version` is read by CI, so local and CI builds match.
- **Build number = run number.** Every CI build is unique, no manual bumps.
- **Env by config file, not flavors.** `--dart-define-from-file=config/<env>.json` keeps the native projects simple.
- **Releases never cancel halfway.** `cancel-in-progress: false` on release and patch, so an upload is never cut off.
- **Secrets never touch the repo.** The keystore and `key.properties` are written at runtime; `.gitignore` blocks them.
- **Patches go to the exact release.** Shorebird patches `latest` by default, or a version you pick when running it by hand.

## Use it in your app

1. Copy `.github/`, `scripts/`, `config/`, `Gemfile` and the two `fastlane/` folders.
2. Change the IDs: `android/fastlane/Appfile`, `ios/fastlane/Appfile`, `Matchfile`, `ios/ExportOptions.plist`.
3. Run `shorebird init` once to fill in `shorebird.yaml`.
4. Add the Android signing block from [`android/app/build.gradle.kts`](android/app/build.gradle.kts).
5. Add the secrets below and set the repository variable `STORE_RELEASES=true`, then push to `staging`.

> Store workflows are **off until you opt in** with `STORE_RELEASES`, so a fresh copy never fails on missing secrets. Checks always run.

### Secrets

| Secret | Used for | How to get it |
|---|---|---|
| `ANDROID_KEYSTORE_BASE64` | Android signing | `base64 -i upload-keystore.jks` |
| `ANDROID_KEY_PROPERTIES` | Android signing | `storePassword=…` `keyPassword=…` `keyAlias=…` (one per line) |
| `PLAY_SERVICE_ACCOUNT` | Play upload | Play Console → API access → service account JSON |
| `FIREBASE_SERVICE_ACCOUNT` | Tester builds | Firebase → service account with App Distribution Admin |
| `ASC_KEY_ID`, `ASC_ISSUER_ID`, `ASC_KEY_P8` | App Store Connect | Users and Access → Integrations → API key (`.p8` as base64) |
| `MATCH_GIT_URL`, `MATCH_PASSWORD`, `MATCH_GIT_BASIC_AUTHORIZATION` | iOS signing | `fastlane match init`, private certs repo |
| `SHOREBIRD_TOKEN` | Releases and patches | `shorebird login:ci` |
| `NOTIFY_WEBHOOK` *(optional)* | Alerts | Slack or Discord incoming webhook |

Repository variables: `STORE_RELEASES=true`, `FIREBASE_ANDROID_APP_ID`.

## Run it locally

```bash
flutter test
flutter run --dart-define-from-file=config/staging.json
```

## Author

**Tambu Lih Junior (Xarckeys)**, lead mobile developer. More at [tambulih.dev](https://tambulih.dev).

## License

MIT
