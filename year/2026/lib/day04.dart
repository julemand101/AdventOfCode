// --- Day 4: Perilous Pier ---
// https://adventofcode.com/2026/day/4

import 'package:collection/collection.dart';

int solveA(Iterable<String> input) => input
    .map((barcode) => barcode.split(''))
    .map(minimumRequiredInstructions)
    .sum;

int solveB(Iterable<String> input) => minimumRequiredInstructions([
  ...input.expand((barcode) => barcode.split('')),
]);

int minimumRequiredInstructions(List<String> barcodeAsLetters) {
  chunkLoop:
  for (var i = 1; i <= barcodeAsLetters.length; i++) {
    final chunks = [...barcodeAsLetters.slices(i)];

    for (var j = 0; j < i; j++) {
      var prevColor = '?';

      for (final color in chunks.map((c) => c.length > j ? c[j] : '?')) {
        if (prevColor != '?' && color != '?' && color != prevColor) {
          continue chunkLoop;
        }

        prevColor = color != '?' ? color : prevColor;
      }
    }

    return i;
  }

  throw 'Failed finding solution!';
}
