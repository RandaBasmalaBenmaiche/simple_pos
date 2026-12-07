
/// Sort mode for product lists
enum SortMode { arabic, latin }

/// Sort order (ascending or descending)
enum SortOrder { ascending, descending }

// Compiled once (they used to be rebuilt on every call, i.e. several times
// per comparison while sorting).
final RegExp _arabicCharPattern = RegExp(r'[ء-ي٠-٩]');
final RegExp _nonArabicCharPattern = RegExp(r'[^ء-ي٠-٩]');
final RegExp _arabicDiacriticsPattern = RegExp(r'[ً-ٰٟ]');
final RegExp _latinCharPattern = RegExp(r'[a-zA-ZÀ-ÿ]');
final RegExp _digitPattern = RegExp(r'[0-9]');
final RegExp _leadingNumberPattern = RegExp(r'^(\d+)');
final RegExp _specialFirstCharPattern =
    RegExp(r'[^a-zA-Zء-ي٠-٩0-9]');
final RegExp _leadingSpecialCharsPattern = RegExp(r'^[^a-zA-Zء-ي0-9]+');

String _nameOf(Map<String, dynamic> product) =>
    product['productName']?.toString() ?? '';

/// Sorts [products] by a key computed once per product (decorate, sort,
/// undecorate). The comparison rules are unchanged; before, every comparison
/// recomputed both names' normalized forms (~130 string passes per Latin
/// comparison), and search boxes re-sort on every keystroke.
List<Map<String, dynamic>> _sortByKey<K>(
  List<Map<String, dynamic>> products,
  K Function(String name) keyOf,
  int Function(K a, K b) compare,
  SortOrder order,
) {
  final decorated = [
    for (final product in products) (product: product, key: keyOf(_nameOf(product))),
  ];
  decorated.sort((a, b) {
    final result = compare(a.key, b.key);
    return order == SortOrder.ascending ? result : -result;
  });
  return [for (final entry in decorated) entry.product];
}

/// Sort products by name using Arabic alphabetical order
/// Handles Arabic Unicode correctly, ignores diacritics, stable ordering for mixed Arabic/Latin names
/// Items without Arabic characters go to the BOTTOM of the list
List<Map<String, dynamic>> sortProductsArabic(
  List<Map<String, dynamic>> products, {
  SortOrder order = SortOrder.ascending,
}) {
  // Separate items with and without Arabic
  final withArabic = <Map<String, dynamic>>[];
  final withoutArabic = <Map<String, dynamic>>[];

  for (var product in products) {
    if (_hasArabicCharacters(_nameOf(product))) {
      withArabic.add(product);
    } else {
      withoutArabic.add(product);
    }
  }

  // Items with Arabic first, then items without Arabic at the bottom.
  return [
    ..._sortByKey(withArabic, _arabicKeyOf, _compareArabicKeys, order),
    ..._sortByKey(withoutArabic, _latinKeyOf, _compareLatinKeys, order),
  ];
}

/// Check if text contains Arabic characters
bool _hasArabicCharacters(String text) => _arabicCharPattern.hasMatch(text);

/// Arabic alphabet order for proper sorting (standard alphabetical order - 28 letters)
const String _arabicAlphabet = 'ابتثجحدخذرزسشصضطظعغفقكلمنهوي';

/// Get the position of an Arabic character in the alphabet
int _getArabicCharPosition(String char) {
  final index = _arabicAlphabet.indexOf(char);
  return index != -1 ? index : char.codeUnitAt(0);
}

/// Normalize Arabic characters for sorting (treat أ, إ, آ as ا)
String _normalizeArabicForSort(String text) {
  return text
      .replaceAll('أ', 'ا')  // Alif with hamza above
      .replaceAll('إ', 'ا')  // Alif with hamza below
      .replaceAll('آ', 'ا')  // Alif with madda
      .replaceAll('ؤ', 'و')  // Waw with hamza
      .replaceAll('ئ', 'ي')  // Ya with hamza
      .replaceAll('ة', 'ه'); // Ta marbuta as ha
}

/// Precomputed form of a name for Arabic ordering.
typedef _ArabicKey = ({
  /// The name's Arabic letters only, hamza variants normalized.
  String letters,

  /// The full name without diacritics (fallback comparison).
  String full,
});

_ArabicKey _arabicKeyOf(String name) {
  final full = _removeArabicDiacritics(name);
  return (
    letters: _normalizeArabicForSort(_extractArabicChars(full)),
    full: full,
  );
}

/// Compare two Arabic names (internal comparison, assumes both have Arabic)
int _compareArabicKeys(_ArabicKey a, _ArabicKey b) {
  final arabicA = a.letters;
  final arabicB = b.letters;

  // If both have Arabic, compare Arabic parts character by character
  if (arabicA.isNotEmpty && arabicB.isNotEmpty) {
    // Compare character by character using Arabic alphabetical order
    final minLength = arabicA.length < arabicB.length ? arabicA.length : arabicB.length;
    for (int i = 0; i < minLength; i++) {
      final charA = arabicA[i];
      final charB = arabicB[i];
      if (charA != charB) {
        final posA = _getArabicCharPosition(charA);
        final posB = _getArabicCharPosition(charB);
        return posA - posB;
      }
    }
    // If all compared characters are equal, shorter string comes first
    return arabicA.length - arabicB.length;
  }

  // Fallback to full string comparison
  return a.full.compareTo(b.full);
}

/// Extract Arabic characters from text
String _extractArabicChars(String text) {
  return text.replaceAll(_nonArabicCharPattern, '');
}

/// Sort products by name using Latin/French alphabetical order
/// Handles accents correctly (é, è, à, ç, etc.), case-insensitive
/// Items without Latin/French characters go to the BOTTOM of the list
List<Map<String, dynamic>> sortProductsLatin(
  List<Map<String, dynamic>> products, {
  SortOrder order = SortOrder.ascending,
}) {
  // Separate items with and without Latin/French characters
  final withLatin = <Map<String, dynamic>>[];
  final withoutLatin = <Map<String, dynamic>>[];

  for (var product in products) {
    if (_hasLatinCharacters(_nameOf(product))) {
      withLatin.add(product);
    } else {
      withoutLatin.add(product);
    }
  }

  // Items with Latin first, then items without Latin at the bottom.
  return [
    ..._sortByKey(withLatin, _latinKeyOf, _compareLatinKeys, order),
    ..._sortByKey(withoutLatin, _arabicKeyOf, _compareArabicKeys, order),
  ];
}

/// Check if text contains Latin characters
bool _hasLatinCharacters(String text) => _latinCharPattern.hasMatch(text);

/// Precomputed sort key of a name for Latin ordering.
String _latinKeyOf(String name) =>
    _createSortKey(_normalizeLatin(name), isArabic: false);

/// Compare two Latin names (internal comparison, assumes both have Latin)
int _compareLatinKeys(String keyA, String keyB) => keyA.compareTo(keyB);

/// Sort products by name using the specified sort mode and order
List<Map<String, dynamic>> sortProducts(
  List<Map<String, dynamic>> products,
  SortMode mode, {
  SortOrder order = SortOrder.ascending,
}) {
  return mode == SortMode.arabic
      ? sortProductsArabic(products, order: order)
      : sortProductsLatin(products, order: order);
}


/// Remove Arabic diacritics (tashkeel) from text
String _removeArabicDiacritics(String text) {
  // Arabic diacritics range: U+064B to U+065F, plus U+0670
  return text.replaceAll(_arabicDiacriticsPattern, '');
}

/// Normalize Latin text by removing accents and converting to lowercase
String _normalizeLatin(String text) {
  String normalized = text.toLowerCase();

  // Replace common accented characters with their base forms
  const replacements = {
    'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e',
    'à': 'a', 'â': 'a', 'ä': 'a',
    'ù': 'u', 'û': 'u', 'ü': 'u',
    'î': 'i', 'ï': 'i',
    'ô': 'o', 'ö': 'o', 'œ': 'oe',
    'ç': 'c', 'ñ': 'n',
    'É': 'e', 'È': 'e', 'Ê': 'e', 'Ë': 'e',
    'À': 'a', 'Â': 'a', 'Ä': 'a',
    'Ù': 'u', 'Û': 'u', 'Ü': 'u',
    'Î': 'i', 'Ï': 'i',
    'Ô': 'o', 'Ö': 'o', 'Œ': 'oe',
    'Ç': 'c', 'Ñ': 'n',
  };

  for (final entry in replacements.entries) {
    normalized = normalized.replaceAll(entry.key, entry.value);
  }

  return normalized;
}

/// Create a sort key that handles edge cases consistently
/// Rules:
/// 1. Empty/null names come first
/// 2. Names starting with numbers come before letters
/// 3. Special characters are stripped for sorting but original is preserved
String _createSortKey(String text, {required bool isArabic}) {
  if (text.isEmpty) {
    return '';
  }

  // Trim whitespace
  final trimmed = text.trim();
  if (trimmed.isEmpty) {
    return '';
  }

  // Check if starts with number
  final firstChar = trimmed[0];
  if (_digitPattern.hasMatch(firstChar)) {
    // Extract leading numbers and pad for proper numeric sorting
    final numberMatch = _leadingNumberPattern.firstMatch(trimmed);
    if (numberMatch != null) {
      final numStr = numberMatch.group(1)!;
      // Pad number to 10 digits for proper numeric sorting
      final paddedNum = numStr.padLeft(10, '0');
      final rest = trimmed.substring(numStr.length);
      return '###$paddedNum${_normalizeForSort(rest, isArabic: isArabic)}';
    }
  }

  // Check if starts with special character
  if (_specialFirstCharPattern.hasMatch(firstChar)) {
    // Strip leading special characters for sorting
    final stripped = trimmed.replaceFirst(_leadingSpecialCharsPattern, '');
    if (stripped.isNotEmpty) {
      return '!!!${_normalizeForSort(stripped, isArabic: isArabic)}';
    }
    return '!!!';
  }

  return _normalizeForSort(trimmed, isArabic: isArabic);
}

/// Normalize text for sorting purposes
String _normalizeForSort(String text, {required bool isArabic}) {
  if (isArabic) {
    // For Arabic mode: keep Arabic characters only
    return text;
  } else {
    // For Latin mode: normalize accents, keep case-insensitive
    String result = _normalizeLatin(text);
    // Remove common special characters for sorting
    result = _removeSpecialChars(result);
    return result;
  }
}

/// Remove special characters from text for sorting
String _removeSpecialChars(String text) {
  // Remove common special characters one by one to avoid regex issues
  String result = text;
  const specialChars = ['%', '_', '/', '-', '@', '#', '\$', '^', '&', '*', '(', ')', '+', '=', '[', ']', '{', '}', '|', ';', ':', "'", '"', '<', '>', ',', '.', '?', '!', '\\\\'];
  for (final char in specialChars) {
    result = result.replaceAll(char, '');
  }
  return result;
}
