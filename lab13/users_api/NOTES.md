# Practice 13 — Development Notes

## Architecture

The previous application already used a feature-first structure. The existing architecture was improved by separating responsibilities and extracting reusable widgets.

## Dependency Injection

UsersModel receives a UserRepository through its constructor. This allows switching between HTTP and fake implementations without changing the UI or business logic.

FakeUserRepository provides two sample users: Alice Johnson and Bob Smith.

## Testing

MockClient simulates HTTP responses without accessing a real server. FakeUserRepository allows testing successful and failed loading independently of the network.

All 10 automated tests passed.

## Debugging

The latitude field is expected to be a String in the API response. An unexpected numeric value can cause a TypeError.

Repository validation converts invalid latitude data into BadResponseException. A regression test verifies this behavior.

## Code Quality

- Feature-first organization.
- Dependency injection.
- Reusable widgets.
- Maximum 60 lines per checked build method.
- Static analysis without reported issues.

## Remaining Experimental Verification

Intentional test failures, runtime stack trace capture and DevTools rebuild tracking have not been documented.
## Practice 14 — Release Notes

### Application identity

The application ID was changed to kz.kbtu.assiya.usersapi.
The final application version is 1.0.1+2.

The About screen displays the application version, build
number, application ID, build mode, environment, API host,
developer information and licenses.

### Signing and security

An upload keystore was generated using keytool.
The release build uses the release signing configuration.

The keystore is stored outside the Git repository.
The key.properties file, keystore and release archives
are excluded from Git.

The first release build failed because of an incorrect
keystore password configuration. After correcting
key.properties, the release build succeeded.

The keytool JAR verification method did not recognize
the APK signature format. Android apksigner was used
for signature verification.

Losing the signing key can prevent future updates.
If both the signing key and its password are compromised,
an attacker may be able to sign unauthorized APKs.

Google Play App Signing separates the upload key
from the application signing key.

If a secret is committed, it must be rotated and removed
from Git history using git-filter-repo.

### Environment configuration

Local, staging and production configurations are stored
in JSON files. Environment values are centralized in
lib/core/env.dart.

The developer host switch is available only in debug mode.

### Branding

Custom launcher icons, adaptive Android icons and splash
screens were generated for Android and iOS.

### Release optimization

The ARM64 release APK is approximately 88% smaller
than the universal debug APK.

The initial ABI-specific build number was 2002.
The Gradle ABI version-code adjustment was disabled
to restore build number 2.

### Debug symbols

Release symbols are archived locally in releases/1.0.1+2/.

Example command for decoding an obfuscated stack trace:

```bash
flutter symbolize -i crash.txt -d releases/1.0.1+2/symbols/app.android-arm64.symbols
```

### Verification

- [x] Flutter analyze passed
- [x] All 10 tests passed
- [x] Architecture layer check passed
- [x] Signed release APK built
- [x] ABI-specific APKs built
- [x] Debug symbols archived
- [x] Android App Bundle built
- [x] Release APK installed on Pixel 7 emulator
- [x] GitHub Release published
- [ ] Physical Android device verification
- [ ] Remaining intentional failure experiments

