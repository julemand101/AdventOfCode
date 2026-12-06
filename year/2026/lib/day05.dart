// --- Day 5: Rhythmic Factory ---
// https://adventofcode.com/2026/day/5

import 'package:collection/collection.dart';

typedef UnusualButtonOperation = int Function(int value);

int solveA(String input) {
  final operations = [
    for (final operation in input.split(' ')) parse(operation),
  ];
  final values = <int>{};

  for (final operation1 in operations) {
    final v1 = operation1(0);
    values.add(v1);

    for (final operation2 in operations) {
      final v2 = operation2(v1);
      values.add(v2);

      for (final operation3 in operations) {
        final v3 = operation3(v2);
        values.add(v3);
      }
    }
  }

  return values.sum;
}

int solveB(String input) {
  final operations = [
    for (final operation in input.split(' ')) parse(operation),
  ];
  final values = <int>{};

  for (final operation in operations) {
    check(operation(0), operations, values);
  }

  return values.sum;
}

void check(
  int value,
  List<UnusualButtonOperation> operations,
  Set<int> values,
) {
  if (values.add(value)) {
    for (final operation in operations) {
      check(operation(value), operations, values);
    }
  }
}

UnusualButtonOperation parse(String input) {
  if (input.contains('*')) {
    // [*A]
    final a = int.parse(input.substring(2, 3));

    return (i) => limit(i * a, i);
  } else if (input.contains('/')) {
    // [/A]
    final a = int.parse(input.substring(2, 3));

    return (i) => i ~/ a;
  } else if (input.contains('->')) {
    // [A->B]
    final a = input.substring(1, 2);
    final b = input.substring(4, 5);

    return (i) => int.parse(i.toString().replaceAll(a, b));
  } else if (input == '[oct]') {
    // [oct]
    return (i) => limit(int.parse(i.toRadixString(8)), i);
  } else if (input == '[bksp]') {
    // [bksp]
    return (i) {
      final digits = i.toString().split('')..removeLast();

      return digits.isEmpty ? 0 : int.parse(digits.join());
    };
  } else {
    // [A]
    final a = int.parse(input.substring(1, 2));

    return (i) => i == 0 ? a : limit(int.parse('$i$a'), i);
  }
}

int limit(int newValue, int oldValue) =>
    newValue.toString().length > 4 ? oldValue : newValue;
