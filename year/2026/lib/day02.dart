// --- Day 2: Fulminating Farmland ---
// https://adventofcode.com/2026/day/2

const waypoints = r'roygbvroygbv';
const amountOfColors = 6;

int solveA(String input) {
  var currentRobotPosition = 'r';
  var travelDistance = 0;

  for (final newPosition in input.split('')) {
    final index1 = waypoints.indexOf(currentRobotPosition);
    final index2 = waypoints.indexOf(newPosition, index1 + 1);

    currentRobotPosition = newPosition;
    travelDistance += index2 - index1;
  }

  return travelDistance;
}

int solveB(String input) {
  final unusedLetters = input.split('');
  final newProgram = StringBuffer();
  var currentRobotPosition = 'r';

  while (unusedLetters.isNotEmpty) {
    var index = waypoints.indexOf(currentRobotPosition, amountOfColors);

    for (var i = 0; i < amountOfColors; i++) {
      final letter = waypoints[index - i];

      if (unusedLetters.lastIndexOf(letter) case final pos when pos != -1) {
        unusedLetters.removeAt(pos);
        newProgram.write(letter);
        currentRobotPosition = letter;
        break;
      }
    }
  }

  return solveA(newProgram.toString());
}
