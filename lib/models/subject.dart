class Subject {
  final String name;

  double _mark;

  Subject({
    required this.name,
    required double mark,
  }) : _mark = mark;

  // Getter for mark
  double get mark => _mark;

  // Setter (optional)
  set mark(double value) {
    _mark = value;
  }

  // Grade Getter
  String get grade {
    if (_mark >= 80) {
      return "A";
    } else if (_mark >= 65) {
      return "B";
    } else if (_mark >= 50) {
      return "C";
    } else {
      return "F";
    }
  }
}