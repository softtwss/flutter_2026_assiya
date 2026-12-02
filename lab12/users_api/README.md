# Practice 13 — Where Things Go

## Objective

Improve the architecture, maintainability and testability of the Users API application developed in Practice 12.

## Level 1 — Feature-first Architecture

- Organized files into core and feature directories.
- Separated UI, business logic and data access.
- Added a layer validation script.

## Level 2 — Dependency Injection

- Defined the UserRepository interface.
- Implemented HttpUserRepository and FakeUserRepository.
- Injected the repository into UsersModel.
- Demonstrated fake data without an internet connection.

## Level 3 — Testing

Implemented automated tests for:

- JSON parsing and invalid data types.
- Successful and failed user loading.
- HTTP 404 and 500 responses.
- Network connection errors.
- Error screen and Retry button.
- Invalid latitude regression.

## Level 4 — Small Widgets

Extracted reusable widgets, including UsersHeader, UserTile, ErrorView, EmptyView and OfflineBanner.

All 18 checked build methods contain no more than 60 lines.

## Level 5 — Debugging and Code Quality

- Added validation for invalid latitude values.
- Added a regression test.
- Enabled avoid_print and unawaited_futures lint rules.
- Formatted and analyzed the source code.

## Verification

| Check | Result |
|---|---|
| Dart format | Completed |
| Flutter analyze | No issues found |
| Layer check | No violations reported |
| Automated tests | 10/10 passed |
| Build method length | 18/18 passed |

## Run the project

```bash
flutter pub get
flutter run
```

## Run verification

```bash
dart format .
flutter analyze
./tool/check_layers.sh
flutter test
```

## Conclusion

The application now has a modular architecture, interchangeable repositories, reusable widgets and automated tests. The functionality developed in Practice 12 is preserved.