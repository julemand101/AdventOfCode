// --- Day 6: Obscured Airfield ---
// https://adventofcode.com/2026/day/6

int solveA(Iterable<String> input) {
  final lightMap = <int, Light>{};

  for (final line in input) {
    final [String from, String to] = line.split('-');
    final fromInt = int.parse(from);
    final light = lightMap.putIfAbsent(fromInt, () => Light(fromInt));

    for (final toInt in to.split(',').map(int.parse)) {
      light.addConnectedLight(lightMap.putIfAbsent(toInt, () => Light(toInt)));
    }
  }

  final cornerLights = [
    ...lightMap.values.where((v) => v.connectedLights.length == 2),
  ];

  final grid = <List<Light>>[[]];
  var currentLight = cornerLights[0];
  while (true) {
    grid[0].add(currentLight);

    final newCurrentLight = currentLight.connectedLights
        .where((light) => light.connectedLights.length <= 3)
        .firstOrNull;

    if (newCurrentLight == null) {
      break;
    }

    currentLight.removeConnectedLight(newCurrentLight);
    currentLight = newCurrentLight;

    if (cornerLights.contains(newCurrentLight)) {
      grid[0].add(newCurrentLight);
      break;
    }
  }

  loop:
  for (var i = 1; true; i++) {
    final newRow = <Light>[];

    for (final light in grid[i - 1]) {
      if (light.connectedLights.isEmpty) {
        break loop;
      }
      if (light.connectedLights.length > 1) {
        print('${light.id} => ${light.connectedLights.map((l) => l.id)}');
      }

      newRow.add(light.connectedLights.first..removeConnectedLight(light));
    }

    for (final a in newRow) {
      for (final b in newRow.where((l) => l != a)) {
        a.removeConnectedLight(b);
      }
    }

    grid.add(newRow);
  }

  final centerRow = grid[grid.length ~/ 2];
  final centerColumn = centerRow[centerRow.length ~/ 2];

  return centerColumn.id;
}

class Light(final int id) {
  final Set<Light> connectedLights = {};

  void addConnectedLight(Light light) =>
      connectedLights.add(light..connectedLights.add(this));

  void removeConnectedLight(Light light) =>
      connectedLights.remove(light..connectedLights.remove(this));
}
