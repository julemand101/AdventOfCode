// --- Day 1: Dusty Shed ---
// https://adventofcode.com/2026/day/1

import 'package:collection/collection.dart';

int solveA(Iterable<String> input) =>
    solve(input).reversed.take(3).fold(1, (value, e) => value * e.key);

int solveB(Iterable<String> input) =>
    solve(input).take(3).fold(1, (value, e) => value * e.key);

List<MapEntry<int, int>> solve(Iterable<String> input) {
  final map = <int, int>{};

  for (final value in input.map(int.parse)) {
    map.update(value, (i) => i + 1, ifAbsent: () => 1);
  }

  return map.entries.sortedBy((e) => e.value);
}
