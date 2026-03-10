import 'environment.dart';

abstract class AppConfig {
  static late final Environment env;

  /// Initialize environment variables.
  /// This function should be called in the main function.
  static void init(String? appFlavor) {
    env = Environment.values.firstWhere(
      (e) => e.name == appFlavor,
      orElse: () => Environment.staging
    );
  }
}
