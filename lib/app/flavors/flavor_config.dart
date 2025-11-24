enum AppFlavor { dev, staging, prod }

class FlavorConfig {
  const FlavorConfig._(this.appFlavor);

  final AppFlavor appFlavor;

  static FlavorConfig? _instance;

  static FlavorConfig get instance =>
      _instance ?? const FlavorConfig._(AppFlavor.prod);

  static void initialize(AppFlavor flavor) {
    _instance = FlavorConfig._(flavor);
  }

  String get name => switch (appFlavor) {
        AppFlavor.dev => 'dev',
        AppFlavor.staging => 'staging',
        AppFlavor.prod => 'prod',
      };

  bool get isDev => appFlavor == AppFlavor.dev;
  bool get isStaging => appFlavor == AppFlavor.staging;
  bool get isProd => appFlavor == AppFlavor.prod;

  String get appTitle =>
      isProd ? 'Tic Tac Toe' : 'Tic Tac Toe (${name.toUpperCase()})';
}

