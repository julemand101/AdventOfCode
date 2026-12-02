// --- Day 2: Fulminating Farmland ---
// https://adventofcode.com/2026/day/2

import 'package:advent_of_code_2026/day02.dart';
import 'package:advent_of_code/util.dart';
import 'package:test/test.dart';

final input = getInput(2026, 02).readAsStringSync();

void main() {
  group('Part One', () {
    test('Example 1', () {
      expect(solveA(r'obbvb'), equals(16));
    });

    test('Example 2', () {
      expect(solveA(r'roygbv'), equals(11));
    });

    test('Example 3', () {
      expect(solveA(r'vbgyor'), equals(30));
    });

    test('Example 4', () {
      expect(solveA(r'vvvvvv'), equals(35));
    });

    test('Solution', () {
      expect(solveA(input), equals(3368));
    }, tags: 'data');
  });

  group('Part Two', () {
    test('Example 1', () {
      expect(solveB(r'rybryb'), equals(32));
    });

    test('Example 2', () {
      expect(solveB(r'vrvbvg'), equals(33));
    });

    test('Example 3', () {
      expect(solveB(r'groovyyoyo'), equals(55));
    });

    test('Example 4', () {
      expect(solveB(r'roygbvroygbvroygbv'), equals(103));
    });

    test('Solution', () {
      expect(solveB(input), equals(5629));
    }, tags: 'data');
  });
}
