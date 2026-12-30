# Raylib bindings

Target's Raylib layer is a Dart FFI binding over a native Raylib shared
library. Its Dart classes provide both low-level C-compatible data and
functions, and higher-level wrappers for resources and common operations.
The native Raylib library is loaded at runtime; it is not built by these Dart
bindings.

The bindings in this repository were generated from `raylib 6.2.0`. A native library used with these bindings must expose compatible
symbols and use compatible struct layouts. Keep the headers, generated Dart
code, and native library version in sync.

## Source layout and API layers

| File | Role |
|---|---|
| `lib/raylib/raylib.dart` | Public entry point, `Raylib.Init()`, and re-exports for the common API |
| `lib/raylib/rlstructs.dart` | Raylib FFI structs and low-level function bindings |
| `lib/raylib/rlstructs/*.dart` | Struct definitions and the functions that use those C types |
| `lib/raylib/rlclasses.dart` | Higher-level API classes and resource wrapper parts |
| `lib/raylib/rlclasses/*.dart` | Resource wrappers such as `Texture`, `Image`, `Font`, and `Model` |
| `lib/raylib/rlenums.dart` | Raylib enums and flag wrappers |
| `lib/native_wrapper/native_wrapper.dart` | Shared native allocation, ownership, and arena helpers |

Any and most Raylib that types that implement a `Unload*` function and/or define custom pointer arithmetic lists were wrapped in a wrapper class as defined in `rlclasses.dart`. Dart ffi package does not allow for extra variables to be defined in the class bind, therefore to implement a friendly interface to such, a wrapper layer was created.

Raylib root types are acessible via `*.ref.**`.
## Loading the native library

Initialize the Raylib shared library before using any Raylib function:

```dart
import 'package:target_engine/raylib/raylib.dart';

void main() {
  Raylib.Init('/path/to/libraylib');
  Window.Init(800, 450, 'Target example');

  while (!Window.ShouldClose()) {
    Drawing.Begin();
    Drawing.ClearBackground(Color.RAYWHITE());
    Drawing.End();
  }

  Window.Close();
}
```

Pass the path appropriate for the host platform and application. Common file
names are `libraylib.so` (Linux), `libraylib.dylib` (macOS), and `raylib.dll`
(Windows).

`Raylib.Init()` opens the library and assigns the shared `rlDyLib` handle used
by the low-level bindings. The handle is a library-wide singleton; initialize
it once, before calling APIs that look up or invoke native symbols.

## FFI structs: `rlstructs.dart`

`rlstructs.dart` contains the Dart representations of Raylib C structs. A
struct class extends `Struct`, declares native-layout fields with FFI
annotations, and may add Dart constructors or convenience methods. For example,
the `Vector3` type contains three `Float` fields and a Dart factory constructor.

Import the file with a prefix to work with raw FFI types when binding raylib dependent libraries:

```dart
import 'package:target_engine/raylib/rlstructs.dart' as rl;

final rl.Vector3 position = rl.Vector3(1.0, 2.0, 3.0);
final rl.Rectangle bounds = rl.Rectangle(10.0, 20.0, 100.0, 50.0);
```

The low-level binding pattern in a `rlstructs` part is:

```dart
import 'dart:ffi';

import 'package:target_engine/raylib/raylib.dart' show rlDyLib;
import 'package:target_engine/raylib/rlstructs.dart' as rl;

typedef DrawCircleVC    = Void Function(rl.Vector2, Float, rl.Color);
typedef DrawCircleVDart = void Function(rl.Vector2, double, rl.Color);

final drawCircleV = rlDyLib.lookupFunction<DrawCircleVC, DrawCircleVDart>(
  'DrawCircleV',
);
```

The native typedef uses `dart:ffi` native types (`Int32`, `Float`,
`Pointer<Uint8>`, and so on). The Dart typedef uses their corresponding Dart
types (`int`, `double`, and so on). C strings are commonly represented as
`Pointer<Utf8>` and converted at the wrapper boundary. Call `Raylib.Init()`
before the first lookup so `rlDyLib` points to the native Raylib library.

The prefix makes it clear that a type is the C-compatible Raylib type, and
avoids collisions with a dependent library's own Dart classes. The file is a
library with `part` files, so import `rlstructs.dart`; do not import one of the
individual files under `rlstructs/` directly.

`rlclasses.dart` also declares
native/Dart function typedef pairs and bind Raylib symbols through
`rlDyLib.lookupFunction()`. Those low-level functions are useful when a higher
level wrapper is not present, but require `Raylib.Init()` before use.


Use [my Dart FFI generators](https://github.com/FinnDemonCat/Dart-Smart-FFI-Generator) to generate these bindings in series along with a containing class and wrapper class, or use [ffigen package](https://pub.dev/packages/ffigen) to generate bindings for all classes, although it wont create wrapper classes or implement named constructors.

## Low-level functions and containing classes

FFI `Struct` values such as `rl.Vector3` are not `NativeWrapper` objects. They
are used as C-compatible values or as fields in allocated native memory. A
struct factory such as `rl.Vector3(...)` initializes a Dart FFI struct value;
it does not load a Raylib resource and does not have a `Free()` method.

For instance:
```dart
/// Vector3, 3 components
final class Vector3 extends Struct {
	@Float() external double x; // Vector x component
	@Float() external double y; // Vector y component
	@Float() external double z; // Vector z component

	factory Vector3([num x = 0.0, num y = 0.0, num z = 0.0]) {
		return Struct.create<Vector3>()
			..x = x.toDouble()
			..y = y.toDouble()
			..z = z.toDouble();
	}
  ...
}
```

Use `Pointer<rl.SomeStruct>` when the C API expects an address, and pass
`rl.SomeStruct` by value when the C declaration expects a struct value.

### `NativeWrapper`, ownership, and arenas

`NativeWrapper<T>` provides a native pointer, element length, and ownership
flag. Its regular constructor allocates C-heap memory with `malloc`; its
`fromAddress` constructor wraps an existing address and defaults to
`IsOwner: false`. The base `Free()` releases that allocated memory only. A
wrapper for a Raylib resource must also call the matching Raylib unload
function; freeing the struct pointer alone does not unload the GPU/audio
resource.

`RaylibArena` groups registered `NativeWrapper` instances and calls `Free()`
when released. `rayCompute()` creates and releases an arena around a callback.
Use these for short-lived native allocations. They are not a replacement for
the explicit lifecycle of long-lived Raylib resources or the window.

Temporary C strings and scratch buffers are commonly allocated with the
`using()` helper from `package:ffi/ffi.dart`, so they are released at the end
of the native call.

Ex:
```dart

class Font extends NativeWrapper<rlstructs.Font> implements Finalizable {
	rlstructs.Font get ref => pointer.ref;
	set ref(rlstructs.Font value) => pointer.ref = value;

	int get baseSize => ref.baseSize;
	int get glyphCount => ref.glyphCount;
	int get glyphPadding => ref.glyphPadding;
	Texture get texture => Texture._Recieve(ref.texture, IsOwner: false);

	set baseSize(int value) => ref.baseSize = value;
	set glyphCount(int value) => ref.glyphCount = value;
	set glyphPadding(int value) => ref.glyphPadding = value;
	set texture(Texture value) => ref.texture = value.ref;

	// ignore: unused_element_parameter, unused_element
	Font._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Font._Recieve(rlstructs.Font result): super(sizeOf<rlstructs.Font>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load font from file into GPU memory (VRAM)
	factory Font(String fileName) {
    return using(((arena) {
      rlstructs.Font result = rlstructs.loadFont(fileName.toNativeUtf8(allocator: arena));
    
      Font font = Font._Recieve(result);
      return font;
    }));
	}
  
  [...]

  static final _finalizer = Finalizer<Pointer<rlstructs.Font>>((pointer) {
		rlstructs.unloadFont(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload font from GPU memory (VRAM)
	@override
	void Free() {
		rlstructs.unloadFont(ref);
		super.Free();
	}
}
```

### Grouping classes

`rlclasses.dart` is the main Dart-facing collection of APIs. It contains
static-method utility classes for Raylib function groups:

| Class | Typical responsibilities |
|---|---|
| `Window` | Window creation, flags, state, dimensions, and frame timing |
| `Drawing` | Frame boundaries, 2D/3D modes, render targets, and drawing scopes |
| `Shapes`, `Shapes3D` | 2D and 3D primitive drawing |
| `Text` | Default-font text drawing and codepoint drawing |
| `Keyboard`, `Mouse`, `Gamepad`, `Touch`, `Gestures`, `Cursor` | Input and cursor state |
| `Collision`, `Collision3D`, `ScreenToWorld` | Collision checks and coordinate conversions |
| `Audio` | Audio device operations |


## Binding a Raylib-dependent native library

A native extension can use Raylib types in its C API without defining another
Dart version of those types. Import Target's `rlstructs.dart` and use those
types in your FFI signatures:

```dart
import 'dart:ffi';

import 'package:target_engine/raylib/raylib.dart' show Raylib;
import 'package:target_engine/raylib/rlstructs.dart' as rl;

late final DynamicLibrary _physicsLibrary;
late final SetPositionDart _setPosition;

typedef SetPositionC = Void Function(rl.Vector3);
typedef SetPositionDart = void Function(rl.Vector3);

void initializePhysics({
  required String raylibPath,
  required String physicsPath,
}) {
  // Load Raylib first if this extension or other bindings call Raylib symbols.
  Raylib.Init(raylibPath);

  // This is a separate library that consumes the same C-compatible Vector3.
  _physicsLibrary = DynamicLibrary.open(physicsPath);
  _setPosition = _physicsLibrary.lookupFunction<SetPositionC, SetPositionDart>(
    'PhysicsSetPosition',
  );
}

void setPhysicsPosition(double x, double y, double z) {
  _setPosition(rl.Vector3(x, y, z));
}
```

The corresponding C declaration would use Raylib's `Vector3` by value, for
example:

```c
void PhysicsSetPosition(Vector3 position);
```