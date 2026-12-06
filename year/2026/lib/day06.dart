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

  print(cornerLights.map((c) => c.id));

  return 0;
}

class Light(final int id) {
  final Set<Light> connectedLights = {};

  void addConnectedLight(Light light) =>
      connectedLights.add(light..connectedLights.add(this));
}
