class TripOption {
  final String id;
  final String from;
  final String to;
  final int durationMinutes;
  final int transfers;
  final String arrivalTime;
  final String lineLabel;
  final bool recommended;

  TripOption({
    required this.id,
    required this.from,
    required this.to,
    required this.durationMinutes,
    required this.transfers,
    required this.arrivalTime,
    required this.lineLabel,
    this.recommended = false,
  });
}