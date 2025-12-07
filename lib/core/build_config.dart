class BuildConfig {
  static const String appName = String.fromEnvironment(
    'APP_NAME',
    defaultValue: 'BRAVOO',
  );

  static const String appVersion = String.fromEnvironment(
    'APP_VERSION',
    defaultValue: '1.0.0',
  );

  static const String appBuildNumber = String.fromEnvironment(
    'APP_BUILD_NUMBER',
    defaultValue: '1',
  );
}
