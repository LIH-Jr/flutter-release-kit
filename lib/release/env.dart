/// Set at build time: `--dart-define-from-file=config/<env>.json`.
class Env {
  const Env._();

  static const name = String.fromEnvironment('APP_ENV', defaultValue: 'local');
  static const apiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'http://localhost:8080',
  );

  static bool get isProd => name == 'prod';
}
