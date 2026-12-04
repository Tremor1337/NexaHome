class Room {
  const Room({
    required this.name,
    required this.deviceCount,
    required this.activeCount,
    required this.temperature,
    required this.iconCodePoint,
  });

  final String name;
  final int deviceCount;
  final int activeCount;
  final double temperature;
  final int iconCodePoint;
}
