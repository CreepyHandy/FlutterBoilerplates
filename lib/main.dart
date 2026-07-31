import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app.dart';
import 'core/utils/logger.dart';
import 'flavors.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  F.appFlavor = Flavor.values.firstWhere(
    (element) => element.name == appFlavor,
  );

  AppLogger.info('Launching application under flavor: ${F.name}');

  final envFile = F.appFlavor == Flavor.staging ? '.env.staging' : '.env.production';
  await dotenv.load(fileName: envFile);
  
  AppLogger.debug('Loaded environment config file successfully: $envFile');

  runApp(const App());
}
