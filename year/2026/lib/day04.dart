// --- Day 4: Perilous Pier ---
// https://adventofcode.com/2026/day/4

int solveA(Iterable<String> input) {
  var sum = 0;

  barcodeLoop:
  for (final barcode in input) {
    final usedLetters = barcode.split('').toSet()..remove('?');

    if (usedLetters.isEmpty) {
      usedLetters.add('r');
    }

    final instructions = <String>[];

    for (var i = 0; i < barcode.length; i++) {
      for (final replacedInstruction in replaceWildcards(
        usedLetters,
        instructions..add(barcode[i]),
      )) {
        if (check(replacedInstruction, barcode)) {
          sum += replacedInstruction.length;
          continue barcodeLoop;
        }
      }
    }
  }

  return sum;
}

Iterable<List<String>> replaceWildcards(
  Set<String> usedLetters,
  List<String> instruction,
) sync* {
  final wildcardIndex = instruction.indexOf('?');

  if (wildcardIndex == -1) {
    yield instruction;
  } else {
    for (final usedLetter in usedLetters) {
      yield* replaceWildcards(
        usedLetters,
        instruction..[wildcardIndex] = usedLetter,
      );
    }
    instruction[wildcardIndex] = '?';
  }
}

bool check(List<String> instructions, String barcode) {
  for (var i = 0; i < barcode.length; i++) {
    if (barcode[i] != '?' &&
        instructions[i % instructions.length] != barcode[i]) {
      return false;
    }
  }

  return true;
}

int solveB(Iterable<String> input) => solveA([input.join()]);
