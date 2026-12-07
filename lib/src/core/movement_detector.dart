import 'package:material_ui/material_ui.dart';

final class MovementDetector {
  Offset _displacement = .zero;
  Offset get displacement => _displacement;

  double get dx => _displacement.dx;
  double get dy => _displacement.dy;

  bool get horizontal => dx.abs() > dy.abs();

  void initialValue() => _displacement = .zero;

  void update({required Offset delta}) =>
    _displacement+=delta;
}