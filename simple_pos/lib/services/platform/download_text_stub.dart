Future<void> downloadTextFile(String fileName, String contents) {
  throw UnsupportedError('Text download is not supported on this platform.');
}

/// Web: downloads [bytes] as [fileName]. Elsewhere: writes them to that path.
Future<void> downloadBytes(String fileName, List<int> bytes, String mimeType) {
  throw UnsupportedError('File download is not supported on this platform.');
}
