import 'package:material_ui/material_ui.dart';
import 'package:swap_navigation/src/core/export.dart';

export 'package:swap_navigation/src/models/screens.dart' show Screens;
export 'package:swap_navigation/src/models/directions_nav_type.dart'
    show DirectionsNavType;

/// A widget that detects horizontal and vertical swipe gestures
/// to navigate between screens.
class const SwapNavigation({
  /// The destination screens for each swipe direction.
  required final Screens screens,

  /// If true, only horizontal navigation is allowed.
  final bool justHorizontal = false,

  /// If true, only vertical navigation is allowed.
  final bool justVertical = false,

  /// Defines how navigation should be performed:
  /// - [NavType.push]: pushes the destination screen onto the navigation stack.
  /// - [NavType.pushReplacement]: replaces the current screen.
  final NavType defaultNavType = .push,

  /// Defines how navigation should be performed for each screen.
  final DirectionsNavType navTypes = const DirectionsNavType(
    up: null,
    right: null,
    bottom: null,
    left: null,
  ),

  /// Defines a custom fallback screen when a destination is not provided in [screens].
  final Widget? customDefaultScreen,

  /// Replaces the default [NavigationUI] with a custom widget.
  final Widget? customChild,

  /// [NavigationUI] customization parameters.
  final double? height,
  final double? width,
  final EdgeInsets? padding,
  final BorderRadius? borderRadius,
  final BoxBorder? border,
  final Color? borderColor,
  final Color? backgroundColor,
  super.key,
}) extends StatefulWidget {
  @override
  State<SwapNavigation> createState() => _SwapNavigationState();
}

class _SwapNavigationState extends State<SwapNavigation> {
  final detector = MovementDetector();

  @override
  Widget build(context) {
    return GestureDetector(
      onPanStart: (details) => detector.initialValue(),
      onPanUpdate: (details) => detector.update(delta: details.delta),
      onPanEnd: (details) => _checkDirection(details: details),
      child: widget.customChild ?? NavigationUI(
        height: widget.height,
        width: widget.width,
        padding: widget.padding,
        borderRadius: widget.borderRadius,
        border: widget.border,
        borderColor: widget.borderColor,
        backgroundColor: widget.backgroundColor,
      ),
    );
  }

  /// uses [MovementDetector] to Check if the movement 
  /// is Horizontal or Vertical
  /// Then verifies the direction of the movement
  /// (Up, Right, Down, Left)
  void _checkDirection({required DragEndDetails details}) {
    if (detector.displacement.distance < 50.0) {
      return;
    }

    if (detector.horizontal) {
      if (widget.justVertical && !widget.justHorizontal) {
        return;
      }

      if (detector.dx > 0) {
        _navigate(
          screen: widget.screens.leftScreen,
          type: widget.navTypes.left ?? widget.defaultNavType,
          direction: .toLeft,
        );
        return;
      }
      _navigate(
        screen: widget.screens.rightScreen,
        type: widget.navTypes.right ?? widget.defaultNavType,
        direction: .toRight,
      );
      return;
    }

    if (widget.justHorizontal && !widget.justVertical) {
      return;
    }

    if (detector.dy > 0) {
      _navigate(
        screen: widget.screens.upScreen,
        type: widget.navTypes.up ?? widget.defaultNavType,
        direction: .toUp,
      );
      return;
    }
    _navigate(
      screen: widget.screens.bottomScreen,
      type: widget.navTypes.bottom ?? widget.defaultNavType,
      direction: .toBottom,
    );
  }

  /// Handles navigation to the selected destination screen.
  /// Uses [NavigationRoutes] to create the route with the specified
  /// transition direction.
  void _navigate({
    required Directions direction,
    required NavType type,
    required Widget? screen,
  }) {
    final route = NavigationRoutes.getRoute(
      screen: screen ?? widget.customDefaultScreen ?? const DefaultScreen(),
      direction: direction,
    );

    if (type == .push) {
      Navigator.push(context, route);
      return;
    }
    Navigator.pushReplacement(context, route);
  }
}