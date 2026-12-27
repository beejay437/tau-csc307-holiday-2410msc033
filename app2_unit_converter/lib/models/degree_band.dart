/// One class of degree on the 5-point scale. It covers CGPAs from [min] up to,
/// but not including, [max].
class DegreeBand {
  const DegreeBand({
    required this.name,
    required this.label,
    required this.min,
    required this.max,
  });

  final String name; // full name, e.g. "Second Class Upper"
  final String label; // short label for the ruler, e.g. "2:1"
  final double min;
  final double max;
}

/// Lowest band first. Change these cut-offs if your department uses a
/// different scale.
const List<DegreeBand> degreeBands = [
  DegreeBand(name: 'Fail', label: 'Fail', min: 0.0, max: 1.0),
  DegreeBand(name: 'Pass', label: 'Pass', min: 1.0, max: 1.5),
  DegreeBand(name: 'Third Class', label: '3rd', min: 1.5, max: 2.4),
  DegreeBand(name: 'Second Class Lower', label: '2:2', min: 2.4, max: 3.5),
  DegreeBand(name: 'Second Class Upper', label: '2:1', min: 3.5, max: 4.5),
  DegreeBand(name: 'First Class', label: '1st', min: 4.5, max: 5.0),
];
