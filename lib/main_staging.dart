import 'app/flavors/flavor_config.dart';
import 'bootstrap.dart';

Future<void> main() async {
  FlavorConfig.initialize(AppFlavor.staging);
  await bootstrap();
}

