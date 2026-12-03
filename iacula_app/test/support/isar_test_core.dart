import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:isar_community/isar.dart';
import 'package:path/path.dart' as p;

/// Loads the macOS Isar core that ships with isar_community_flutter_libs,
/// so host tests use the same native version as the app.
Future<void> initializeIsarCoreForTests() async {
  final packageConfigFile = File(
    p.join(Directory.current.path, '.dart_tool', 'package_config.json'),
  );
  final packageConfig =
      jsonDecode(await packageConfigFile.readAsString())
          as Map<String, dynamic>;
  final isarLibsPackage = (packageConfig['packages'] as List<dynamic>)
      .cast<Map<String, dynamic>>()
      .firstWhere(
        (package) => package['name'] == 'isar_community_flutter_libs',
      );
  final pluginRoot = packageConfigFile.uri
      .resolve(isarLibsPackage['rootUri'] as String)
      .toFilePath();
  await Isar.initializeIsarCore(
    libraries: {Abi.current(): p.join(pluginRoot, 'macos', 'libisar.dylib')},
  );
}
