/// Shrinks a photo before it is sent to Gemini: phone photos are often
/// 5–12 MB, while 1500 px is plenty to read a product list and uploads in a
/// fraction of the time.
///
/// Import this library `deferred` (the `image` codecs are large) and call
/// `loadLibrary()` first.
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

/// An image ready to upload, with the MIME type matching [bytes].
typedef PreparedImage = ({Uint8List bytes, String mimeType});

const int _maxSide = 1500;
const int _jpegQuality = 80;

/// Returns the photo scaled so its longest side is at most 1500 px and
/// re-encoded as JPEG (quality 80). If the image can't be decoded, or the
/// result wouldn't be smaller, the original bytes are returned unchanged
/// with [originalMimeType]. Runs in a background isolate off the web.
Future<PreparedImage> downscaleForUpload(
  Uint8List bytes, {
  required String originalMimeType,
}) async {
  try {
    final shrunk = await compute(_downscale, bytes);
    if (shrunk != null && shrunk.length < bytes.length) {
      return (bytes: shrunk, mimeType: 'image/jpeg');
    }
  } catch (_) {
    // Fall through: sending the original is always acceptable.
  }
  return (bytes: bytes, mimeType: originalMimeType);
}

Uint8List? _downscale(Uint8List bytes) {
  final decoded = img.decodeImage(bytes);
  if (decoded == null) return null;
  // Apply the EXIF rotation so a portrait phone photo isn't sent sideways.
  var image = img.bakeOrientation(decoded);
  final longest = math.max(image.width, image.height);
  if (longest > _maxSide) {
    image = image.width >= image.height
        ? img.copyResize(image, width: _maxSide, interpolation: img.Interpolation.average)
        : img.copyResize(image, height: _maxSide, interpolation: img.Interpolation.average);
  }
  return img.encodeJpg(image, quality: _jpegQuality);
}

/// The MIME type for a picked file's extension; JPEG when unknown.
String mimeTypeForExtension(String? extension) {
  switch (extension?.toLowerCase()) {
    case 'png':
      return 'image/png';
    case 'webp':
      return 'image/webp';
    case 'heic':
      return 'image/heic';
    case 'heif':
      return 'image/heif';
    case 'gif':
      return 'image/gif';
    default:
      return 'image/jpeg';
  }
}
