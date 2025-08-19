import 'package:flutter/material.dart';

import 'core/dependency_injection.dart';
import 'app/app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Setup dependency injection terlebih dahulu
  await setupDependencyInjection();

  runApp(const MyApp());
}
