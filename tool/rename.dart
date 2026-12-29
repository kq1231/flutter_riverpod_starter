// Turns a copy of this starter into a new app. Run it once, from the root:
//   dart tool/rename.dart com.example.my_app "My App"
import 'dart:io';

const oldPackage = 'flutter_riverpod_starter';
const oldAndroidId = 'com.example.flutter_riverpod_starter';
const oldIosId = 'com.example.flutterRiverpodStarter';
const oldTitle = 'Flutter Riverpod Starter';

void main(List<String> args) {
  final id = args.firstOrNull ?? '';
  if (args.length != 2 ||
      !RegExp(r'^[a-z][a-z0-9_]*(\.[a-z][a-z0-9_]*)+$').hasMatch(id) ||
      !RegExp(r'^[\w .-]+$', unicode: true).hasMatch(args[1])) {
    stderr.writeln(
      'Usage: dart tool/rename.dart com.example.my_app "My App"\n'
      'The id is lowercase words with dots; the title is letters, digits, '
      'spaces, dots and hyphens.',
    );
    exit(64);
  }
  final title = args[1];
  final package = id.split('.').last;
  // iOS allows no underscore: my_app becomes myApp, as in `flutter create`.
  final iosId = id.replaceAllMapped(
    RegExp('_+([a-z0-9]?)'),
    (match) => match[1]!.toUpperCase(),
  );

  final files = [
    File('pubspec.yaml'),
    File('README.md'),
    File('android/app/build.gradle.kts'),
    File('android/app/src/main/AndroidManifest.xml'),
    File('ios/Runner/Info.plist'),
    File('ios/Runner.xcodeproj/project.pbxproj'),
    for (final folder in [
      'lib',
      'test',
      '.claude',
      'android/app/src/main/kotlin',
    ])
      ...Directory(folder).listSync(recursive: true).whereType<File>(),
  ];
  for (final file in files) {
    final before = file.readAsStringSync();
    final after = before
        .replaceAll(oldAndroidId, id)
        .replaceAll(oldIosId, iosId)
        .replaceAll(oldPackage, package)
        .replaceAll(oldTitle, title);
    if (after != before) file.writeAsStringSync(after);
  }

  const kotlin = 'android/app/src/main/kotlin';
  final activity = File(
    '$kotlin/${oldAndroidId.replaceAll('.', '/')}/MainActivity.kt',
  );
  final moved = File('$kotlin/${id.replaceAll('.', '/')}/MainActivity.kt');
  moved.parent.createSync(recursive: true);
  activity.renameSync(moved.path);
  for (final folder in [activity.parent, activity.parent.parent]) {
    if (folder.listSync().isEmpty) folder.deleteSync();
  }

  stdout.writeln(
    'Renamed to $package. Now run: flutter pub get, then flutter test.',
  );
}
