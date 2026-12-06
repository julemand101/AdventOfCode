// --- Day 5: Rhythmic Factory ---
// https://adventofcode.com/2026/day/5

import 'package:collection/collection.dart';

typedef UnusualButtonOperation = int Function(int value);

int solveA(String input) {
  List<UnusualButtonOperation> operations = [
    for (final operation in input.split(' ')) parse(operation),
  ];

  final values = <int>{};

  for (final operation1 in operations.where((operation) => operation(0) != 0)) {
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

UnusualButtonOperation parse(String input) {
  if (input.contains('*')) {
    // [*A]
    final a = int.parse(input.substring(2, 3));

    return (i) => i * a;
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
    return (i) => int.parse(i.toRadixString(8));
  } else if (input == '[bksp]') {
    // [bksp]
    return (i) {
      final digits = i.toString().split('')..removeLast();

      return digits.isEmpty ? 0 : int.parse(digits.join());
    };
  } else {
    // [A]
    final a = int.parse(input.substring(1, 2));

    return (i) => i == 0 ? a : int.parse('$i$a');
  }
}
