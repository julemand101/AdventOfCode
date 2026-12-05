// --- Day 4: Perilous Pier ---
// https://adventofcode.com/2026/day/4

import 'package:advent_of_code_2026/day04.dart';
import 'package:advent_of_code/util.dart';
import 'package:test/test.dart';

final input = getInput(2026, 04).readAsLinesSync();

void main() {
  group('Part One', () {
    test('Example 1', () {
      expect(solveA(const [r'rgbrgbrgbr']), equals(3));
    });

    test('Example 2', () {
      expect(solveA(const [r'?rv']), equals(2));
    });

    test('Example 3', () {
      expect(solveA(const [r'o??v???y']), equals(5));
    });

    test('Example 4', () {
      expect(solveA(const ['??bg?v??']), equals(4));
    });

    test('Example 5', () {
      expect(solveA(const ['??b?????']), equals(1));
    });

    test('Example 6', () {
      expect(solveA(const ['???']), equals(1));
    });

    test('Example 7', () {
      expect(
        solveA(
          r'''
rgbrgbrgbr
?rv
o??v???y
??bg?v??
??b?????
???
'''
              .asLines,
        ),
        equals(16),
      );
    });

    test('Solution', () {
      expect(solveA(input), equals(7862));
    }, tags: 'data');
  });

  group('Part Two', () {
    test('Example 1', () {
      expect(
        solveB(
          '''
rro??
?g
?g???
??r?????
??g?
??
yy?v?o
???v
b?g??
?y??v?or
????r?o
??
?????
?r??v?r
'''
              .asLines,
        ),
        equals(16),
      );
    });

    test('Solution', () {
      expect(solveB(input), equals(-1));
    }, tags: 'data');
  }, skip: true);
}
