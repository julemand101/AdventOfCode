// --- Day 5: Rhythmic Factory ---
// https://adventofcode.com/2026/day/5

import 'package:advent_of_code_2026/day05.dart';
import 'package:test/test.dart';

final input = r'[1->9] [7] [9] [*5] [bksp] [*9] [oct] [/3] [0->4]';

void main() {
  group('Part One', () {
    test('Example 1', () {
      expect(solveA(r'[9] [*9] [/2] [1->9] [oct] [bksp]'), equals(4268));
    });

    test('Solution', () {
      expect(solveA(input), equals(26346));
    });
  });

  group('Part Two', () {
    test('Example 1', () {
      expect(solveB(r'[9] [*9] [/2] [1->9] [oct] [bksp]'), equals(35332647));
    });

    test('Solution', () {
      expect(solveB(input), equals(39894698));
    });
  });
}
