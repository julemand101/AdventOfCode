// --- Day 1: Dusty Shed ---
// https://adventofcode.com/2026/day/1

import 'package:advent_of_code_2026/day01.dart';
import 'package:advent_of_code/util.dart';
import 'package:test/test.dart';

final input = getInput(2026, 01).readAsLinesSync();

final example =
    r'''
57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76
'''
        .asLinesList;

void main() {
  group('Part One', () {
    test('Example 1', () {
      expect(solveA(example), equals(186276));
    });

    test('Solution', () {
      expect(solveA(input), equals(165807936));
    }, tags: 'data');
  });

  group('Part Two', () {
    test('Example 1', () {
      expect(solveB(example), equals(193050));
    });

    test('Solution', () {
      expect(solveB(input), equals(302342992));
    }, tags: 'data');
  });
}
