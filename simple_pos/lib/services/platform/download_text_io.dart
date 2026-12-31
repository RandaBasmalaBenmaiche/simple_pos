import 'dart:io';

import 'file_text_io.dart';

Future<void> downloadTextFile(String fileName, String contents) {
  return writeTextFile(fileName, contents);
}

Future<void> downloadBytes(String fileName, List<int> bytes, String mimeType) async {
  await File(fileName).writeAsBytes(bytes);
}
