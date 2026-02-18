enum Environment { dev, qa, prod }

class AppEnvironment {
  static Environment _environment = Environment.dev;

  static void set(Environment env) {
    _environment = env;
  }

  static Environment get current => _environment;

  static String get baseUrl {
    switch (_environment) {
      case Environment.dev:
        return "https://dev-api.example.com/";
      case Environment.qa:
        return "https://qa-api.example.com/";
      case Environment.prod:
        return "https://api.example.com/";
    }
  }

  static bool get isDev => _environment == Environment.dev;
}
