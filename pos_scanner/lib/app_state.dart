import 'package:flutter/foundation.dart';

/// The active store (1 or 2); it also picks the theme colour, as in the POS.
final ValueNotifier<int> activeStore = ValueNotifier(1);
