// ignore_for_file: unused_local_variable

import 'dart:async';
import 'dart:io';

///dart run tool/generate_assets.dart
///dart run tool/generate_assets.dart --watch
void main(List<String> args) {
  generateAll();

  if (args.contains('--watch')) {
    stdout.writeln('Watching assets/ for changes (Ctrl+C to stop)...');
    Timer? debounce;

    Directory('assets').watch(recursive: true).listen((_) {
      debounce?.cancel();
      debounce = Timer(const Duration(milliseconds: 200), generateAll);
    });
  }
}

void generateAll() {
  _generateClassFile(
    dirPath: 'assets/images',
    outputPath: 'lib/core/utils/app_images.dart',
    className: 'AppImages',
  );
  _generateClassFile(
    dirPath: 'assets/icons',
    outputPath: 'lib/core/utils/app_icons.dart',
    className: 'AppIcons',
  );
}

void _generateClassFile({
  required String dirPath,
  required String outputPath,
  required String className,
}) {
  final dir = Directory(dirPath);
  final files = dir.existsSync()
      ? (dir
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => !_isHidden(f))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path)))
      : <File>[];

  final entries = files.map((file) {
    final normalizedPath = file.path.replaceAll('\\', '/');
    final relative = normalizedPath.startsWith('$dirPath/')
        ? normalizedPath.substring(dirPath.length + 1)
        : file.uri.pathSegments.last;
    return _AssetEntry(
      assetPath: '$dirPath/$relative',
      baseName: _toCamelCase(_stripExtension(relative)),
      extension: _getExtension(relative),
    );
  }).toList();

  // Count baseName occurrences to disambiguate collisions (e.g. logo.png & logo.svg)
  final baseNameCounts = <String, int>{};
  for (final entry in entries) {
    baseNameCounts[entry.baseName] = (baseNameCounts[entry.baseName] ?? 0) + 1;
  }

  final usedIdentifiers = <String>{};
  final buffer = StringBuffer()
    ..writeln('// GENERATED CODE - DO NOT MODIFY BY HAND')
    ..writeln('// Run: dart run tool/generate_assets.dart')
    ..writeln()
    ..writeln('abstract class $className {');

  for (final entry in entries) {
    var identifier = entry.baseName;
    if ((baseNameCounts[entry.baseName] ?? 0) > 1 &&
        entry.extension.isNotEmpty) {
      identifier = '$identifier${_capitalize(entry.extension)}';
    }
    identifier = _ensureValidIdentifier(identifier);

    var uniqueIdentifier = identifier;
    var suffix = 2;
    while (!usedIdentifiers.add(uniqueIdentifier)) {
      uniqueIdentifier = '$identifier$suffix';
      suffix++;
    }

    final escapedPath = entry.assetPath.replaceAll("'", "\\'");
    buffer.writeln("  static const String $uniqueIdentifier = '$escapedPath';");
  }

  buffer.writeln('}');

  final newContent = buffer.toString();
  final outputFile = File(outputPath);
  if (outputFile.existsSync() &&
      outputFile.readAsStringSync() == newContent) {
    return;
  }

  outputFile.parent.createSync(recursive: true);
  outputFile.writeAsStringSync(newContent);
  stdout.writeln('Updated $outputPath (${entries.length} assets)');
}

bool _isHidden(File file) {
  final segments = file.path.replaceAll('\\', '/').split('/');
  return segments.any((s) => s.startsWith('.'));
}

String _stripExtension(String path) {
  final dotIndex = path.lastIndexOf('.');
  return dotIndex == -1 ? path : path.substring(0, dotIndex);
}

String _getExtension(String path) {
  final dotIndex = path.lastIndexOf('.');
  if (dotIndex == -1 || dotIndex == path.length - 1) return '';
  return path.substring(dotIndex + 1).toLowerCase();
}

String _toCamelCase(String input) {
  final parts = input
      .split(RegExp(r'[^a-zA-Z0-9]+'))
      .where((p) => p.isNotEmpty)
      .toList();

  if (parts.isEmpty) return 'asset';

  final first = parts.first.toLowerCase();
  final rest = parts.skip(1).map(_capitalize).join();
  return '$first$rest';
}

String _capitalize(String value) {
  if (value.isEmpty) return '';
  return value[0].toUpperCase() + value.substring(1).toLowerCase();
}

String _ensureValidIdentifier(String identifier) {
  var result = identifier;
  if (result.isEmpty || RegExp(r'^[0-9]').hasMatch(result)) {
    result = 'asset${_capitalize(result)}';
  }
  const reserved = {
    'abstract', 'as', 'assert', 'async', 'await', 'break', 'case', 'catch',
    'class', 'const', 'continue', 'covariant', 'default', 'deferred', 'do',
    'dynamic', 'else', 'enum', 'export', 'extends', 'extension', 'external',
    'factory', 'false', 'final', 'finally', 'for', 'function', 'get', 'hide',
    'if', 'implements', 'import', 'in', 'interface', 'is', 'late', 'library',
    'mixin', 'new', 'null', 'on', 'operator', 'part', 'required', 'rethrow',
    'return', 'sealed', 'set', 'show', 'static', 'super', 'switch', 'sync',
    'this', 'throw', 'true', 'try', 'typedef', 'var', 'void', 'when', 'while',
    'with', 'yield',
  };
  if (reserved.contains(result)) {
    result = '${result}Asset';
  }
  return result;
}

class _AssetEntry {
  final String assetPath;
  final String baseName;
  final String extension;

  _AssetEntry({
    required this.assetPath,
    required this.baseName,
    required this.extension,
  });
}