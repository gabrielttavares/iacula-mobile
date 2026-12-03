/// Sentry DSN for crash reporting. A DSN only allows sending events, so it is
/// safe to ship in the app. Override per build with --dart-define=SENTRY_DSN=...
/// Crash reporting stays off while this is empty.
const String sentryDsn = String.fromEnvironment('SENTRY_DSN', defaultValue: '');
