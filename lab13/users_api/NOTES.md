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