// --- Day 3: Foggy Forest ---
// https://adventofcode.com/2026/day/3

import 'package:advent_of_code_2026/day03.dart';
import 'package:advent_of_code/util.dart';
import 'package:test/test.dart';

final input = getInput(2026, 03).readAsLinesSync();

void main() {
  group('Part One', () {
    test('Example 1', () {
      expect(
        solveA(
          r'''
#...#
.....
.....
.....
#...#
'''
              .asLinesList,
        ),
        equals(1),
      );

      expect(
        solveA(
          r'''
.#..#
.....
.....
.#..#
.....
'''
              .asLinesList,
        ),
        equals(1),
      );
      expect(
        solveA(
          r'''
.....
.....
.##..
.##..
.....
'''
              .asLinesList,
        ),
        equals(1),
      );
      expect(
        solveA(
          r'''
#.###
.##.#
##.##
.#.#.
.##.#
'''
              .asLinesList,
        ),
        equals(1),
      );
    });

    test('Example 2', () {
      expect(
        solveA(
          r'''
#..#
.##.
.##.
#..#
'''
              .asLinesList,
        ),
        equals(2),
      );
      expect(
        solveA(
          r'''
#...#
.....
..#.#
.....
#.#.#
'''
              .asLinesList,
        ),
        equals(2),
      );
      expect(
        solveA(
          r'''
#...#..
.......
..#...#
.......
#...#..
.......
..#...#
'''
              .asLinesList,
        ),
        equals(2),
      );
      expect(
        solveA(
          r'''
.##..
.##.#
.....
#.##.
..##.
'''
              .asLinesList,
        ),
        equals(2),
      );
    });

    test('Example 3', () {
      expect(
        solveA(
          r'''
#.#.#
.....
#.#.#
.....
#.#.#
'''
              .asLinesList,
        ),
        equals(5),
      );
    });

    test('Example 4', () {
      expect(
        solveA(
          r'''
#####
#####
#####
#####
#####
'''
              .asLinesList,
        ),
        equals(30),
      );
    });

    test('Solution', () {
      expect(solveA(input), equals(275));
    }, tags: 'data');
  });

  group('Part Two', () {
    test('Example 1', () {
      expect(
        solveB(
          r'''
#...#
.....
.....
.....
#...#
'''
              .asLinesList,
        ),
        equals(1),
      );
      expect(
        solveB(
          r'''
.#...
....#
.....
#....
...#.
'''
              .asLinesList,
        ),
        equals(1),
      );
      expect(
        solveB(
          r'''
..#..
.....
#...#
.....
..#..
'''
              .asLinesList,
        ),
        equals(1),
      );
      expect(
        solveB(
          r'''
....#..
.......
#......
.......
......#
.......
..#....
'''
              .asLinesList,
        ),
        equals(1),
      );
    });

    test('Example 2', () {
      expect(
        solveB(
          r'''
#..#..#
.......
.......
#..#..#
.......
.......
#..#..#
'''
              .asLinesList,
        ),
        equals(6),
      );
      expect(
        solveB(
          r'''
..#....
....#..
.#....#
...#...
#....#.
..#....
....#..
'''
              .asLinesList,
        ),
        equals(6),
      );
    });

    test('Example 3', () {
      expect(
        solveB(
          r'''
#.###
.##.#
##.##
.#.#.
.##.#
'''
              .asLinesList,
        ),
        equals(5),
      );
    });

    test('Example 4', () {
      expect(
        solveB(
          r'''
#######
#######
#######
#######
#######
#######
#######
'''
              .asLinesList,
        ),
        equals(196),
      );
    });

    test('Solution', () {
      expect(solveB(input), equals(-1));
    }, tags: 'data');
  }, skip: true);
}
