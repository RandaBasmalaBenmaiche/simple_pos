// The 2026-12 rewrite of sort_utils.dart computes each name's sort key once
// instead of on every comparison. It must not change the resulting order:
// this compares it against a frozen copy of the previous implementation.

import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:simple_pos/services/utils/sort_utils.dart' as current;

import 'legacy_sort_utils.dart' as legacy;

const _fragments = [
  'حليب', 'خبز', 'أرز', 'إبرة', 'آلة', 'مؤونة', 'شاي', 'زيت', 'سكر', 'ماء',
  'قهوة', 'تمر', 'ثوم', 'جبن', 'دقيق', 'ذرة', 'رب', 'صابون', 'ضوء', 'طماطم',
  'ظرف', 'عسل', 'غاز', 'فول', 'كأس', 'لبن', 'نعناع', 'هاتف', 'وسادة', 'يد',
  'سُكَّر', 'مَاء', 'Café', 'café', 'Lait', 'lait', 'Éponge', 'éponge', 'Œuf',
  'Pâtes', 'Crème', 'Çà', 'Ñandu', 'Huile', 'Sucre', 'Thé', 'Vis', 'Clou',
  'Marteau', 'Pince', 'Scie', 'Colle', 'Peinture', 'Ruban', 'Tube', 'zinc',
  'Zèbre', '10', '2', '100', '007', '3kg', '12L', '#', '!', '-', '(', '_',
  '%', '@', '.', ' ', '  ', '١٢٣', '٠', 'A', 'a', 'B', 'b', 'Z', 'ü', 'ï',
];

List<Map<String, dynamic>> _randomProducts(Random random, int count) {
  return List.generate(count, (i) {
    final parts = random.nextInt(4);
    final name = StringBuffer();
    for (var p = 0; p < parts; p++) {
      if (p > 0 && random.nextBool()) name.write(' ');
      name.write(_fragments[random.nextInt(_fragments.length)]);
    }
    return <String, dynamic>{
      'id': i,
      // Some products have no name at all, like rows imported without one.
      'productName': random.nextInt(25) == 0 ? null : name.toString(),
    };
  });
}

List<Object?> _ids(List<Map<String, dynamic>> products) =>
    products.map((p) => p['id']).toList();

void main() {
  for (final seed in [1, 2, 3, 42, 2026]) {
    final products = _randomProducts(Random(seed), 2000);

    for (final ascending in [true, false]) {
      final direction = ascending ? 'ascending' : 'descending';

      test('Arabic mode, $direction, seed $seed: same order as before', () {
        final expected = legacy.sortProductsArabic(
          products,
          order: ascending ? legacy.SortOrder.ascending : legacy.SortOrder.descending,
        );
        final actual = current.sortProductsArabic(
          products,
          order: ascending ? current.SortOrder.ascending : current.SortOrder.descending,
        );
        expect(_ids(actual), _ids(expected));
      });

      test('Latin mode, $direction, seed $seed: same order as before', () {
        final expected = legacy.sortProductsLatin(
          products,
          order: ascending ? legacy.SortOrder.ascending : legacy.SortOrder.descending,
        );
        final actual = current.sortProductsLatin(
          products,
          order: ascending ? current.SortOrder.ascending : current.SortOrder.descending,
        );
        expect(_ids(actual), _ids(expected));
      });
    }
  }

  test('small lists (insertion-sort path) keep the same order too', () {
    for (var seed = 0; seed < 200; seed++) {
      final products = _randomProducts(Random(seed), Random(seed).nextInt(31) + 1);
      expect(
        _ids(current.sortProducts(products, current.SortMode.arabic)),
        _ids(legacy.sortProducts(products, legacy.SortMode.arabic)),
      );
      expect(
        _ids(current.sortProducts(products, current.SortMode.latin)),
        _ids(legacy.sortProducts(products, legacy.SortMode.latin)),
      );
    }
  });
}
