# 🎯 **Target** - Raylib Bindings

Target provides Dart bindings for [Raylib](https://www.raylib.com/) using Dart
FFI. The bindings expose Raylib types and functions through idiomatic Dart
classes, including `Window`, `Drawing`, `Shapes`, `Text`, `Mouse`, resources
such as `Texture` and `Font`, and 2D/3D types.

This package does **not** include or implement Raylib itself. It provides a Dart
API that loads a native Raylib dynamic library at runtime.

## Importing the package

Add Target to the application and import the Raylib entry point:

```yaml
dependencies:
  target_engine: ^0.1.0
```

```dart
import 'package:target_engine/raylib/raylib.dart';
```

This entry point exports:

- Core window, drawing, input, timing, and shape APIs.
- Raylib enums and classes.
- FFI and native-memory helpers from `native_wrapper.dart`.


# Initializing Raylib 🔨

Call `Raylib.Init()` with the path to a Raylib shared library before calling
any Raylib function:

```dart
void main() {
  Raylib.Init('/absolute/path/to/libraylib.so');

  // Create and run the window...

  Window.Close();
}
```

Typical shared-library names are:

| Platform | Library name |
|---|---|
| Linux | `libraylib.so` or a versioned `libraylib.so.X.Y.Z` |
| macOS | `libraylib.dylib` |
| Windows | `raylib.dll` |

Use an absolute path or a path that is valid relative to the application's
working directory.

The bindings in this project are based on the Raylib 6.5 development headers. Raylib APIs and exported symbols can change between versions, so
mixing different major or minor versions is not recommended.

## 1. Initializing Window 🪟

The main window lifecycle is:

1. Optionally configure window flags with `Window.SetFlags()`.
2. Create the window with `Window.Init()`.
3. Set the frame rate with `Window.SetTargetFPS()`.
4. Poll `Window.ShouldClose()` once per frame.
5. Wrap rendering in `Drawing.Begin()` and `Drawing.End()`.
6. Close the window with `Window.Close()`.

Window flags are passed as named booleans:

```dart
Window.SetFlags(
  vsync: true,
  resizable: true,
  msaa4x: true,
);
```
Example:

```dart
import 'package:target_engine/raylib/raylib.dart';

void main() {
  Raylib.Init('libraylib.so');

  Window.SetFlags(vsync: true, resizable: true);
  Window.Init(800, 450, 'raylib [core] example');
  Window.SetTargetFPS(60);

  while (!Window.ShouldClose()) {
    Drawing.Begin();
    Drawing.ClearBackground(Color.RAYWHITE());

    Text.Draw(
      'Congrats! You created your first window!',
      190,
      200,
      20,
      Color.LIGHTGRAY(),
    );

    Drawing.End();
  }

  Window.Close();
}
```

### Corresponding Raylib C API

```c
int main(int argc, char* argv) {
  InitWindow(800, 450, "raylib [core] example");
  SetTargetFPS(60);
  
  while (!WindowShouldClose()) {
      BeginDrawing();
          ClearBackground(RAYWHITE);
          DrawText(
              "Congrats! You created your first window!",
              190,
              200,
              20,
              LIGHTGRAY
          );
      EndDrawing();
  }
  
  CloseWindow();
}
```

# API classes

## Drawing

Drawing-related abstract classes:

|  |  |
|---|---|
| `Drawing` | Frame lifecycle, background clearing, blending, scissor, and 2D/3D render modes |
| `Shapes` | 2D pixel, line, rectangle, circle, spline, polygon, and collision drawing |
| `Shapes3D` | 3D primitives, grids, and other three-dimensional drawing |
| `Text` | Default and custom-font text drawing and text measurement |

Target also supports drawing scopes for hot reload and nested drawing modes:

```dart
Drawing.WithDefault(
  renderLogic: () {
    Shapes.DrawCircleV(Mouse.GetPosition(), 10.0, Color.RED());
  },
);

Drawing.WithScissorMode(
  rect: Rectangle(10.0, 10.0, 200.0, 150.0),
  renderLogic: () {
    Text.Draw('Clipped text', 20, 20, 20, Color.BLACK());
  },
);
```

## Input

Enums are exposed as Dart enum-like wrappers.

| Input abstract class | Purpose | Enums |
|---|---|---|
| `Mouse` | Mouse position, movement, buttons, and wheel input | `MouseButton`, `MouseCursor` |
| `Cursor` | Show, hide, and configure the mouse cursor | `MouseCursor` |
| `Keyboard` | Keyboard key state and input handling | `KeyboardKey` |
| `Gamepad` | Gamepad connection and button/axis state | `GamepadButton`, `GamepadAxis` |
| `Touch` | Touch position and touch point state | None |
| `Gestures` | Enable, detect, and read touch gestures | `Gesture` |

Example:

```dart
if (Mouse.IsPressed(.BUTTON_LEFT)) {
  // Left mouse button was pressed this frame.
}
```

Use [Dart dot shorthands](https://dart.dev/language/dot-shorthands) to quickly iterate through all the enum values. 

# Loading and freeing resources

Resources such as images, textures, fonts, shaders, sounds, models, and render
textures are represented by Dart wrapper classes. Many wrappers provide named
factories or named constructors:

```dart
final texture = Texture('assets/logo.png');

try {
  Drawing.Begin();
  Texture.Draw(texture, 100, 100);
  Drawing.End();
} finally {
  texture.Free();
}
```

Call `Free()` when the resource is no longer needed and is owned by the Dart
wrapper. Do not call `Free()` for wrappers that represent resources owned
elsewhere, and do not call it twice.

For native allocations managed as a group, use `RaylibArena`:

```dart
rayCompute((arena) {
  final texture = arena.register(Texture('assets/logo.png'));

  // Use texture while the callback is running.
});
```

`rayCompute()` releases registered owners when the callback exits. It is useful
for short-lived native allocations, but it is not a substitute for explicit
texture, model, audio, and window lifecycle management.

## Error handling

Initialize the native library first. `Raylib.Init()` rethrows `DynamicLibrary`
loading errors, including missing library files or incompatible loading paths.
Resource constructors may not throw for every native load failure; verify
Raylib's runtime logs or resource-specific return values where applicable.

```dart
try {
  Raylib.Init('libraylib.so');
} on Object catch (error) {
  print('Unable to load Raylib: $error');
  rethrow;
}
```

# UI Layout Manager
## Haybale

Haybale is Target's Raylib-based UI and layout module. Import it separately:

```dart
import 'package:target_engine/haybale/haybale.dart';
```

It provides widgets and layout helpers for application UI. See
[HAYBALE_DOCUMENTATION.MD](HAYBALE_DOCUMENTATION.MD) for layout, widget,
rendering, and interaction guidance.
