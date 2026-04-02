class RouteStop {
  final String name;
  final String time;
  final bool isCurrent;

  RouteStop({
    required this.name,
    required this.time,
    this.isCurrent = false,
  });
}