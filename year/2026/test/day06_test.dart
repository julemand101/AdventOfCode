// --- Day 6: Obscured Airfield ---
// https://adventofcode.com/2026/day/6

import 'package:advent_of_code_2026/day06.dart';
import 'package:advent_of_code/util.dart';
import 'package:test/test.dart';

final input = getInput(2026, 06).readAsLinesSync();

void main() {
  group('Part One', () {
    test('Example 1', () {
      expect(
        solveA(
          r'''
7-8
6-9,8
1-4,6
5-7,6,2
9-2,4
3-1
8-3
'''
              .asLines,
        ),
        equals(6),
      );
    });

    test('Solution', () {
      expect(solveA(input), equals(-1));
    }, tags: 'data');
  }, skip: true);
}
