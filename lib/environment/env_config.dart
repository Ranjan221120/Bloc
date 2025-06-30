enum Environment { dev, staging, prod }

class EnvConfig {
  // it is a singleton where we can access the current environment
  final Environment env;
  static late String baseUrl;
  static late String envName;
  static EnvConfig? _instance; // it is used

  // by adding "._internal()" in constructor become private constructor
  /*EnvConfig._internal() {
    print("EnvConfig instance created");
  }*/

  // by adding "._" in parameterized constructor become private parameterized constructor
  EnvConfig._({required this.env});

  // Factory Constructor: it return the same instance but not create new instance.
  factory EnvConfig({required Environment env}) {
    _instance ??= EnvConfig._(env: env);
    return _instance!;
  }

  static EnvConfig get instance {
    if (_instance == null) {
      throw Exception("Environment is not initialized");
    }
    return _instance!;
  }

  static setUpEnv() {
    switch (instance.env) {
      case Environment.staging:
        baseUrl = "https://staging.url/api";
        envName = "Staging";
        break;
      case Environment.prod:
        baseUrl = "https://prod.url/api";
        envName = "Production";
        break;
      default:
        baseUrl = "https://staging.url/api";
        envName = "Development";
    }
  }
}
