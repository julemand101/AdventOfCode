// --- Day 3: Foggy Forest ---
// https://adventofcode.com/2026/day/3

const tree = '#';
const ground = '.';

int solveA(List<String> input) {
  var squareCount = 0;

  for (var y = 0, yLimit = input.length; y < yLimit; y++) {
    for (var x = 0, xLimit = input[y].length; x < xLimit; x++) {
      if (input[y][x] == tree) {
        for (var nextTree = x + 1; nextTree < xLimit; nextTree++) {
          if (input[y][nextTree] == tree) {
            var squareDistance = nextTree - x;

            // Only need to check two corners as already detected 1 and 2 in the
            // following figure:
            //
            // 1..2
            // ....
            // ....
            // 3..4
            //
            if (x + squareDistance < xLimit &&
                y + squareDistance < yLimit &&
                input[y + squareDistance][x] == tree && // 3
                input[y + squareDistance][x + squareDistance] == tree) /* 4 */ {
              squareCount++;
            }
          }
        }
      }
    }
  }

  return squareCount;
}

int solveB(List<String> input) {
  var squareCount = 0;

  for (var p1y = 0, yLimit = input.length; p1y < yLimit; p1y++) {
    for (var p1x = 0, xLimit = input[p1y].length; p1x < xLimit; p1x++) {
      if (input[p1y][p1x] == tree) {
        for (var p2y = p1y; p2y < yLimit; p2y++) {
          for (var p2x = p1x + 1; p2x < xLimit; p2x++) {
            if (input[p2y][p2x] == tree) {
              final dx = p2x - p1x;
              final dy = p2y - p1y;

              final p3x = p1x - dy;
              final p3y = p1y + dx;

              final p4x = p2x - dy;
              final p4y = p2y + dx;

              if ((p3x >= 0 && p3x < xLimit && p3y >= 0 && p3y < yLimit) &&
                  (p4x >= 0 && p4x < xLimit && p4y >= 0 && p4y < yLimit) &&
                  input[p3y][p3x] == tree &&
                  input[p4y][p4x] == tree) {
                squareCount++;
              }
            }
          }
        }
      }
    }
  }

  return squareCount;
}
