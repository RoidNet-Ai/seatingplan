import 'package:flutter_test/flutter_test.dart';

import 'package:seatingplan/core/l10n.dart';

// The counted phrase(s) that were built by hand. Each key is read at 1, 2, 3, 5
// and 11: the dual and the eleven-and-up form are the two a hand-written
// sentence gets wrong, and a two-test suite misses both.
void main() {
  String ar(String key, int n) => countedNoun(true, key, n);

  group('warningsCount', () {
    test('1', () {
      expect(ar('warningsCount', 1), 'تحذير واحد');
      expect(countedNoun(false, 'warningsCount', 1), '1 warning');
    });
    test('2', () => expect(ar('warningsCount', 2), 'تحذيران'));
    test('3', () => expect(ar('warningsCount', 3), '3 تحذيرات'));
    test('5', () => expect(ar('warningsCount', 5), '5 تحذيرات'));
    test('11', () => expect(ar('warningsCount', 11), '11 تحذيراً'));
  });
  group('pairsSeated', () {
    test('1', () {
      expect(ar('pairsSeated', 1), 'زوج واحد في تفريق متجاور');
      expect(countedNoun(false, 'pairsSeated', 1), '1 pair seated together');
    });
    test('2', () => expect(ar('pairsSeated', 2), 'زوجان في تفريق متجاور'));
    test('3', () => expect(ar('pairsSeated', 3), '3 أزواج في تفريق متجاور'));
    test('5', () => expect(ar('pairsSeated', 5), '5 أزواج في تفريق متجاور'));
    test('11', () => expect(ar('pairsSeated', 11), '11 زوجاً في تفريق متجاور'));
  });
  group('frontNeeds', () {
    test('1', () {
      expect(ar('frontNeeds', 1), 'طالب واحد يحتاج المقدمة في صف متأخر');
      expect(countedNoun(false, 'frontNeeds', 1), '1 who needs the front, seated past row two');
    });
    test('2', () => expect(ar('frontNeeds', 2), 'طالبان يحتاجان المقدمة في صف متأخر'));
    test('3', () => expect(ar('frontNeeds', 3), '3 طلاب يحتاجون المقدمة في صف متأخر'));
    test('5', () => expect(ar('frontNeeds', 5), '5 طلاب يحتاجون المقدمة في صف متأخر'));
    test('11', () => expect(ar('frontNeeds', 11), '11 طالباً يحتاج المقدمة في صف متأخر'));
  });
  test('no two Arabic counts in a row read the same', () {
    for (final key in ['warningsCount', 'pairsSeated', 'frontNeeds']) {
      expect(ar(key, 2), isNot(ar(key, 3)), reason: '$key reads the same at 2 and 3');
      expect(ar(key, 3), isNot(ar(key, 11)), reason: '$key reads the same at 3 and 11');
    }
  });
}
