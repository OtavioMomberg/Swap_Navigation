# Swap Navigation

A Flutter package that enables screen navigation through horizontal and vertical swipe gestures.
With Swap Navigation, you can navigate between screens by swiping in four directions: up, down, left, and right.

## Features

- Navigate between screens using swipe gestures.
- Support for four navigation directions.
- Enable horizontal or vertical gestures independently.
- Choose between `push` and `pushReplacement` navigation global.
- Choose between `push` and `pushReplacement` navigation for individual directions.
- Customize the default fallback screen.
- Replace the default navigation UI with your own widget.
- Customize the appearance of the default navigation UI.
- Animated screen transitions.

## Installation

Add `swap_navigation` to your `pubspec.yaml`:

```yaml
dependencies:
  swap_navigation:
```

Then run:

```bash
flutter pub get
```

## Usage

Import the package:

```dart
import 'package:swap_navigation/swap_navigation.dart';
```

### Basic Example

Wrap your widget with `SwapNavigation` and define the destination screens using `Screens`.

```dart
SwapNavigation(
  screens: const Screens(
    upScreen: UpScreen(),
    rightScreen: RightScreen(),
    bottomScreen: BottomScreen(),
    leftScreen: LeftScreen(),
  ),
)
```

Now, swipe in any direction to navigate to the corresponding screen.

### Navigation Directions

| Swipe Direction | Destination |
|-----------------|-------------|
| Up              | `upScreen` |
| Right           | `rightScreen` |
| Down            | `bottomScreen` |
| Left            | `leftScreen` |

### Gesture Configuration

You can restrict navigation to horizontal or vertical gestures.

**Horizontal gestures only:**

```dart
SwapNavigation(
  screens: screens,
  justHorizontal: true,
)
```

**Vertical gestures only:**

```dart
SwapNavigation(
  screens: screens,
  justVertical: true,
)
```

By default, both horizontal and vertical gestures are enabled.

### Navigation Type

Choose how the destination screen is added to the navigation stack.

```dart
SwapNavigation(
  screens: screens,
  defaultNavType: NavType.push,
)
```

Available options:

- `NavType.push`: Pushes the destination screen onto the navigation stack.
- `NavType.pushReplacement`: Replaces the current screen.

The default value is `NavType.push`.

### Custom Default Screen

You can provide a custom fallback screen that will be displayed whenever a destination screen is not defined.

```dart
SwapNavigation(
  screens: const Screens(
    leftScreen: LeftScreen(),
  ),
  customDefaultScreen: const MyDefaultScreen(),
)
```

If neither a destination screen nor a custom fallback screen is provided, the package's default screen is used.

### Custom Child

You can replace the default navigation UI with any widget of your choice.

```dart
SwapNavigation(
  screens: screens,
  customChild: const MyCustomWidget(),
)
```

When `customChild` is provided, the default UI customization parameters are ignored.

### Default UI Customization

If you prefer using the built-in `NavigationUI`, you can customize its appearance:

```dart
SwapNavigation(
  screens: screens,
  height: 120,
  width: 120,
  padding: const .all(12),
  borderRadius: const .all(.circular(16)),
  border: .all(color: Colors.blue),
  borderColor: Colors.blue,
  backgroundColor: Colors.white,
)
```

## Requirements

- Flutter
- Dart

## Supported Platforms

- Android
- iOS

## License

This project is licensed under the MIT License.