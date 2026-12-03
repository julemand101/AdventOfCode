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
  return 0;
}
