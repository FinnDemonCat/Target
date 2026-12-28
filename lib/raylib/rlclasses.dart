// dart format off
import 'dart:collection';
import 'dart:typed_data';
import 'package:target_engine/raylib/raylib.dart' show rlDyLib;

import '../native_wrapper/native_wrapper.dart';

import 'rlstructs.dart' as rlstructs;
import 'rlenums.dart';

part 'rlclasses/image.dart';
part 'rlclasses/texture.dart';
part 'rlclasses/rendertexture.dart';
part 'rlclasses/glyphinfo.dart';
part 'rlclasses/font.dart';
part 'rlclasses/mesh.dart';
part 'rlclasses/shader.dart';
part 'rlclasses/materialmap.dart';
part 'rlclasses/material.dart';
part 'rlclasses/model.dart';
part 'rlclasses/modelanimation.dart';
part 'rlclasses/wave.dart';
part 'rlclasses/audiostream.dart';
part 'rlclasses/sound.dart';
part 'rlclasses/music.dart';
part 'rlclasses/text.dart';

abstract interface class Disposeable {
  void Free();
}

// ─── StructList ────────────────────────────────────────────────────────────

abstract class StructList<T extends Struct> extends ListBase<T> {
  final Pointer<T> ptr;
  final int _length;

  StructList(this.ptr, int length) : _length = length;

  @override
  int get length => _length;

  @override
  set length(int value) {}

  @override
  T operator [](int index);

  @override
  void operator []=(int index, value);

  Iterable<T> get values;
}

// ─── RectangleList ─────────────────────────────────────────────────────────

class RectangleList extends StructList<rlstructs.Rectangle> {
  RectangleList(super.ptr, super.length);

  @override
  rlstructs.Rectangle operator [](int index) {
    RangeError.checkValidIndex(index, this, 'index', length);
    return ptr[index];
  }

  @override
  void operator []=(int index, rlstructs.Rectangle value) {
    RangeError.checkValidIndex(index, this, 'index', length);
    ptr[index] = value;
  }

  @override
  Iterable<rlstructs.Rectangle> get values sync* {
    for (int x = 0; x < length; x++) yield ptr[x];
  }
}

// ─── ColorList ─────────────────────────────────────────────────────────────

class ColorList extends StructList<rlstructs.Color> {
  ColorList(super.ptr, super.length);

  @override
  rlstructs.Color operator [](int index) {
    RangeError.checkValidIndex(index, this, 'index', length);
    return ptr[index];
  }

  @override
  void operator []=(int index, rlstructs.Color value) {
    RangeError.checkValidIndex(index, this, 'index', length);
    ptr[index] = value;
  }

  @override
  Iterable<rlstructs.Color> get values sync* {
    for (int x = 0; x < length; x++) yield ptr[x];
  }
}

// ─── MeshList ──────────────────────────────────────────────────────────────

class MeshList extends StructList<rlstructs.Mesh> {
  MeshList(super.ptr, super.length);

  @override
  rlstructs.Mesh operator [](int index) {
    RangeError.checkValidIndex(index, this, 'index', length);
    return ptr[index];
  }

  @override
  void operator []=(int index, rlstructs.Mesh value) {
    RangeError.checkValidIndex(index, this, 'index', length);
    ptr[index] = value;
  }

  @override
  Iterable<rlstructs.Mesh> get values sync* {
    for (int x = 0; x < length; x++) yield ptr[x];
  }
}

// ─── MaterialList ──────────────────────────────────────────────────────────

class MaterialList extends StructList<rlstructs.Material> {
  MaterialList(super.ptr, super.length);

  @override
  rlstructs.Material operator [](int index) {
    RangeError.checkValidIndex(index, this, 'index', length);
    return ptr[index];
  }

  @override
  void operator []=(int index, rlstructs.Material value) {
    RangeError.checkValidIndex(index, this, 'index', length);
    ptr[index] = value;
  }

  @override
  Iterable<rlstructs.Material> get values sync* {
    for (int x = 0; x < length; x++) yield ptr[x];
  }
}

// ─── BoneInfoList ──────────────────────────────────────────────────────────

class BoneInfoList extends StructList<rlstructs.BoneInfo> {
  BoneInfoList(super.ptr, super.length);

  @override
  rlstructs.BoneInfo operator [](int index) {
    RangeError.checkValidIndex(index, this, 'index', length);
    return ptr[index];
  }

  @override
  void operator []=(int index, rlstructs.BoneInfo value) {
    RangeError.checkValidIndex(index, this, 'index', length);
    ptr[index] = value;
  }

  @override
  Iterable<rlstructs.BoneInfo> get values sync* {
    for (int x = 0; x < length; x++) yield ptr[x];
  }
}

// ─── TransformList ─────────────────────────────────────────────────────────

class TransformList extends StructList<rlstructs.Transform> {
  TransformList(super.ptr, super.length);

  @override
  rlstructs.Transform operator [](int index) {
    RangeError.checkValidIndex(index, this, 'index', length);
    return ptr[index];
  }

  @override
  void operator []=(int index, rlstructs.Transform value) {
    RangeError.checkValidIndex(index, this, 'index', length);
    ptr[index] = value;
  }

  @override
  Iterable<rlstructs.Transform> get values sync* {
    for (int x = 0; x < length; x++) yield ptr[x];
  }
}

// ─── MatrixList ────────────────────────────────────────────────────────────

class MatrixList extends StructList<rlstructs.Matrix> {
  MatrixList(super.ptr, super.length);

  @override
  rlstructs.Matrix operator [](int index) {
    RangeError.checkValidIndex(index, this, 'index', length);
    return ptr[index];
  }

  @override
  void operator []=(int index, rlstructs.Matrix value) {
    RangeError.checkValidIndex(index, this, 'index', length);
    ptr[index] = value;
  }

  @override
  Iterable<rlstructs.Matrix> get values sync* {
    for (int x = 0; x < length; x++) yield ptr[x];
  }
}

typedef InitWindowC    = Void Function(Int32, Int32, Pointer<Utf8>);
typedef InitWindowDart = void Function(int, int, Pointer<Utf8>);
final initWindow = rlDyLib.lookupFunction<InitWindowC, InitWindowDart>('InitWindow');

typedef CloseWindowC    = Void Function();
typedef CloseWindowDart = void Function();
final closeWindow = rlDyLib.lookupFunction<CloseWindowC, CloseWindowDart>('CloseWindow');

typedef WindowShouldCloseC    = Bool Function();
typedef WindowShouldCloseDart = bool Function();
final windowShouldClose = rlDyLib.lookupFunction<WindowShouldCloseC, WindowShouldCloseDart>('WindowShouldClose');

typedef IsWindowReadyC    = Bool Function();
typedef IsWindowReadyDart = bool Function();
final isWindowReady = rlDyLib.lookupFunction<IsWindowReadyC, IsWindowReadyDart>('IsWindowReady');

typedef IsWindowFullscreenC    = Bool Function();
typedef IsWindowFullscreenDart = bool Function();
final isWindowFullscreen = rlDyLib.lookupFunction<IsWindowFullscreenC, IsWindowFullscreenDart>('IsWindowFullscreen');

typedef IsWindowHiddenC    = Bool Function();
typedef IsWindowHiddenDart = bool Function();
final isWindowHidden = rlDyLib.lookupFunction<IsWindowHiddenC, IsWindowHiddenDart>('IsWindowHidden');

typedef IsWindowMinimizedC    = Bool Function();
typedef IsWindowMinimizedDart = bool Function();
final isWindowMinimized = rlDyLib.lookupFunction<IsWindowMinimizedC, IsWindowMinimizedDart>('IsWindowMinimized');

typedef IsWindowMaximizedC    = Bool Function();
typedef IsWindowMaximizedDart = bool Function();
final isWindowMaximized = rlDyLib.lookupFunction<IsWindowMaximizedC, IsWindowMaximizedDart>('IsWindowMaximized');

typedef IsWindowFocusedC    = Bool Function();
typedef IsWindowFocusedDart = bool Function();
final isWindowFocused = rlDyLib.lookupFunction<IsWindowFocusedC, IsWindowFocusedDart>('IsWindowFocused');

typedef IsWindowResizedC    = Bool Function();
typedef IsWindowResizedDart = bool Function();
final isWindowResized = rlDyLib.lookupFunction<IsWindowResizedC, IsWindowResizedDart>('IsWindowResized');

typedef IsWindowStateC    = Bool Function(Uint32);
typedef IsWindowStateDart = bool Function(int);
final isWindowState = rlDyLib.lookupFunction<IsWindowStateC, IsWindowStateDart>('IsWindowState');

typedef SetWindowStateC    = Void Function(Uint32);
typedef SetWindowStateDart = void Function(int);
final setWindowState = rlDyLib.lookupFunction<SetWindowStateC, SetWindowStateDart>('SetWindowState');

typedef ClearWindowStateC    = Void Function(Uint32);
typedef ClearWindowStateDart = void Function(int);
final clearWindowState = rlDyLib.lookupFunction<ClearWindowStateC, ClearWindowStateDart>('ClearWindowState');

typedef ToggleFullscreenC    = Void Function();
typedef ToggleFullscreenDart = void Function();
final toggleFullscreen = rlDyLib.lookupFunction<ToggleFullscreenC, ToggleFullscreenDart>('ToggleFullscreen');

typedef ToggleBorderlessWindowedC    = Void Function();
typedef ToggleBorderlessWindowedDart = void Function();
final toggleBorderlessWindowed = rlDyLib.lookupFunction<ToggleBorderlessWindowedC, ToggleBorderlessWindowedDart>('ToggleBorderlessWindowed');

typedef MaximizeWindowC    = Void Function();
typedef MaximizeWindowDart = void Function();
final maximizeWindow = rlDyLib.lookupFunction<MaximizeWindowC, MaximizeWindowDart>('MaximizeWindow');

typedef MinimizeWindowC    = Void Function();
typedef MinimizeWindowDart = void Function();
final minimizeWindow = rlDyLib.lookupFunction<MinimizeWindowC, MinimizeWindowDart>('MinimizeWindow');

typedef RestoreWindowC    = Void Function();
typedef RestoreWindowDart = void Function();
final restoreWindow = rlDyLib.lookupFunction<RestoreWindowC, RestoreWindowDart>('RestoreWindow');

typedef SetWindowIconC    = Void Function(rlstructs.Image);
typedef SetWindowIconDart = void Function(rlstructs.Image);
final setWindowIcon = rlDyLib.lookupFunction<SetWindowIconC, SetWindowIconDart>('SetWindowIcon');

typedef SetWindowIconsC    = Void Function(Pointer<rlstructs.Image>, Int32);
typedef SetWindowIconsDart = void Function(Pointer<rlstructs.Image>, int);
final setWindowIcons = rlDyLib.lookupFunction<SetWindowIconsC, SetWindowIconsDart>('SetWindowIcons');

typedef SetWindowTitleC    = Void Function(Pointer<Utf8>);
typedef SetWindowTitleDart = void Function(Pointer<Utf8>);
final setWindowTitle = rlDyLib.lookupFunction<SetWindowTitleC, SetWindowTitleDart>('SetWindowTitle');

typedef SetWindowPositionC    = Void Function(Int32, Int32);
typedef SetWindowPositionDart = void Function(int, int);
final setWindowPosition = rlDyLib.lookupFunction<SetWindowPositionC, SetWindowPositionDart>('SetWindowPosition');

typedef SetWindowMonitorC    = Void Function(Int32);
typedef SetWindowMonitorDart = void Function(int);
final setWindowMonitor = rlDyLib.lookupFunction<SetWindowMonitorC, SetWindowMonitorDart>('SetWindowMonitor');

typedef SetWindowMinSizeC    = Void Function(Int32, Int32);
typedef SetWindowMinSizeDart = void Function(int, int);
final setWindowMinSize = rlDyLib.lookupFunction<SetWindowMinSizeC, SetWindowMinSizeDart>('SetWindowMinSize');

typedef SetWindowMaxSizeC    = Void Function(Int32, Int32);
typedef SetWindowMaxSizeDart = void Function(int, int);
final setWindowMaxSize = rlDyLib.lookupFunction<SetWindowMaxSizeC, SetWindowMaxSizeDart>('SetWindowMaxSize');

typedef SetWindowSizeC    = Void Function(Int32, Int32);
typedef SetWindowSizeDart = void Function(int, int);
final setWindowSize = rlDyLib.lookupFunction<SetWindowSizeC, SetWindowSizeDart>('SetWindowSize');

typedef SetWindowOpacityC    = Void Function(Float);
typedef SetWindowOpacityDart = void Function(double);
final setWindowOpacity = rlDyLib.lookupFunction<SetWindowOpacityC, SetWindowOpacityDart>('SetWindowOpacity');

typedef SetWindowFocusedC    = Void Function();
typedef SetWindowFocusedDart = void Function();
final setWindowFocused = rlDyLib.lookupFunction<SetWindowFocusedC, SetWindowFocusedDart>('SetWindowFocused');

typedef GetWindowHandleC    = Pointer<Void> Function();
typedef GetWindowHandleDart = Pointer<Void> Function();
final getWindowHandle = rlDyLib.lookupFunction<GetWindowHandleC, GetWindowHandleDart>('GetWindowHandle');

typedef GetScreenWidthC    = Int32 Function();
typedef GetScreenWidthDart = int Function();
final getScreenWidth = rlDyLib.lookupFunction<GetScreenWidthC, GetScreenWidthDart>('GetScreenWidth');

typedef GetScreenHeightC    = Int32 Function();
typedef GetScreenHeightDart = int Function();
final getScreenHeight = rlDyLib.lookupFunction<GetScreenHeightC, GetScreenHeightDart>('GetScreenHeight');

typedef GetRenderWidthC    = Int32 Function();
typedef GetRenderWidthDart = int Function();
final getRenderWidth = rlDyLib.lookupFunction<GetRenderWidthC, GetRenderWidthDart>('GetRenderWidth');

typedef GetRenderHeightC    = Int32 Function();
typedef GetRenderHeightDart = int Function();
final getRenderHeight = rlDyLib.lookupFunction<GetRenderHeightC, GetRenderHeightDart>('GetRenderHeight');

typedef GetMonitorCountC    = Int32 Function();
typedef GetMonitorCountDart = int Function();
final getMonitorCount = rlDyLib.lookupFunction<GetMonitorCountC, GetMonitorCountDart>('GetMonitorCount');

typedef GetCurrentMonitorC    = Int32 Function();
typedef GetCurrentMonitorDart = int Function();
final getCurrentMonitor = rlDyLib.lookupFunction<GetCurrentMonitorC, GetCurrentMonitorDart>('GetCurrentMonitor');

typedef GetMonitorPositionC    = rlstructs.Vector2 Function(Int32);
typedef GetMonitorPositionDart = rlstructs.Vector2 Function(int);
final getMonitorPosition = rlDyLib.lookupFunction<GetMonitorPositionC, GetMonitorPositionDart>('GetMonitorPosition');

typedef GetMonitorWidthC    = Int32 Function(Int32);
typedef GetMonitorWidthDart = int Function(int);
final getMonitorWidth = rlDyLib.lookupFunction<GetMonitorWidthC, GetMonitorWidthDart>('GetMonitorWidth');

typedef GetMonitorHeightC    = Int32 Function(Int32);
typedef GetMonitorHeightDart = int Function(int);
final getMonitorHeight = rlDyLib.lookupFunction<GetMonitorHeightC, GetMonitorHeightDart>('GetMonitorHeight');

typedef GetMonitorPhysicalWidthC    = Int32 Function(Int32);
typedef GetMonitorPhysicalWidthDart = int Function(int);
final getMonitorPhysicalWidth = rlDyLib.lookupFunction<GetMonitorPhysicalWidthC, GetMonitorPhysicalWidthDart>('GetMonitorPhysicalWidth');

typedef GetMonitorPhysicalHeightC    = Int32 Function(Int32);
typedef GetMonitorPhysicalHeightDart = int Function(int);
final getMonitorPhysicalHeight = rlDyLib.lookupFunction<GetMonitorPhysicalHeightC, GetMonitorPhysicalHeightDart>('GetMonitorPhysicalHeight');

typedef GetMonitorRefreshRateC    = Int32 Function(Int32);
typedef GetMonitorRefreshRateDart = int Function(int);
final getMonitorRefreshRate = rlDyLib.lookupFunction<GetMonitorRefreshRateC, GetMonitorRefreshRateDart>('GetMonitorRefreshRate');

typedef GetWindowPositionC    = rlstructs.Vector2 Function();
typedef GetWindowPositionDart = rlstructs.Vector2 Function();
final getWindowPosition = rlDyLib.lookupFunction<GetWindowPositionC, GetWindowPositionDart>('GetWindowPosition');

typedef GetWindowScaleDPIC    = rlstructs.Vector2 Function();
typedef GetWindowScaleDPIDart = rlstructs.Vector2 Function();
final getWindowScaleDPI = rlDyLib.lookupFunction<GetWindowScaleDPIC, GetWindowScaleDPIDart>('GetWindowScaleDPI');

typedef GetMonitorNameC    = Pointer<Utf8> Function(Int32);
typedef GetMonitorNameDart = Pointer<Utf8> Function(int);
final getMonitorName = rlDyLib.lookupFunction<GetMonitorNameC, GetMonitorNameDart>('GetMonitorName');

typedef SetClipboardTextC    = Void Function(Pointer<Utf8>);
typedef SetClipboardTextDart = void Function(Pointer<Utf8>);
final setClipboardText = rlDyLib.lookupFunction<SetClipboardTextC, SetClipboardTextDart>('SetClipboardText');

typedef GetClipboardTextC    = Pointer<Utf8> Function();
typedef GetClipboardTextDart = Pointer<Utf8> Function();
final getClipboardText = rlDyLib.lookupFunction<GetClipboardTextC, GetClipboardTextDart>('GetClipboardText');

typedef SetClipboardImageC    = Bool Function(rlstructs.Image);
typedef SetClipboardImageDart = bool Function(rlstructs.Image);
final setClipboardImage = rlDyLib.lookupFunction<SetClipboardImageC, SetClipboardImageDart>('SetClipboardImage');

typedef GetClipboardImageC    = rlstructs.Image Function();
typedef GetClipboardImageDart = rlstructs.Image Function();
final getClipboardImage = rlDyLib.lookupFunction<GetClipboardImageC, GetClipboardImageDart>('GetClipboardImage');

typedef EnableEventWaitingC    = Void Function();
typedef EnableEventWaitingDart = void Function();
final enableEventWaiting = rlDyLib.lookupFunction<EnableEventWaitingC, EnableEventWaitingDart>('EnableEventWaiting');

typedef DisableEventWaitingC    = Void Function();
typedef DisableEventWaitingDart = void Function();
final disableEventWaiting = rlDyLib.lookupFunction<DisableEventWaitingC, DisableEventWaitingDart>('DisableEventWaiting');

typedef TakeScreenshotC    = Void Function(Pointer<Utf8>);
typedef TakeScreenshotDart = void Function(Pointer<Utf8>);
final takeScreenshot = rlDyLib.lookupFunction<TakeScreenshotC, TakeScreenshotDart>('TakeScreenshot');

typedef SetConfigFlagsC    = Void Function(Uint32);
typedef SetConfigFlagsDart = void Function(int);
final setConfigFlags = rlDyLib.lookupFunction<SetConfigFlagsC, SetConfigFlagsDart>('SetConfigFlags');

typedef SetTargetFPSC    = Void Function(Int32);
typedef SetTargetFPSDart = void Function(int);
final setTargetFPS = rlDyLib.lookupFunction<SetTargetFPSC, SetTargetFPSDart>('SetTargetFPS');

typedef GetFrameTimeC    = Float Function();
typedef GetFrameTimeDart = double Function();
final getFrameTime = rlDyLib.lookupFunction<GetFrameTimeC, GetFrameTimeDart>('GetFrameTime');

typedef GetTimeC    = Double Function();
typedef GetTimeDart = double Function();
final getTime = rlDyLib.lookupFunction<GetTimeC, GetTimeDart>('GetTime');

typedef GetFPSC    = Int32 Function();
typedef GetFPSDart = int Function();
final getFPS = rlDyLib.lookupFunction<GetFPSC, GetFPSDart>('GetFPS');

typedef OpenURLC    = Void Function(Pointer<Utf8>);
typedef OpenURLDart = void Function(Pointer<Utf8>);
final openURL = rlDyLib.lookupFunction<OpenURLC, OpenURLDart>('OpenURL');

/// Window-related functions
abstract class Window {
  /// Initialize window and OpenGL context
  static void Init(int width, int height, String title) => using(
    (arena) => initWindow(width, height, title.toNativeUtf8(allocator: arena)),
  );

  /// Close window and unload OpenGL context
  static void Close() => closeWindow();

  /// Check if application should close (KEY_ESCAPE pressed or windows close icon clicked)
  static bool ShouldClose() => windowShouldClose();

  /// Check if window has been initialized successfully
  static bool IsReady() => isWindowReady();

  /// Check if window is currently fullscreen
  static bool IsFullscreen() => isWindowFullscreen();

  /// Check if window is currently hidden
  static bool IsHidden() => isWindowHidden();

  /// Check if window is currently minimized
  static bool IsMinimized() => isWindowMinimized();

  /// Check if window is currently maximized
  static bool IsMaximized() => isWindowMaximized();

  /// Check if window is currently focused
  static bool IsFocused() => isWindowFocused();

  /// Check if window has been resized last frame
  static bool IsResized() => isWindowResized();

  /// Check if one specific window flag is enabled
  static bool IsState(WinFlags flag) => isWindowState(flag.flag);

  /// Set window configuration state using flags
  static void SetState(WinFlags flags) => setWindowState(flags.flag);

  /// Setup init configuration flags (view FLAGS)
  static void SetFlags({
    bool vsync = false,
    bool fullscreen = false,
    bool resizable = false,
    bool undecorated = false,
    bool transparent = false,
    bool msaa4x = false,
    bool hidden = false,
    bool alwaysRun = false,
    bool minimized = false,
    bool maximized = false,
    bool unfocused = false,
    bool topmost = false,
    bool highDpi = false,
    bool mousePassthrough = false,
    bool borderless = false,
    bool interlaced = false,
  }) {
    int flags = 0;

    if (vsync) flags |= WinFlags.VSYNC_HINT.flag;
    if (fullscreen) flags |= WinFlags.FULLSCREEN_MODE.flag;
    if (resizable) flags |= WinFlags.RESIZABLE.flag;
    if (undecorated) flags |= WinFlags.UNDECORATED.flag;
    if (transparent) flags |= WinFlags.TRANSPARENT.flag;
    if (msaa4x) flags |= WinFlags.MSAA_4X_HINT.flag;
    if (hidden) flags |= WinFlags.HIDDEN.flag;
    if (alwaysRun) flags |= WinFlags.ALWAYS_RUN.flag;
    if (minimized) flags |= WinFlags.MINIMIZED.flag;
    if (maximized) flags |= WinFlags.MAXIMIZED.flag;
    if (unfocused) flags |= WinFlags.UNFOCUSED.flag;
    if (topmost) flags |= WinFlags.TOPMOST.flag;
    if (highDpi) flags |= WinFlags.HIGHDPI.flag;
    if (mousePassthrough) flags |= WinFlags.MOUSE_PASSTHROUGH.flag;
    if (borderless) flags |= WinFlags.BORDERLESS_WINDOWED_MODE.flag;
    if (interlaced) flags |= WinFlags.INTERLACED_HINT.flag;

    setConfigFlags(flags);
  }

  /// Takes a screenshot of current screen (filename extension defines format)
  static void TakeScreenshoot(String fileName) {
    using((Arena arena) {
      Pointer<Utf8> cfileName = fileName.toNativeUtf8(allocator: arena);

      takeScreenshot(cfileName);
    });
  }

  /// Clear window configuration state flags
  static void ClearState(WinFlags flags) => clearWindowState(flags.flag);

  /// Toggle window state: fullscreen/windowed, resizes monitor to match window resolution
  static void ToggleFullscreen() => toggleFullscreen();

  /// Toggle window state: borderless windowed, resizes window to match monitor resolution
  static void ToggleBorderlessed() => toggleBorderlessWindowed();

  /// Set window state: maximized, if resizable
  static void Maximize() => maximizeWindow();

  /// Set window state: minimized, if resizable
  static void Minimize() => minimizeWindow();

  /// Restore window from being minimized/maximized
  static void Restore() => restoreWindow();

  /// Set icon for window (single image, RGBA 32bit)
  static void SetIcon(Image image) => setWindowIcon(image.ref);

  /// Set icon for window (multiple images, RGBA 32bit)
  static void SetIcons(List<Image> images) {
    using((arena) {
      final imagesPtr = arena.allocate<rlstructs.Image>(sizeOf<rlstructs.Image>() * images.length);
      for (int x = 0; x < images.length; x++)
        imagesPtr[x] = images[x].ref;

      setWindowIcons(imagesPtr, images.length);
    });
  }

  /// Set title for window
  static void SetTitle(String title) =>
      using((arena) => setWindowTitle(title.toNativeUtf8(allocator: arena)));

  /// Set window position on screen
  static void SetPosition(int x, int y) => setWindowPosition(x, y);

  /// Set monitor for the current window
  static void SetMonitor(int monitor) => setWindowMonitor(monitor);

  /// Set window minimum dimensions (for FLAG_WINDOW_RESIZABLE)
  static void SetMinSize(int width, int height) => setWindowMinSize(width, height);

  /// Set window maximum dimensions (for FLAG_WINDOW_RESIZABLE)
  static void SetMaxSize(int width, int height) => setWindowMaxSize(width, height);

  /// Set window dimensions
  static void SetSize(int width, int height) => setWindowSize(width, height);

  /// Set window opacity [0.0f..1.0f]
  static void SetOpacity(double opacity) => setWindowOpacity(opacity);

  /// Set window focused
  static void SetFocused() => setWindowFocused();

  /// Get native window handle
  static Pointer<Void> GetHandle() => getWindowHandle();

  /// Get current screen width
  static int Width() => getScreenWidth();

  /// Get current screen height
  static int Height() => getScreenHeight();

  /// Get current render width (it considers HiDPI)
  static int RenderWidth() => getRenderWidth();

  /// Get current render height (it considers HiDPI)
  static int RenderHeight() => getRenderHeight();

  /// Get number of connected monitors
  static int GetMonitorCount() => getMonitorCount();

  /// Get current monitor where window is placed
  static int GetCurrentMonitor() => getCurrentMonitor();

  /// Get specified monitor position
  static rlstructs.Vector2 GetMonitorPosition(int monitor) =>
      getMonitorPosition(monitor);

  /// Get specified monitor width (current video mode used by monitor)
  static int GetMonitorWidth(int monitor) => getMonitorWidth(monitor);

  /// Get specified monitor height (current video mode used by monitor)
  static int GetMonitorHeight(int monitor) => getMonitorHeight(monitor);

  /// Get specified monitor physical width in millimetres
  static int GetMonitorPhysicalWidth(int monitor) => getMonitorPhysicalWidth(monitor);

  /// Get specified monitor physical height in millimetres
  static int GetMonitorPhysicalHeight(int monitor) =>
      getMonitorPhysicalHeight(monitor);

  /// Get specified monitor refresh rate
  static int GetMonitorRefreshRate(int monitor) => getMonitorRefreshRate(monitor);

  /// Get window position XY on monitor
  static rlstructs.Vector2 GetPosition() => getWindowPosition();

  /// Get window scale DPI factor
  static rlstructs.Vector2 GetScaleDPI() => getWindowScaleDPI();

  /// Get the human-readable, UTF-8 encoded name of the specified monitor
  static String GetMonitorName(int monitor) => getMonitorName(monitor).toDartString();

  /// Set clipboard text content
  static void SetClipboardText(String text) =>
      using((arena) => setClipboardText(text.toNativeUtf8(allocator: arena)));

  /// Get clipboard text content
  static String GetClipboardText() => getClipboardText().toDartString();

  /// Set clipboard image content
  static bool SetClipboardImage(Image image) => setClipboardImage(image.ref);

  /// Get clipboard image content
  static Image GetClipboardImage() => Image._Recieve(getClipboardImage());

  /// Enable waiting for events on EndDrawing(), no automatic event polling
  static void EnableEventWaiting() => enableEventWaiting();

  /// Disable waiting for events on EndDrawing(), automatic events polling
  static void DisableEventWaiting() => disableEventWaiting();

	/// Set target FPS (maximum)
	static void SetTargetFPS(int fps) => setTargetFPS(fps);

	/// Get time in seconds for last frame drawn (delta time)
	static num GetFrameTime() => getFrameTime();

	/// Get elapsed time in seconds since InitWindow()
	static double GetTime() => getTime();

	/// Get current FPS
	static int GetFPS() => getFPS();

	/// Open URL with default system browser (if available)
	static void OpenURL(String url) => using(((arena) => openURL(url.toNativeUtf8(allocator: arena))));
}

// dart format off
typedef ShowCursorC    = Void Function();
typedef ShowCursorDart = void Function();
final showCursor = rlDyLib.lookupFunction<ShowCursorC, ShowCursorDart>('ShowCursor');

typedef HideCursorC    = Void Function();
typedef HideCursorDart = void Function();
final hideCursor = rlDyLib.lookupFunction<HideCursorC, HideCursorDart>('HideCursor');

typedef IsCursorHiddenC    = Bool Function();
typedef IsCursorHiddenDart = bool Function();
final isCursorHidden = rlDyLib.lookupFunction<IsCursorHiddenC, IsCursorHiddenDart>('IsCursorHidden');

typedef EnableCursorC    = Void Function();
typedef EnableCursorDart = void Function();
final enableCursor = rlDyLib.lookupFunction<EnableCursorC, EnableCursorDart>('EnableCursor');

typedef DisableCursorC    = Void Function();
typedef DisableCursorDart = void Function();
final disableCursor = rlDyLib.lookupFunction<DisableCursorC, DisableCursorDart>('DisableCursor');

typedef SetMouseCursorC    = Void Function(Int32);
typedef SetMouseCursorDart = void Function(int);
final setMouseCursor = rlDyLib.lookupFunction<SetMouseCursorC, SetMouseCursorDart>('SetMouseCursor');

/// Cursor-related functions
abstract class Cursor {
	/// Show cursor
	static void Show() => showCursor();

	/// Hide cursor
	static void Hide() => hideCursor();

	/// Check if cursor is not visible
	static bool IsHidden() => isCursorHidden();

	/// Enable cursor (unlock cursor)
	static void Enable() => enableCursor();

	/// Disable cursor (lock cursor)
	static void Disable() => disableCursor();

	/// Set mouse cursor
	static void Set(MouseCursor cursor) => setMouseCursor(cursor.index);
}

typedef ClearBackgroundC    = Void Function(rlstructs.Color);
typedef ClearBackgroundDart = void Function(rlstructs.Color);
final clearBackground = rlDyLib.lookupFunction<ClearBackgroundC, ClearBackgroundDart>('ClearBackground');

typedef BeginDrawingC    = Void Function();
typedef BeginDrawingDart = void Function();
final beginDrawing = rlDyLib.lookupFunction<BeginDrawingC, BeginDrawingDart>('BeginDrawing');

typedef EndDrawingC    = Void Function();
typedef EndDrawingDart = void Function();
final endDrawing = rlDyLib.lookupFunction<EndDrawingC, EndDrawingDart>('EndDrawing');

typedef BeginMode2DC    = Void Function(rlstructs.Camera2D);
typedef BeginMode2DDart = void Function(rlstructs.Camera2D);
final beginMode2D = rlDyLib.lookupFunction<BeginMode2DC, BeginMode2DDart>('BeginMode2D');

typedef EndMode2DC    = Void Function();
typedef EndMode2DDart = void Function();
final endMode2D = rlDyLib.lookupFunction<EndMode2DC, EndMode2DDart>('EndMode2D');

typedef BeginMode3DC    = Void Function(rlstructs.Camera3D);
typedef BeginMode3DDart = void Function(rlstructs.Camera3D);
final beginMode3D = rlDyLib.lookupFunction<BeginMode3DC, BeginMode3DDart>('BeginMode3D');

typedef EndMode3DC    = Void Function();
typedef EndMode3DDart = void Function();
final endMode3D = rlDyLib.lookupFunction<EndMode3DC, EndMode3DDart>('EndMode3D');

typedef BeginTextureModeC    = Void Function(rlstructs.RenderTexture2D);
typedef BeginTextureModeDart = void Function(rlstructs.RenderTexture2D);
final beginTextureMode = rlDyLib.lookupFunction<BeginTextureModeC, BeginTextureModeDart>('BeginTextureMode');

typedef EndTextureModeC    = Void Function();
typedef EndTextureModeDart = void Function();
final endTextureMode = rlDyLib.lookupFunction<EndTextureModeC, EndTextureModeDart>('EndTextureMode');

typedef BeginShaderModeC    = Void Function(rlstructs.Shader);
typedef BeginShaderModeDart = void Function(rlstructs.Shader);
final beginShaderMode = rlDyLib.lookupFunction<BeginShaderModeC, BeginShaderModeDart>('BeginShaderMode');

typedef EndShaderModeC    = Void Function();
typedef EndShaderModeDart = void Function();
final endShaderMode = rlDyLib.lookupFunction<EndShaderModeC, EndShaderModeDart>('EndShaderMode');

typedef BeginBlendModeC    = Void Function(Int32);
typedef BeginBlendModeDart = void Function(int);
final beginBlendMode = rlDyLib.lookupFunction<BeginBlendModeC, BeginBlendModeDart>('BeginBlendMode');

typedef EndBlendModeC    = Void Function();
typedef EndBlendModeDart = void Function();
final endBlendMode = rlDyLib.lookupFunction<EndBlendModeC, EndBlendModeDart>('EndBlendMode');

typedef BeginScissorModeC    = Void Function(Int32, Int32, Int32, Int32);
typedef BeginScissorModeDart = void Function(int, int, int, int);
final beginScissorMode = rlDyLib.lookupFunction<BeginScissorModeC, BeginScissorModeDart>('BeginScissorMode');

typedef EndScissorModeC    = Void Function();
typedef EndScissorModeDart = void Function();
final endScissorMode = rlDyLib.lookupFunction<EndScissorModeC, EndScissorModeDart>('EndScissorMode');

typedef BeginVrStereoModeC    = Void Function(rlstructs.VrStereoConfig);
typedef BeginVrStereoModeDart = void Function(rlstructs.VrStereoConfig);
final beginVrStereoMode = rlDyLib.lookupFunction<BeginVrStereoModeC, BeginVrStereoModeDart>('BeginVrStereoMode');

typedef EndVrStereoModeC    = Void Function();
typedef EndVrStereoModeDart = void Function();
final endVrStereoMode = rlDyLib.lookupFunction<EndVrStereoModeC, EndVrStereoModeDart>('EndVrStereoMode');

/// AudioStream, custom audio stream
abstract class Drawing {
	/// Clear background (framebuffer) to color
	static void ClearBackground(rlstructs.Color color) => clearBackground(color);

	/// Begin canvas (framebuffer) drawing
	static void Begin() => beginDrawing();

	/// End canvas (framebuffer) drawing and swap buffers (double buffering)
	static void End() => endDrawing();

  /// Update screen by calling `Begin()` `renderLogic()` and `End()` while also clearing the background
  static void WithDefault({required void Function() renderLogic}) {
    Begin();
    renderLogic();
    End();
  }

	/// Begin 2D mode with custom camera (2D)
	static void BeginMode2D(rlstructs.Camera2D camera) => beginMode2D(camera);

	/// End 2D mode with custom camera
	static void EndMode2D() => endMode2D();

  /// Update screen by calling `Begin2D()` `renderLogic()` and `End2D()` while also clearing the backgroundbackground
  ///
  /// Use this on the main loop to work with Hot Reload
  static void With2DMode({
    required void Function() renderLogic,
    required rlstructs.Camera2D camera,
  }) {
    Begin();
    BeginMode2D(camera);
    renderLogic();
    EndMode2D();
    End();
  }

	/// Begin 3D mode with custom camera (3D)
	static void BeginMode3D(rlstructs.Camera camera) => beginMode3D(camera);

	/// End 3D mode and returns to default 2D orthographic mode
	static void EndMode3D() => endMode3D();

  /// Update screen by calling `Begin3D()` `renderLogic()` and `End3D()` while also clearing the background
  ///
  /// Use this on the main loop to work with Hot Reload
  static void With3DMode({
    required void Function() renderLogic,
    required rlstructs.Camera camera,
  }) {
    BeginMode3D(camera);
    renderLogic();
    EndMode3D();
  }

	/// Begin drawing to render texture
	static void BeginTextureMode(RenderTexture target) => beginTextureMode(target.ref);

	/// End drawing to render texture
	static void EndTextureMode() => endTextureMode();

  /// Update screen by calling `BeginTextureMode()` `renderLogic()` and `EndTextureMode()` while also clearing the backgroundbackground
  ///
  /// Use this on the main loop to work with Hot Reload
  static void WithTextureMode({
    required void Function() renderLogic,
    required RenderTexture2D render,
  }) {
    BeginTextureMode(render);
    renderLogic();
    EndTextureMode();
  }

	/// Begin custom shader drawing
	static void BeginShaderMode(Shader shader) => beginShaderMode(shader.ref);

	/// End custom shader drawing (use default shader)
	static void EndShaderMode() => endShaderMode();

  /// Update screen by calling `BeginShaderMode()` `renderLogic()` and `EndShaderMode()`
  ///
  /// Use this on the main loop to work with Hot Reload
  static void WithShaderMode({
    required Shader shader,
    required void Function() renderLogic,
  }) {
    BeginShaderMode(shader);
    renderLogic();
    EndShaderMode();
  }

	/// Begin blending mode (alpha, additive, multiplied, subtract, custom)
	static void BeginBlendMode(int mode) => beginBlendMode(mode);

	/// End blending mode (reset to default: alpha blending)
	static void EndBlendMode() => endBlendMode();

  /// Update screen by calling `BeginBlendMode()` `renderLogic()` and `EndBlendMode()`
  ///
  /// Use this on the main loop to work with Hot Reload
  static void WithBlendMode({
    required int mode,
    required void Function() renderLogic,
  }) {
    BeginBlendMode(mode);
    renderLogic();
    EndBlendMode();
  }

	/// Begin scissor mode (define screen area for following drawing)
	static void BeginScissorMode(int x, int y, int width, int height) => beginScissorMode(x, y, width, height);

	/// End scissor mode
	static void EndScissorMode() => endScissorMode();

  /// Update screen by calling `BeginScissorMode()` `renderLogic()` and `EndScissorMode()`
  ///
  /// Use this on the main loop to work with Hot Reload
  static void WithScissorMode({
    required rlstructs.Rectangle rect,
    required void Function() renderLogic,
  }) {
    BeginScissorMode(
      rect.x.round(),
      rect.y.round(),
      rect.width.round(),
      rect.height.round(),
    );
    renderLogic();
    EndScissorMode();
  }

	/// Begin stereo rendering (requires VR simulator)
	static void BeginVrStereoMode(rlstructs.VrStereoConfig config) => beginVrStereoMode(config);

	/// End stereo rendering (requires VR simulator)
	static void EndVrStereoMode() => endVrStereoMode();

  /// Update screen by calling `BeginVrStereoMode()` `renderLogic()` and `EndVrStereoMode()`
  ///
  /// Use this on the main loop to work with Hot Reload
  static void WithVrStereoMode({
    required rlstructs.VrStereoConfig config,
    required void Function() renderLogic,
  }) {
    BeginVrStereoMode(config);
    renderLogic();
    EndVrStereoMode();
  }
}

typedef GetScreenToWorldRayC    = rlstructs.Ray Function(rlstructs.Vector2, rlstructs.Camera);
typedef GetScreenToWorldRayDart = rlstructs.Ray Function(rlstructs.Vector2, rlstructs.Camera);
final getScreenToWorldRay = rlDyLib.lookupFunction<GetScreenToWorldRayC, GetScreenToWorldRayDart>('GetScreenToWorldRay');

typedef GetScreenToWorldRayExC    = rlstructs.Ray Function(rlstructs.Vector2, rlstructs.Camera, Int32, Int32);
typedef GetScreenToWorldRayExDart = rlstructs.Ray Function(rlstructs.Vector2, rlstructs.Camera, int, int);
final getScreenToWorldRayEx = rlDyLib.lookupFunction<GetScreenToWorldRayExC, GetScreenToWorldRayExDart>('GetScreenToWorldRayEx');

typedef GetWorldToScreenC    = rlstructs.Vector2 Function(rlstructs.Vector3, rlstructs.Camera);
typedef GetWorldToScreenDart = rlstructs.Vector2 Function(rlstructs.Vector3, rlstructs.Camera);
final getWorldToScreen = rlDyLib.lookupFunction<GetWorldToScreenC, GetWorldToScreenDart>('GetWorldToScreen');

typedef GetWorldToScreenExC    = rlstructs.Vector2 Function(rlstructs.Vector3, rlstructs.Camera, Int32, Int32);
typedef GetWorldToScreenExDart = rlstructs.Vector2 Function(rlstructs.Vector3, rlstructs.Camera, int, int);
final getWorldToScreenEx = rlDyLib.lookupFunction<GetWorldToScreenExC, GetWorldToScreenExDart>('GetWorldToScreenEx');

typedef GetWorldToScreen2DC    = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Camera2D);
typedef GetWorldToScreen2DDart = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Camera2D);
final getWorldToScreen2D = rlDyLib.lookupFunction<GetWorldToScreen2DC, GetWorldToScreen2DDart>('GetWorldToScreen2D');

typedef GetScreenToWorld2DC    = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Camera2D);
typedef GetScreenToWorld2DDart = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Camera2D);
final getScreenToWorld2D = rlDyLib.lookupFunction<GetScreenToWorld2DC, GetScreenToWorld2DDart>('GetScreenToWorld2D');

typedef GetCameraMatrixC    = rlstructs.Matrix Function(rlstructs.Camera);
typedef GetCameraMatrixDart = rlstructs.Matrix Function(rlstructs.Camera);
final getCameraMatrix = rlDyLib.lookupFunction<GetCameraMatrixC, GetCameraMatrixDart>('GetCameraMatrix');

typedef GetCameraMatrix2DC    = rlstructs.Matrix Function(rlstructs.Camera2D);
typedef GetCameraMatrix2DDart = rlstructs.Matrix Function(rlstructs.Camera2D);
final getCameraMatrix2D = rlDyLib.lookupFunction<GetCameraMatrix2DC, GetCameraMatrix2DDart>('GetCameraMatrix2D');

/// AudioStream, custom audio stream
abstract class ScreenToWorld {
	/// Get a ray trace from screen position (i.e mouse)
	static rlstructs.Ray GetRay(rlstructs.Vector2 position, rlstructs.Camera camera) => getScreenToWorldRay(position, camera);

	/// Get a ray trace from screen position (i.e mouse) in a viewport
	static rlstructs.Ray GetRayEx(rlstructs.Vector2 position, rlstructs.Camera camera, int width, int height) => getScreenToWorldRayEx(position, camera, width, height);

	/// Get screen space position for a 3d world space position
	static rlstructs.Vector2 GetWorldToScreen(rlstructs.Vector3 position, rlstructs.Camera camera) => getWorldToScreen(position, camera);

	/// Get sized screen space position for a 3d world space position
	static rlstructs.Vector2 GetWorldToScreenEx(rlstructs.Vector3 position, rlstructs.Camera camera, int width, int height) => getWorldToScreenEx(position, camera, width, height);

	/// Get screen space position for a 2d camera world space position
	static rlstructs.Vector2 GetWorldToScreen2D(rlstructs.Vector2 position, rlstructs.Camera2D camera) => getWorldToScreen2D(position, camera);

	/// Get world space position for a 2d camera screen space position
	static rlstructs.Vector2 Get2D(rlstructs.Vector2 position, rlstructs.Camera2D camera) => getScreenToWorld2D(position, camera);

	/// Get camera transform matrix (view matrix)
	static rlstructs.Matrix GetCameraMatrix(rlstructs.Camera camera) => getCameraMatrix(camera);

	/// Get camera 2d transform matrix
	static rlstructs.Matrix GetCameraMatrix2D(rlstructs.Camera2D camera) => getCameraMatrix2D(camera);
}

typedef IsKeyPressedC    = Bool Function(Int32);
typedef IsKeyPressedDart = bool Function(int);
final isKeyPressed = rlDyLib.lookupFunction<IsKeyPressedC, IsKeyPressedDart>('IsKeyPressed');

typedef IsKeyPressedRepeatC    = Bool Function(Int32);
typedef IsKeyPressedRepeatDart = bool Function(int);
final isKeyPressedRepeat = rlDyLib.lookupFunction<IsKeyPressedRepeatC, IsKeyPressedRepeatDart>('IsKeyPressedRepeat');

typedef IsKeyDownC    = Bool Function(Int32);
typedef IsKeyDownDart = bool Function(int);
final isKeyDown = rlDyLib.lookupFunction<IsKeyDownC, IsKeyDownDart>('IsKeyDown');

typedef IsKeyReleasedC    = Bool Function(Int32);
typedef IsKeyReleasedDart = bool Function(int);
final isKeyReleased = rlDyLib.lookupFunction<IsKeyReleasedC, IsKeyReleasedDart>('IsKeyReleased');

typedef IsKeyUpC    = Bool Function(Int32);
typedef IsKeyUpDart = bool Function(int);
final isKeyUp = rlDyLib.lookupFunction<IsKeyUpC, IsKeyUpDart>('IsKeyUp');

typedef GetKeyPressedC    = Int32 Function();
typedef GetKeyPressedDart = int Function();
final getKeyPressed = rlDyLib.lookupFunction<GetKeyPressedC, GetKeyPressedDart>('GetKeyPressed');

typedef GetCharPressedC    = Int32 Function();
typedef GetCharPressedDart = int Function();
final getCharPressed = rlDyLib.lookupFunction<GetCharPressedC, GetCharPressedDart>('GetCharPressed');

typedef GetKeyNameC    = Pointer<Utf8> Function(Int32);
typedef GetKeyNameDart = Pointer<Utf8> Function(int);
final getKeyName = rlDyLib.lookupFunction<GetKeyNameC, GetKeyNameDart>('GetKeyName');

typedef SetExitKeyC    = Void Function(Int32);
typedef SetExitKeyDart = void Function(int);
final setExitKey = rlDyLib.lookupFunction<SetExitKeyC, SetExitKeyDart>('SetExitKey');

/// Input-related functions: keyboard
abstract class Keyboard {
	/// Check if key has been pressed once
	static bool IsPressed(Key key) => isKeyPressed(key.value);

	/// Check if key has been pressed again
	static bool IsPressedRepeat(Key key) => isKeyPressedRepeat(key.value);

	/// Check if key is being pressed
	static bool IsDown(Key key) => isKeyDown(key.value);

	/// Check if key has been released once
	static bool IsReleased(Key key) => isKeyReleased(key.value);

	/// Check if key is NOT being pressed
	static bool IsUp(Key key) => isKeyUp(key.value);

	/// Get key pressed (keycode), call it multiple times for keys queued, returns 0 when the queue is empty
	static int GetPressed() => getKeyPressed();

	/// Get char pressed (unicode), call it multiple times for chars queued, returns 0 when the queue is empty
	static int GetCharPressed() => getCharPressed();

	/// Get name of a QWERTY key on the current keyboard layout (eg returns string 'q' for KEY_A on an AZERTY keyboard)
	static String GetName(Key key) => getKeyName(key.value).toDartString();

	/// Set a custom key to exit program (default is ESC)
	static void SetExit(Key key) => setExitKey(key.value);
}

typedef IsGamepadAvailableC    = Bool Function(Int32);
typedef IsGamepadAvailableDart = bool Function(int);
final isGamepadAvailable = rlDyLib.lookupFunction<IsGamepadAvailableC, IsGamepadAvailableDart>('IsGamepadAvailable');

typedef GetGamepadNameC    = Pointer<Utf8> Function(Int32);
typedef GetGamepadNameDart = Pointer<Utf8> Function(int);
final getGamepadName = rlDyLib.lookupFunction<GetGamepadNameC, GetGamepadNameDart>('GetGamepadName');

typedef IsGamepadButtonPressedC    = Bool Function(Int32, Int32);
typedef IsGamepadButtonPressedDart = bool Function(int, int);
final isGamepadButtonPressed = rlDyLib.lookupFunction<IsGamepadButtonPressedC, IsGamepadButtonPressedDart>('IsGamepadButtonPressed');

typedef IsGamepadButtonDownC    = Bool Function(Int32, Int32);
typedef IsGamepadButtonDownDart = bool Function(int, int);
final isGamepadButtonDown = rlDyLib.lookupFunction<IsGamepadButtonDownC, IsGamepadButtonDownDart>('IsGamepadButtonDown');

typedef IsGamepadButtonReleasedC    = Bool Function(Int32, Int32);
typedef IsGamepadButtonReleasedDart = bool Function(int, int);
final isGamepadButtonReleased = rlDyLib.lookupFunction<IsGamepadButtonReleasedC, IsGamepadButtonReleasedDart>('IsGamepadButtonReleased');

typedef IsGamepadButtonUpC    = Bool Function(Int32, Int32);
typedef IsGamepadButtonUpDart = bool Function(int, int);
final isGamepadButtonUp = rlDyLib.lookupFunction<IsGamepadButtonUpC, IsGamepadButtonUpDart>('IsGamepadButtonUp');

typedef GetGamepadButtonPressedC    = Int32 Function();
typedef GetGamepadButtonPressedDart = int Function();
final getGamepadButtonPressed = rlDyLib.lookupFunction<GetGamepadButtonPressedC, GetGamepadButtonPressedDart>('GetGamepadButtonPressed');

typedef GetGamepadAxisCountC    = Int32 Function(Int32);
typedef GetGamepadAxisCountDart = int Function(int);
final getGamepadAxisCount = rlDyLib.lookupFunction<GetGamepadAxisCountC, GetGamepadAxisCountDart>('GetGamepadAxisCount');

typedef GetGamepadAxisMovementC    = Float Function(Int32, Int32);
typedef GetGamepadAxisMovementDart = double Function(int, int);
final getGamepadAxisMovement = rlDyLib.lookupFunction<GetGamepadAxisMovementC, GetGamepadAxisMovementDart>('GetGamepadAxisMovement');

typedef SetGamepadMappingsC    = Int32 Function(Pointer<Utf8>);
typedef SetGamepadMappingsDart = int Function(Pointer<Utf8>);
final setGamepadMappings = rlDyLib.lookupFunction<SetGamepadMappingsC, SetGamepadMappingsDart>('SetGamepadMappings');

typedef SetGamepadVibrationC    = Void Function(Int32, Float, Float, Float);
typedef SetGamepadVibrationDart = void Function(int, double, double, double);
final setGamepadVibration = rlDyLib.lookupFunction<SetGamepadVibrationC, SetGamepadVibrationDart>('SetGamepadVibration');

/// Input-related functions: gamepads
abstract class Gamepad {
	/// Check if gamepad is available
	static bool IsAvailable(int gamepad) => isGamepadAvailable(gamepad);

	/// Get gamepad internal name id
	static String GetName(int gamepad) => getGamepadName(gamepad).toDartString();

	/// Check if gamepad button has been pressed once
	static bool IsButtonPressed(int gamepad, GamepadButton button) => isGamepadButtonPressed(gamepad, button.index);

	/// Check if gamepad button is being pressed
	static bool IsButtonDown(int gamepad, GamepadButton button) => isGamepadButtonDown(gamepad, button.index);

	/// Check if gamepad button has been released once
	static bool IsButtonReleased(int gamepad, GamepadButton button) => isGamepadButtonReleased(gamepad, button.index);

	/// Check if gamepad button is NOT being pressed
	static bool IsButtonUp(int gamepad, GamepadButton button) => isGamepadButtonUp(gamepad, button.index);

	/// Get the last gamepad button pressed
	static int GetButtonPressed() => getGamepadButtonPressed();

	/// Get axis count for a gamepad
	static int GetAxisCount(int gamepad) => getGamepadAxisCount(gamepad);

	/// Get movement value for a gamepad axis
	static num GetAxisMovement(int gamepad, int axis) => getGamepadAxisMovement(gamepad, axis);

	/// Set internal gamepad mappings (SDL_GameControllerDB)
	static int SetMappings(String mappings) => using((arena) => setGamepadMappings(mappings.toNativeUtf8(allocator: arena)));

	/// Set gamepad vibration for both motors (duration in seconds)
	static void SetVibration(int gamepad, double leftMotor, double rightMotor, double duration) => setGamepadVibration(gamepad, leftMotor, rightMotor, duration);
}

typedef IsMouseButtonPressedC    = Bool Function(Int32);
typedef IsMouseButtonPressedDart = bool Function(int);
final isMouseButtonPressed = rlDyLib.lookupFunction<IsMouseButtonPressedC, IsMouseButtonPressedDart>('IsMouseButtonPressed');

typedef IsMouseButtonDownC    = Bool Function(Int32);
typedef IsMouseButtonDownDart = bool Function(int);
final isMouseButtonDown = rlDyLib.lookupFunction<IsMouseButtonDownC, IsMouseButtonDownDart>('IsMouseButtonDown');

typedef IsMouseButtonReleasedC    = Bool Function(Int32);
typedef IsMouseButtonReleasedDart = bool Function(int);
final isMouseButtonReleased = rlDyLib.lookupFunction<IsMouseButtonReleasedC, IsMouseButtonReleasedDart>('IsMouseButtonReleased');

typedef IsMouseButtonUpC    = Bool Function(Int32);
typedef IsMouseButtonUpDart = bool Function(int);
final isMouseButtonUp = rlDyLib.lookupFunction<IsMouseButtonUpC, IsMouseButtonUpDart>('IsMouseButtonUp');

typedef GetMouseXC    = Int32 Function();
typedef GetMouseXDart = int Function();
final getMouseX = rlDyLib.lookupFunction<GetMouseXC, GetMouseXDart>('GetMouseX');

typedef GetMouseYC    = Int32 Function();
typedef GetMouseYDart = int Function();
final getMouseY = rlDyLib.lookupFunction<GetMouseYC, GetMouseYDart>('GetMouseY');

typedef GetMousePositionC    = rlstructs.Vector2 Function();
typedef GetMousePositionDart = rlstructs.Vector2 Function();
final getMousePosition = rlDyLib.lookupFunction<GetMousePositionC, GetMousePositionDart>('GetMousePosition');

typedef GetMouseDeltaC    = rlstructs.Vector2 Function();
typedef GetMouseDeltaDart = rlstructs.Vector2 Function();
final getMouseDelta = rlDyLib.lookupFunction<GetMouseDeltaC, GetMouseDeltaDart>('GetMouseDelta');

typedef SetMousePositionC    = Void Function(Int32, Int32);
typedef SetMousePositionDart = void Function(int, int);
final setMousePosition = rlDyLib.lookupFunction<SetMousePositionC, SetMousePositionDart>('SetMousePosition');

typedef SetMouseOffsetC    = Void Function(Int32, Int32);
typedef SetMouseOffsetDart = void Function(int, int);
final setMouseOffset = rlDyLib.lookupFunction<SetMouseOffsetC, SetMouseOffsetDart>('SetMouseOffset');

typedef SetMouseScaleC    = Void Function(Float, Float);
typedef SetMouseScaleDart = void Function(double, double);
final setMouseScale = rlDyLib.lookupFunction<SetMouseScaleC, SetMouseScaleDart>('SetMouseScale');

typedef GetMouseWheelMoveC    = Float Function();
typedef GetMouseWheelMoveDart = double Function();
final getMouseWheelMove = rlDyLib.lookupFunction<GetMouseWheelMoveC, GetMouseWheelMoveDart>('GetMouseWheelMove');

typedef GetMouseWheelMoveVC    = rlstructs.Vector2 Function();
typedef GetMouseWheelMoveVDart = rlstructs.Vector2 Function();
final getMouseWheelMoveV = rlDyLib.lookupFunction<GetMouseWheelMoveVC, GetMouseWheelMoveVDart>('GetMouseWheelMoveV');

typedef IsCursorOnScreenC    = Bool Function();
typedef IsCursorOnScreenDart = bool Function();
final isCursorOnScreen = rlDyLib.lookupFunction<IsCursorOnScreenC, IsCursorOnScreenDart>('IsCursorOnScreen');

/// Input-related functions: mouse
abstract class Mouse {
	/// Check if mouse button has been pressed once
	static bool IsPressed(MouseButton button) => isMouseButtonPressed(button.index);

	/// Check if mouse button is being pressed
	static bool IsDown(MouseButton button) => isMouseButtonDown(button.index);

	/// Check if mouse button has been released once
	static bool IsReleased(MouseButton button) => isMouseButtonReleased(button.index);

	/// Check if mouse button is NOT being pressed
	static bool IsUp(MouseButton button) => isMouseButtonUp(button.index);

	/// Get mouse position X
	static int GetX() => getMouseX();

	/// Get mouse position Y
	static int GetY() => getMouseY();

	/// Get mouse position XY
	static rlstructs.Vector2 GetPosition() => getMousePosition();

	/// Get mouse delta between frames
	static rlstructs.Vector2 GetDelta() => getMouseDelta();

	/// Set mouse position XY
	static void SetPosition(int x, int y) => setMousePosition(x, y);

	/// Set mouse offset
	static void SetOffset(int offsetX, int offsetY) => setMouseOffset(offsetX, offsetY);

	/// Set mouse scaling
	static void SetScale(double scaleX, double scaleY) => setMouseScale(scaleX, scaleY);

	/// Get mouse wheel movement for X or Y, whichever is larger
	static num GetWheelMove() => getMouseWheelMove();

	/// Get mouse wheel movement for both X and Y
	static rlstructs.Vector2 GetWheelMoveV() => getMouseWheelMoveV();

	/// Check if cursor is on the screen
	static bool IsOnScreen() => isCursorOnScreen();
}

typedef GetTouchXC    = Int32 Function();
typedef GetTouchXDart = int Function();
final getTouchX = rlDyLib.lookupFunction<GetTouchXC, GetTouchXDart>('GetTouchX');

typedef GetTouchYC    = Int32 Function();
typedef GetTouchYDart = int Function();
final getTouchY = rlDyLib.lookupFunction<GetTouchYC, GetTouchYDart>('GetTouchY');

typedef GetTouchPositionC    = rlstructs.Vector2 Function(Int32);
typedef GetTouchPositionDart = rlstructs.Vector2 Function(int);
final getTouchPosition = rlDyLib.lookupFunction<GetTouchPositionC, GetTouchPositionDart>('GetTouchPosition');

typedef GetTouchPointIdC    = Int32 Function(Int32);
typedef GetTouchPointIdDart = int Function(int);
final getTouchPointId = rlDyLib.lookupFunction<GetTouchPointIdC, GetTouchPointIdDart>('GetTouchPointId');

typedef GetTouchPointCountC    = Int32 Function();
typedef GetTouchPointCountDart = int Function();
final getTouchPointCount = rlDyLib.lookupFunction<GetTouchPointCountC, GetTouchPointCountDart>('GetTouchPointCount');

/// Input-related functions: touch
abstract class Touch {
	/// Get touch position X for touch point 0 (relative to screen size)
	static int GetX() => getTouchX();

	/// Get touch position Y for touch point 0 (relative to screen size)
	static int GetY() => getTouchY();

	/// Get touch position XY for a touch point index (relative to screen size)
	static rlstructs.Vector2 GetPosition(int index) => getTouchPosition(index);

	/// Get touch point identifier for provided index
	static int GetPointId(int index) => getTouchPointId(index);

	/// Get number of touch points
	static int GetPointCount() => getTouchPointCount();
}

typedef SetGesturesEnabledC    = Void Function(Uint32);
typedef SetGesturesEnabledDart = void Function(int);
final setGesturesEnabled = rlDyLib.lookupFunction<SetGesturesEnabledC, SetGesturesEnabledDart>('SetGesturesEnabled');

typedef IsGestureDetectedC    = Bool Function(Uint32);
typedef IsGestureDetectedDart = bool Function(int);
final isGestureDetected = rlDyLib.lookupFunction<IsGestureDetectedC, IsGestureDetectedDart>('IsGestureDetected');

typedef GetGestureDetectedC    = Int32 Function();
typedef GetGestureDetectedDart = int Function();
final getGestureDetected = rlDyLib.lookupFunction<GetGestureDetectedC, GetGestureDetectedDart>('GetGestureDetected');

typedef GetGestureHoldDurationC    = Float Function();
typedef GetGestureHoldDurationDart = double Function();
final getGestureHoldDuration = rlDyLib.lookupFunction<GetGestureHoldDurationC, GetGestureHoldDurationDart>('GetGestureHoldDuration');

typedef GetGestureDragVectorC    = rlstructs.Vector2 Function();
typedef GetGestureDragVectorDart = rlstructs.Vector2 Function();
final getGestureDragVector = rlDyLib.lookupFunction<GetGestureDragVectorC, GetGestureDragVectorDart>('GetGestureDragVector');

typedef GetGestureDragAngleC    = Float Function();
typedef GetGestureDragAngleDart = double Function();
final getGestureDragAngle = rlDyLib.lookupFunction<GetGestureDragAngleC, GetGestureDragAngleDart>('GetGestureDragAngle');

typedef GetGesturePinchVectorC    = rlstructs.Vector2 Function();
typedef GetGesturePinchVectorDart = rlstructs.Vector2 Function();
final getGesturePinchVector = rlDyLib.lookupFunction<GetGesturePinchVectorC, GetGesturePinchVectorDart>('GetGesturePinchVector');

typedef GetGesturePinchAngleC    = Float Function();
typedef GetGesturePinchAngleDart = double Function();
final getGesturePinchAngle = rlDyLib.lookupFunction<GetGesturePinchAngleC, GetGesturePinchAngleDart>('GetGesturePinchAngle');

abstract class Gestures {
	/// Enable a set of gestures using flags
	static void SetEnabled({
    bool tap = false,
    bool doubleTap = false,
    bool hold = false,
    bool drag = false,
    bool swipeRight = false,
    bool swipeLeft = false,
    bool swipeUp = false,
    bool swipeDown = false,
    bool pinchIn = false,
    bool pinchOut = false,
  }) {
    int flags = 0;

    if (tap) flags |= Gesture.TAP.value;
    if (doubleTap) flags |= Gesture.DOUBLETAP.value;
    if (hold) flags |= Gesture.HOLD.value;
    if (drag) flags |= Gesture.DRAG.value;
    if (swipeRight) flags |= Gesture.SWIPE_RIGHT.value;
    if (swipeLeft) flags |= Gesture.SWIPE_LEFT.value;
    if (swipeUp) flags |= Gesture.SWIPE_UP.value;
    if (swipeDown) flags |= Gesture.SWIPE_DOWN.value;
    if (pinchIn) flags |= Gesture.PINCH_IN.value;
    if (pinchOut) flags |= Gesture.PINCH_OUT.value;

    setGesturesEnabled(flags);
  }

	/// Check if gesture has been detected
	static bool IsDetected(Gesture gesture) => isGestureDetected(gesture.value);

	/// Get latest detected gesture
	static int GetDetected() => getGestureDetected();

	/// Get gesture hold time in seconds
	static num GetHoldDuration() => getGestureHoldDuration();

	/// Get gesture drag vector
	static rlstructs.Vector2 GetDragVector() => getGestureDragVector();

	/// Get gesture drag angle
	static num GetDragAngle() => getGestureDragAngle();

	/// Get gesture pinch delta
	static rlstructs.Vector2 GetPinchVector() => getGesturePinchVector();

	/// Get gesture pinch angle
	static num GetPinchAngle() => getGesturePinchAngle();
}

typedef DrawPixelC    = Void Function(Int32, Int32, rlstructs.Color);
typedef DrawPixelDart = void Function(int, int, rlstructs.Color);
final drawPixel = rlDyLib.lookupFunction<DrawPixelC, DrawPixelDart>('DrawPixel');

typedef DrawPixelVC    = Void Function(rlstructs.Vector2, rlstructs.Color);
typedef DrawPixelVDart = void Function(rlstructs.Vector2, rlstructs.Color);
final drawPixelV = rlDyLib.lookupFunction<DrawPixelVC, DrawPixelVDart>('DrawPixelV');

typedef DrawLineC    = Void Function(Int32, Int32, Int32, Int32, rlstructs.Color);
typedef DrawLineDart = void Function(int, int, int, int, rlstructs.Color);
final drawLine = rlDyLib.lookupFunction<DrawLineC, DrawLineDart>('DrawLine');

typedef DrawLineVC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color);
typedef DrawLineVDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color);
final drawLineV = rlDyLib.lookupFunction<DrawLineVC, DrawLineVDart>('DrawLineV');

typedef DrawLineExC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawLineExDart = void Function(rlstructs.Vector2, rlstructs.Vector2, double, rlstructs.Color);
final drawLineEx = rlDyLib.lookupFunction<DrawLineExC, DrawLineExDart>('DrawLineEx');

typedef DrawLineStripC    = Void Function(Pointer<rlstructs.Vector2>, Int32, rlstructs.Color);
typedef DrawLineStripDart = void Function(Pointer<rlstructs.Vector2>, int, rlstructs.Color);
final drawLineStrip = rlDyLib.lookupFunction<DrawLineStripC, DrawLineStripDart>('DrawLineStrip');

typedef DrawLineBezierC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawLineBezierDart = void Function(rlstructs.Vector2, rlstructs.Vector2, double, rlstructs.Color);
final drawLineBezier = rlDyLib.lookupFunction<DrawLineBezierC, DrawLineBezierDart>('DrawLineBezier');

typedef DrawLineDashedC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, Int32, Int32, rlstructs.Color);
typedef DrawLineDashedDart = void Function(rlstructs.Vector2, rlstructs.Vector2, int, int, rlstructs.Color);
final drawLineDashed = rlDyLib.lookupFunction<DrawLineDashedC, DrawLineDashedDart>('DrawLineDashed');

typedef DrawTriangleC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color);
typedef DrawTriangleDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color);
final drawTriangle = rlDyLib.lookupFunction<DrawTriangleC, DrawTriangleDart>('DrawTriangle');

typedef DrawTriangleGradientC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color, rlstructs.Color, rlstructs.Color);
typedef DrawTriangleGradientDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color, rlstructs.Color, rlstructs.Color);
final drawTriangleGradient = rlDyLib.lookupFunction<DrawTriangleGradientC, DrawTriangleGradientDart>('DrawTriangleGradient');

typedef DrawTriangleLinesC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color);
typedef DrawTriangleLinesDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color);
final drawTriangleLines = rlDyLib.lookupFunction<DrawTriangleLinesC, DrawTriangleLinesDart>('DrawTriangleLines');

typedef DrawTriangleLinesExC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawTriangleLinesExDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, double, rlstructs.Color);
final drawTriangleLinesEx = rlDyLib.lookupFunction<DrawTriangleLinesExC, DrawTriangleLinesExDart>('DrawTriangleLinesEx');

typedef DrawTriangleFanC    = Void Function(Pointer<rlstructs.Vector2>, Int32, rlstructs.Color);
typedef DrawTriangleFanDart = void Function(Pointer<rlstructs.Vector2>, int, rlstructs.Color);
final drawTriangleFan = rlDyLib.lookupFunction<DrawTriangleFanC, DrawTriangleFanDart>('DrawTriangleFan');

typedef DrawTriangleStripC    = Void Function(Pointer<rlstructs.Vector2>, Int32, rlstructs.Color);
typedef DrawTriangleStripDart = void Function(Pointer<rlstructs.Vector2>, int, rlstructs.Color);
final drawTriangleStrip = rlDyLib.lookupFunction<DrawTriangleStripC, DrawTriangleStripDart>('DrawTriangleStrip');

typedef DrawRectangleC    = Void Function(Int32, Int32, Int32, Int32, rlstructs.Color);
typedef DrawRectangleDart = void Function(int, int, int, int, rlstructs.Color);
final drawRectangle = rlDyLib.lookupFunction<DrawRectangleC, DrawRectangleDart>('DrawRectangle');

typedef DrawRectangleVC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color);
typedef DrawRectangleVDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Color);
final drawRectangleV = rlDyLib.lookupFunction<DrawRectangleVC, DrawRectangleVDart>('DrawRectangleV');

typedef DrawRectangleRecC    = Void Function(rlstructs.Rectangle, rlstructs.Color);
typedef DrawRectangleRecDart = void Function(rlstructs.Rectangle, rlstructs.Color);
final drawRectangleRec = rlDyLib.lookupFunction<DrawRectangleRecC, DrawRectangleRecDart>('DrawRectangleRec');

typedef DrawRectangleProC    = Void Function(rlstructs.Rectangle, rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawRectangleProDart = void Function(rlstructs.Rectangle, rlstructs.Vector2, double, rlstructs.Color);
final drawRectanglePro = rlDyLib.lookupFunction<DrawRectangleProC, DrawRectangleProDart>('DrawRectanglePro');

typedef DrawRectangleGradientVC    = Void Function(Int32, Int32, Int32, Int32, rlstructs.Color, rlstructs.Color);
typedef DrawRectangleGradientVDart = void Function(int, int, int, int, rlstructs.Color, rlstructs.Color);
final drawRectangleGradientV = rlDyLib.lookupFunction<DrawRectangleGradientVC, DrawRectangleGradientVDart>('DrawRectangleGradientV');

typedef DrawRectangleGradientHC    = Void Function(Int32, Int32, Int32, Int32, rlstructs.Color, rlstructs.Color);
typedef DrawRectangleGradientHDart = void Function(int, int, int, int, rlstructs.Color, rlstructs.Color);
final drawRectangleGradientH = rlDyLib.lookupFunction<DrawRectangleGradientHC, DrawRectangleGradientHDart>('DrawRectangleGradientH');

typedef DrawRectangleGradientExC    = Void Function(rlstructs.Rectangle, rlstructs.Color, rlstructs.Color, rlstructs.Color, rlstructs.Color);
typedef DrawRectangleGradientExDart = void Function(rlstructs.Rectangle, rlstructs.Color, rlstructs.Color, rlstructs.Color, rlstructs.Color);
final drawRectangleGradientEx = rlDyLib.lookupFunction<DrawRectangleGradientExC, DrawRectangleGradientExDart>('DrawRectangleGradientEx');

typedef DrawRectangleLinesC    = Void Function(Int32, Int32, Int32, Int32, rlstructs.Color);
typedef DrawRectangleLinesDart = void Function(int, int, int, int, rlstructs.Color);
final drawRectangleLines = rlDyLib.lookupFunction<DrawRectangleLinesC, DrawRectangleLinesDart>('DrawRectangleLines');

typedef DrawRectangleLinesExC    = Void Function(rlstructs.Rectangle, Float, rlstructs.Color);
typedef DrawRectangleLinesExDart = void Function(rlstructs.Rectangle, double, rlstructs.Color);
final drawRectangleLinesEx = rlDyLib.lookupFunction<DrawRectangleLinesExC, DrawRectangleLinesExDart>('DrawRectangleLinesEx');

typedef DrawRectangleRoundedC    = Void Function(rlstructs.Rectangle, Float, Int32, rlstructs.Color);
typedef DrawRectangleRoundedDart = void Function(rlstructs.Rectangle, double, int, rlstructs.Color);
final drawRectangleRounded = rlDyLib.lookupFunction<DrawRectangleRoundedC, DrawRectangleRoundedDart>('DrawRectangleRounded');

typedef DrawRectangleRoundedLinesC    = Void Function(rlstructs.Rectangle, Float, Int32, rlstructs.Color);
typedef DrawRectangleRoundedLinesDart = void Function(rlstructs.Rectangle, double, int, rlstructs.Color);
final drawRectangleRoundedLines = rlDyLib.lookupFunction<DrawRectangleRoundedLinesC, DrawRectangleRoundedLinesDart>('DrawRectangleRoundedLines');

typedef DrawRectangleRoundedLinesExC    = Void Function(rlstructs.Rectangle, Float, Int32, Float, rlstructs.Color);
typedef DrawRectangleRoundedLinesExDart = void Function(rlstructs.Rectangle, double, int, double, rlstructs.Color);
final drawRectangleRoundedLinesEx = rlDyLib.lookupFunction<DrawRectangleRoundedLinesExC, DrawRectangleRoundedLinesExDart>('DrawRectangleRoundedLinesEx');

typedef DrawPolyC    = Void Function(rlstructs.Vector2, Int32, Float, Float, rlstructs.Color);
typedef DrawPolyDart = void Function(rlstructs.Vector2, int, double, double, rlstructs.Color);
final drawPoly = rlDyLib.lookupFunction<DrawPolyC, DrawPolyDart>('DrawPoly');

typedef DrawPolyLinesC    = Void Function(rlstructs.Vector2, Int32, Float, Float, rlstructs.Color);
typedef DrawPolyLinesDart = void Function(rlstructs.Vector2, int, double, double, rlstructs.Color);
final drawPolyLines = rlDyLib.lookupFunction<DrawPolyLinesC, DrawPolyLinesDart>('DrawPolyLines');

typedef DrawPolyLinesExC    = Void Function(rlstructs.Vector2, Int32, Float, Float, Float, rlstructs.Color);
typedef DrawPolyLinesExDart = void Function(rlstructs.Vector2, int, double, double, double, rlstructs.Color);
final drawPolyLinesEx = rlDyLib.lookupFunction<DrawPolyLinesExC, DrawPolyLinesExDart>('DrawPolyLinesEx');

typedef DrawCircleC    = Void Function(Int32, Int32, Float, rlstructs.Color);
typedef DrawCircleDart = void Function(int, int, double, rlstructs.Color);
final drawCircle = rlDyLib.lookupFunction<DrawCircleC, DrawCircleDart>('DrawCircle');

typedef DrawCircleVC    = Void Function(rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawCircleVDart = void Function(rlstructs.Vector2, double, rlstructs.Color);
final drawCircleV = rlDyLib.lookupFunction<DrawCircleVC, DrawCircleVDart>('DrawCircleV');

typedef DrawCircleGradientC    = Void Function(rlstructs.Vector2, Float, rlstructs.Color, rlstructs.Color);
typedef DrawCircleGradientDart = void Function(rlstructs.Vector2, double, rlstructs.Color, rlstructs.Color);
final drawCircleGradient = rlDyLib.lookupFunction<DrawCircleGradientC, DrawCircleGradientDart>('DrawCircleGradient');

typedef DrawCircleSectorC    = Void Function(rlstructs.Vector2, Float, Float, Float, Int32, rlstructs.Color);
typedef DrawCircleSectorDart = void Function(rlstructs.Vector2, double, double, double, int, rlstructs.Color);
final drawCircleSector = rlDyLib.lookupFunction<DrawCircleSectorC, DrawCircleSectorDart>('DrawCircleSector');

typedef DrawCircleSectorLinesC    = Void Function(rlstructs.Vector2, Float, Float, Float, Int32, rlstructs.Color);
typedef DrawCircleSectorLinesDart = void Function(rlstructs.Vector2, double, double, double, int, rlstructs.Color);
final drawCircleSectorLines = rlDyLib.lookupFunction<DrawCircleSectorLinesC, DrawCircleSectorLinesDart>('DrawCircleSectorLines');

typedef DrawCircleSectorLinesExC    = Void Function(rlstructs.Vector2, Float, Float, Float, Int32, Float, rlstructs.Color);
typedef DrawCircleSectorLinesExDart = void Function(rlstructs.Vector2, double, double, double, int, double, rlstructs.Color);
final drawCircleSectorLinesEx = rlDyLib.lookupFunction<DrawCircleSectorLinesExC, DrawCircleSectorLinesExDart>('DrawCircleSectorLinesEx');

typedef DrawCircleLinesC    = Void Function(Int32, Int32, Float, rlstructs.Color);
typedef DrawCircleLinesDart = void Function(int, int, double, rlstructs.Color);
final drawCircleLines = rlDyLib.lookupFunction<DrawCircleLinesC, DrawCircleLinesDart>('DrawCircleLines');

typedef DrawCircleLinesVC    = Void Function(rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawCircleLinesVDart = void Function(rlstructs.Vector2, double, rlstructs.Color);
final drawCircleLinesV = rlDyLib.lookupFunction<DrawCircleLinesVC, DrawCircleLinesVDart>('DrawCircleLinesV');

typedef DrawCircleLinesExC    = Void Function(rlstructs.Vector2, Float, Float, rlstructs.Color);
typedef DrawCircleLinesExDart = void Function(rlstructs.Vector2, double, double, rlstructs.Color);
final drawCircleLinesEx = rlDyLib.lookupFunction<DrawCircleLinesExC, DrawCircleLinesExDart>('DrawCircleLinesEx');

typedef DrawEllipseC    = Void Function(Int32, Int32, Float, Float, rlstructs.Color);
typedef DrawEllipseDart = void Function(int, int, double, double, rlstructs.Color);
final drawEllipse = rlDyLib.lookupFunction<DrawEllipseC, DrawEllipseDart>('DrawEllipse');

typedef DrawEllipseVC    = Void Function(rlstructs.Vector2, Float, Float, rlstructs.Color);
typedef DrawEllipseVDart = void Function(rlstructs.Vector2, double, double, rlstructs.Color);
final drawEllipseV = rlDyLib.lookupFunction<DrawEllipseVC, DrawEllipseVDart>('DrawEllipseV');

typedef DrawEllipseLinesC    = Void Function(Int32, Int32, Float, Float, rlstructs.Color);
typedef DrawEllipseLinesDart = void Function(int, int, double, double, rlstructs.Color);
final drawEllipseLines = rlDyLib.lookupFunction<DrawEllipseLinesC, DrawEllipseLinesDart>('DrawEllipseLines');

typedef DrawEllipseLinesVC    = Void Function(rlstructs.Vector2, Float, Float, rlstructs.Color);
typedef DrawEllipseLinesVDart = void Function(rlstructs.Vector2, double, double, rlstructs.Color);
final drawEllipseLinesV = rlDyLib.lookupFunction<DrawEllipseLinesVC, DrawEllipseLinesVDart>('DrawEllipseLinesV');

typedef DrawEllipseLinesExC    = Void Function(rlstructs.Vector2, Float, Float, Float, rlstructs.Color);
typedef DrawEllipseLinesExDart = void Function(rlstructs.Vector2, double, double, double, rlstructs.Color);
final drawEllipseLinesEx = rlDyLib.lookupFunction<DrawEllipseLinesExC, DrawEllipseLinesExDart>('DrawEllipseLinesEx');

typedef DrawRingC    = Void Function(rlstructs.Vector2, Float, Float, Float, Float, Int32, rlstructs.Color);
typedef DrawRingDart = void Function(rlstructs.Vector2, double, double, double, double, int, rlstructs.Color);
final drawRing = rlDyLib.lookupFunction<DrawRingC, DrawRingDart>('DrawRing');

typedef DrawRingLinesC    = Void Function(rlstructs.Vector2, Float, Float, Float, Float, Int32, rlstructs.Color);
typedef DrawRingLinesDart = void Function(rlstructs.Vector2, double, double, double, double, int, rlstructs.Color);
final drawRingLines = rlDyLib.lookupFunction<DrawRingLinesC, DrawRingLinesDart>('DrawRingLines');

typedef DrawRingLinesExC    = Void Function(rlstructs.Vector2, Float, Float, Float, Float, Int32, Float, rlstructs.Color);
typedef DrawRingLinesExDart = void Function(rlstructs.Vector2, double, double, double, double, int, double, rlstructs.Color);
final drawRingLinesEx = rlDyLib.lookupFunction<DrawRingLinesExC, DrawRingLinesExDart>('DrawRingLinesEx');

/// Basic shapes drawing functions
abstract class Shapes {
  /// Draw a pixel using geometry [Can be slow, use with care]
  static void DrawPixel(int posX, int posY, [rlstructs.Color? color]) =>
      drawPixel(posX, posY, color ?? rlstructs.Color.WHITE());

  /// Draw a pixel using geometry (Vector version) [Can be slow, use with care]
  static void DrawPixelV(
    rlstructs.Vector2 position, [
    rlstructs.Color? color,
  ]) => drawPixelV(position, color ?? rlstructs.Color.WHITE());

  /// Draw a line
  static void DrawLine(
    int startPosX,
    int startPosY,
    int endPosX,
    int endPosY, [
    rlstructs.Color? color,
  ]) => drawLine(
    startPosX,
    startPosY,
    endPosX,
    endPosY,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw a line (using gl lines)
  static void DrawLineV(
    rlstructs.Vector2 startPos,
    rlstructs.Vector2 endPos, [
    rlstructs.Color? color,
  ]) => drawLineV(startPos, endPos, color ?? rlstructs.Color.WHITE());

  /// Draw a line (using triangles/quads)
  static void DrawLineEx(
    rlstructs.Vector2 startPos,
    rlstructs.Vector2 endPos,
    double thick, [
    rlstructs.Color? color,
  ]) => drawLineEx(startPos, endPos, thick, color ?? rlstructs.Color.WHITE());

  /// Draw lines sequence (using gl lines)
  static void DrawLineStrip(
    List<rlstructs.Vector2> points, [
    rlstructs.Color? color,
  ]) {
    using((Arena arena) {
      final pointsPtr = arena.allocate<rlstructs.Vector2>(
        sizeOf<rlstructs.Vector2>() * points.length,
      );
      for (int x = 0; x < points.length; x++) pointsPtr[x] = points[x];

      drawLineStrip(pointsPtr, points.length, color ?? rlstructs.Color.WHITE());
    });
  }

  /// Draw line segment cubic-bezier in-out interpolation
  static void DrawLineBezier(
    rlstructs.Vector2 startPos,
    rlstructs.Vector2 endPos,
    double thick, [
    rlstructs.Color? color,
  ]) =>
      drawLineBezier(startPos, endPos, thick, color ?? rlstructs.Color.WHITE());

  /// Draw a dashed line
  static void DrawLineDashed(
    rlstructs.Vector2 startPos,
    rlstructs.Vector2 endPos,
    int dashSize,
    int spaceSize, [
    rlstructs.Color? color,
  ]) => drawLineDashed(
    startPos,
    endPos,
    dashSize,
    spaceSize,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw a color-filled triangle, counter-clockwise vertex order
  static void DrawTriangle(
    rlstructs.Vector2 v1,
    rlstructs.Vector2 v2,
    rlstructs.Vector2 v3, [
    rlstructs.Color? color,
  ]) => drawTriangle(v1, v2, v3, color ?? rlstructs.Color.WHITE());

  /// Draw triangle with interpolated colors, counter-clockwise vertex/color order
  static void DrawTriangleGradient(
    rlstructs.Vector2 v1,
    rlstructs.Vector2 v2,
    rlstructs.Vector2 v3,
    rlstructs.Color c1,
    rlstructs.Color c2,
    rlstructs.Color c3,
  ) => drawTriangleGradient(v1, v2, v3, c1, c2, c3);

  /// Draw triangle outline, counter-clockwise vertex order
  static void DrawTriangleLines(
    rlstructs.Vector2 v1,
    rlstructs.Vector2 v2,
    rlstructs.Vector2 v3, [
    rlstructs.Color? color,
  ]) => drawTriangleLines(v1, v2, v3, color ?? rlstructs.Color.WHITE());

  /// Draw triangle outline with line thickness, counter-clockwise vertex order
  static void DrawTriangleLinesEx(
    rlstructs.Vector2 v1,
    rlstructs.Vector2 v2,
    rlstructs.Vector2 v3,
    double thick, [
    rlstructs.Color? color,
  ]) =>
      drawTriangleLinesEx(v1, v2, v3, thick, color ?? rlstructs.Color.WHITE());

  /// Draw a triangle fan defined by points (first vertex is the center)
  static void DrawTriangleFan(
    List<rlstructs.Vector2> points,
    int pointCount, [
    rlstructs.Color? color,
  ]) {
    using((Arena arena) {
      final cpoints = arena.allocate<rlstructs.Vector2>(
        sizeOf<rlstructs.Vector2>() * points.length,
      );
      for (int x = 0; x < points.length; x++) cpoints[x] = points[x];

      drawTriangleFan(cpoints, points.length, color ?? rlstructs.Color.WHITE());
    });
  }

  /// Draw a triangle strip defined by points
  static void DrawTriangleStrip(
    List<rlstructs.Vector2> points,
    int pointCount, [
    rlstructs.Color? color,
  ]) {
    using((Arena arena) {
      final cpoints = arena.allocate<rlstructs.Vector2>(
        sizeOf<rlstructs.Vector2>() * points.length,
      );
      for (int x = 0; x < points.length; x++) cpoints[x] = points[x];

      drawTriangleStrip(
        cpoints,
        points.length,
        color ?? rlstructs.Color.WHITE(),
      );
    });
  }

  /// Draw a color-filled rectangle
  static void DrawRectangle(
    int posX,
    int posY,
    int width,
    int height, [
    rlstructs.Color? color,
  ]) => drawRectangle(
    posX,
    posY,
    width,
    height,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw a color-filled rectangle (Vector version)
  static void DrawRectangleV(
    rlstructs.Vector2 position,
    rlstructs.Vector2 size, [
    rlstructs.Color? color,
  ]) => drawRectangleV(position, size, color ?? rlstructs.Color.WHITE());

  /// Draw a color-filled rectangle
  static void DrawRectangleRec(
    rlstructs.Rectangle rec, [
    rlstructs.Color? color,
  ]) => drawRectangleRec(rec, color ?? rlstructs.Color.WHITE());

  /// Draw a color-filled rectangle with pro parameters
  static void DrawRectanglePro(
    rlstructs.Rectangle rec, {
    rlstructs.Vector2? origin,
    double? rotation,
    rlstructs.Color? color,
  }) => drawRectanglePro(
    rec,
    origin ?? rlstructs.Vector2.Zero(),
    rotation ?? 0.0,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw a vertical-gradient-filled rectangle
  static void DrawRectangleGradientV(
    int posX,
    int posY,
    int width,
    int height,
    rlstructs.Color top,
    rlstructs.Color bottom,
  ) => drawRectangleGradientV(posX, posY, width, height, top, bottom);

  /// Draw a horizontal-gradient-filled rectangle
  static void DrawRectangleGradientH(
    int posX,
    int posY,
    int width,
    int height,
    rlstructs.Color left,
    rlstructs.Color right,
  ) => drawRectangleGradientH(posX, posY, width, height, left, right);

  /// Draw a gradient-filled rectangle with custom vertex colors, counter-clockwise color order
  static void DrawRectangleGradientEx(
    rlstructs.Rectangle rec,
    rlstructs.Color col1,
    rlstructs.Color col2,
    rlstructs.Color col3,
    rlstructs.Color col4,
  ) => drawRectangleGradientEx(rec, col1, col2, col3, col4);

  /// Draw rectangle outline
  static void DrawRectangleLines(
    int posX,
    int posY,
    int width,
    int height, [
    rlstructs.Color? color,
  ]) => drawRectangleLines(
    posX,
    posY,
    width,
    height,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw rectangle outline with line thickness
  static void DrawRectangleLinesEx(
    rlstructs.Rectangle rec,
    double thick, [
    rlstructs.Color? color,
  ]) => drawRectangleLinesEx(rec, thick, color ?? rlstructs.Color.WHITE());

  /// Draw rectangle with rounded edges
  static void DrawRectangleRounded(
    rlstructs.Rectangle rec,
    double roundness,
    int segments, [
    rlstructs.Color? color,
  ]) => drawRectangleRounded(
    rec,
    roundness,
    segments,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw rectangle lines with rounded edges
  static void DrawRectangleRoundedLines(
    rlstructs.Rectangle rec,
    double roundness,
    int segments, [
    rlstructs.Color? color,
  ]) => drawRectangleRoundedLines(
    rec,
    roundness,
    segments,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw rectangle lines with rounded edges outline and line thickness
  static void DrawRectangleRoundedLinesEx(
    rlstructs.Rectangle rec,
    double roundness,
    int segments,
    double thick, [
    rlstructs.Color? color,
  ]) => drawRectangleRoundedLinesEx(
    rec,
    roundness,
    segments,
    thick,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw a polygon of n sides
  static void DrawPoly(
    rlstructs.Vector2 center,
    int sides,
    double radius,
    double rotation, [
    rlstructs.Color? color,
  ]) => drawPoly(
    center,
    sides,
    radius,
    rotation,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw a polygon outline of n sides
  static void DrawPolyLines(
    rlstructs.Vector2 center,
    int sides,
    double radius,
    double rotation, [
    rlstructs.Color? color,
  ]) => drawPolyLines(
    center,
    sides,
    radius,
    rotation,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw a polygon outline of n sides with line thickness
  static void DrawPolyLinesEx(
    rlstructs.Vector2 center,
    int sides,
    double radius,
    double rotation,
    double thick, [
    rlstructs.Color? color,
  ]) => drawPolyLinesEx(
    center,
    sides,
    radius,
    rotation,
    thick,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw a color-filled circle
  static void DrawCircle(
    int centerX,
    int centerY,
    double radius, [
    rlstructs.Color? color,
  ]) => drawCircle(centerX, centerY, radius, color ?? rlstructs.Color.WHITE());

  /// Draw a color-filled circle (Vector version)
  static void DrawCircleV(
    rlstructs.Vector2 center,
    double radius, [
    rlstructs.Color? color,
  ]) => drawCircleV(center, radius, color ?? rlstructs.Color.WHITE());

  /// Draw a gradient-filled circle
  static void DrawCircleGradient(
    rlstructs.Vector2 center,
    double radius,
    rlstructs.Color inner,
    rlstructs.Color outer,
  ) => drawCircleGradient(center, radius, inner, outer);

  /// Draw a piece of a circle
  static void DrawCircleSector(
    rlstructs.Vector2 center,
    double radius,
    double startAngle,
    double endAngle,
    int segments, [
    rlstructs.Color? color,
  ]) => drawCircleSector(
    center,
    radius,
    startAngle,
    endAngle,
    segments,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw circle sector outline
  static void DrawCircleSectorLines(
    rlstructs.Vector2 center,
    double radius,
    double startAngle,
    double endAngle,
    int segments, [
    rlstructs.Color? color,
  ]) => drawCircleSectorLines(
    center,
    radius,
    startAngle,
    endAngle,
    segments,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw circle sector outline with thickness
  static void DrawCircleSectorLinesEx(
    rlstructs.Vector2 center,
    double radius,
    double startAngle,
    double endAngle,
    int segments,
    double thick, [
    rlstructs.Color? color,
  ]) => drawCircleSectorLinesEx(
    center,
    radius,
    startAngle,
    endAngle,
    segments,
    thick,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw circle outline
  static void DrawCircleLines(
    int centerX,
    int centerY,
    double radius, [
    rlstructs.Color? color,
  ]) => drawCircleLines(
    centerX,
    centerY,
    radius,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw circle outline (Vector version)
  static void DrawCircleLinesV(
    rlstructs.Vector2 center,
    double radius, [
    rlstructs.Color? color,
  ]) => drawCircleLinesV(center, radius, color ?? rlstructs.Color.WHITE());

  /// Draw circle outline with line thickness
  static void DrawCircleLinesEx(
    rlstructs.Vector2 center,
    double radius,
    double thick, [
    rlstructs.Color? color,
  ]) => drawCircleLinesEx(
    center,
    radius,
    thick,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw ellipse
  static void DrawEllipse(
    int centerX,
    int centerY,
    double radiusH,
    double radiusV, [
    rlstructs.Color? color,
  ]) => drawEllipse(
    centerX,
    centerY,
    radiusH,
    radiusV,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw ellipse (Vector version)
  static void DrawEllipseV(
    rlstructs.Vector2 center,
    double radiusH,
    double radiusV, [
    rlstructs.Color? color,
  ]) =>
      drawEllipseV(center, radiusH, radiusV, color ?? rlstructs.Color.WHITE());

  /// Draw ellipse outline
  static void DrawEllipseLines(
    int centerX,
    int centerY,
    double radiusH,
    double radiusV, [
    rlstructs.Color? color,
  ]) => drawEllipseLines(
    centerX,
    centerY,
    radiusH,
    radiusV,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw ellipse outline (Vector version)
  static void DrawEllipseLinesV(
    rlstructs.Vector2 center,
    double radiusH,
    double radiusV, [
    rlstructs.Color? color,
  ]) => drawEllipseLinesV(
    center,
    radiusH,
    radiusV,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw ellipse outline with line thickness
  static void DrawEllipseLinesEx(
    rlstructs.Vector2 center,
    double radiusH,
    double radiusV,
    double thick, [
    rlstructs.Color? color,
  ]) => drawEllipseLinesEx(
    center,
    radiusH,
    radiusV,
    thick,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw ring
  static void DrawRing(
    rlstructs.Vector2 center,
    double innerRadius,
    double outerRadius,
    double startAngle,
    double endAngle,
    int segments, [
    rlstructs.Color? color,
  ]) => drawRing(
    center,
    innerRadius,
    outerRadius,
    startAngle,
    endAngle,
    segments,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw ring outline
  static void DrawRingLines(
    rlstructs.Vector2 center,
    double innerRadius,
    double outerRadius,
    double startAngle,
    double endAngle,
    int segments, [
    rlstructs.Color? color,
  ]) => drawRingLines(
    center,
    innerRadius,
    outerRadius,
    startAngle,
    endAngle,
    segments,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw ring outline with line thickness
  static void DrawRingLinesEx(
    rlstructs.Vector2 center,
    double innerRadius,
    double outerRadius,
    double startAngle,
    double endAngle,
    int segments,
    double thick, [
    rlstructs.Color? color,
  ]) => drawRingLinesEx(
    center,
    innerRadius,
    outerRadius,
    startAngle,
    endAngle,
    segments,
    thick,
    color ?? rlstructs.Color.WHITE(),
  );
}

typedef DrawSplineLinearC    = Void Function(Pointer<rlstructs.Vector2>, Int32, Float, rlstructs.Color);
typedef DrawSplineLinearDart = void Function(Pointer<rlstructs.Vector2>, int, double, rlstructs.Color);
final drawSplineLinear = rlDyLib.lookupFunction<DrawSplineLinearC, DrawSplineLinearDart>('DrawSplineLinear');

typedef DrawSplineBasisC    = Void Function(Pointer<rlstructs.Vector2>, Int32, Float, rlstructs.Color);
typedef DrawSplineBasisDart = void Function(Pointer<rlstructs.Vector2>, int, double, rlstructs.Color);
final drawSplineBasis = rlDyLib.lookupFunction<DrawSplineBasisC, DrawSplineBasisDart>('DrawSplineBasis');

typedef DrawSplineCatmullRomC    = Void Function(Pointer<rlstructs.Vector2>, Int32, Float, rlstructs.Color);
typedef DrawSplineCatmullRomDart = void Function(Pointer<rlstructs.Vector2>, int, double, rlstructs.Color);
final drawSplineCatmullRom = rlDyLib.lookupFunction<DrawSplineCatmullRomC, DrawSplineCatmullRomDart>('DrawSplineCatmullRom');

typedef DrawSplineBezierQuadraticC    = Void Function(Pointer<rlstructs.Vector2>, Int32, Float, rlstructs.Color);
typedef DrawSplineBezierQuadraticDart = void Function(Pointer<rlstructs.Vector2>, int, double, rlstructs.Color);
final drawSplineBezierQuadratic = rlDyLib.lookupFunction<DrawSplineBezierQuadraticC, DrawSplineBezierQuadraticDart>('DrawSplineBezierQuadratic');

typedef DrawSplineBezierCubicC    = Void Function(Pointer<rlstructs.Vector2>, Int32, Float, rlstructs.Color);
typedef DrawSplineBezierCubicDart = void Function(Pointer<rlstructs.Vector2>, int, double, rlstructs.Color);
final drawSplineBezierCubic = rlDyLib.lookupFunction<DrawSplineBezierCubicC, DrawSplineBezierCubicDart>('DrawSplineBezierCubic');

typedef DrawSplineSegmentLinearC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawSplineSegmentLinearDart = void Function(rlstructs.Vector2, rlstructs.Vector2, double, rlstructs.Color);
final drawSplineSegmentLinear = rlDyLib.lookupFunction<DrawSplineSegmentLinearC, DrawSplineSegmentLinearDart>('DrawSplineSegmentLinear');

typedef DrawSplineSegmentBasisC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawSplineSegmentBasisDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, double, rlstructs.Color);
final drawSplineSegmentBasis = rlDyLib.lookupFunction<DrawSplineSegmentBasisC, DrawSplineSegmentBasisDart>('DrawSplineSegmentBasis');

typedef DrawSplineSegmentCatmullRomC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawSplineSegmentCatmullRomDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, double, rlstructs.Color);
final drawSplineSegmentCatmullRom = rlDyLib.lookupFunction<DrawSplineSegmentCatmullRomC, DrawSplineSegmentCatmullRomDart>('DrawSplineSegmentCatmullRom');

typedef DrawSplineSegmentBezierQuadraticC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawSplineSegmentBezierQuadraticDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, double, rlstructs.Color);
final drawSplineSegmentBezierQuadratic = rlDyLib.lookupFunction<DrawSplineSegmentBezierQuadraticC, DrawSplineSegmentBezierQuadraticDart>('DrawSplineSegmentBezierQuadratic');

typedef DrawSplineSegmentBezierCubicC    = Void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Float, rlstructs.Color);
typedef DrawSplineSegmentBezierCubicDart = void Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, double, rlstructs.Color);
final drawSplineSegmentBezierCubic = rlDyLib.lookupFunction<DrawSplineSegmentBezierCubicC, DrawSplineSegmentBezierCubicDart>('DrawSplineSegmentBezierCubic');

typedef GetSplinePointLinearC    = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, Float);
typedef GetSplinePointLinearDart = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, double);
final getSplinePointLinear = rlDyLib.lookupFunction<GetSplinePointLinearC, GetSplinePointLinearDart>('GetSplinePointLinear');

typedef GetSplinePointBasisC    = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Float);
typedef GetSplinePointBasisDart = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, double);
final getSplinePointBasis = rlDyLib.lookupFunction<GetSplinePointBasisC, GetSplinePointBasisDart>('GetSplinePointBasis');

typedef GetSplinePointCatmullRomC    = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Float);
typedef GetSplinePointCatmullRomDart = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, double);
final getSplinePointCatmullRom = rlDyLib.lookupFunction<GetSplinePointCatmullRomC, GetSplinePointCatmullRomDart>('GetSplinePointCatmullRom');

typedef GetSplinePointBezierQuadraticC    = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Float);
typedef GetSplinePointBezierQuadraticDart = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, double);
final getSplinePointBezierQuadratic = rlDyLib.lookupFunction<GetSplinePointBezierQuadraticC, GetSplinePointBezierQuadraticDart>('GetSplinePointBezierQuadratic');

typedef GetSplinePointBezierCubicC    = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Float);
typedef GetSplinePointBezierCubicDart = rlstructs.Vector2 Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, double);
final getSplinePointBezierCubic = rlDyLib.lookupFunction<GetSplinePointBezierCubicC, GetSplinePointBezierCubicDart>('GetSplinePointBezierCubic');

/// Splines drawing functions
abstract class Spline {
  /// Draw spline: Linear, minimum 2 points
  static void DrawLinear(
    List<rlstructs.Vector2> points,
    double thick, [
    rlstructs.Color? color,
  ]) {
    using((Arena arena) {
      final cpoints = arena.allocate<rlstructs.Vector2>(
        sizeOf<rlstructs.Vector2>() * points.length,
      );
      for (int x = 0; x < points.length; x++) cpoints[x] = points[x];

      drawSplineLinear(
        cpoints,
        points.length,
        thick,
        color ?? rlstructs.Color.WHITE(),
      );
    });
  }

  /// Draw spline: B-Spline, minimum 4 points
  static void DrawBasis(
    List<rlstructs.Vector2> points,
    double thick, [
    rlstructs.Color? color,
  ]) {
    using((Arena arena) {
      final cpoints = arena.allocate<rlstructs.Vector2>(
        sizeOf<rlstructs.Vector2>() * points.length,
      );
      for (int x = 0; x < points.length; x++) cpoints[x] = points[x];

      drawSplineBasis(
        cpoints,
        points.length,
        thick,
        color ?? rlstructs.Color.WHITE(),
      );
    });
  }

  /// Draw spline: Catmull-Rom, minimum 4 points
  static void DrawCatmullRom(
    List<rlstructs.Vector2> points,
    double thick, {
    rlstructs.Color? color,
  }) {
    using((Arena arena) {
      final cpoints = arena.allocate<rlstructs.Vector2>(
        sizeOf<rlstructs.Vector2>() * points.length,
      );
      for (int x = 0; x < points.length; x++) cpoints[x] = points[x];

      drawSplineCatmullRom(
        cpoints,
        points.length,
        thick,
        color ?? rlstructs.Color.WHITE(),
      );
    });
  }

  /// Draw spline: Quadratic Bezier, minimum 3 points (1 control point): [p1, c2, p3, c4...]
  static void DrawBezierQuadratic(
    List<rlstructs.Vector2> points,
    double thick, {
    rlstructs.Color? color,
  }) {
    using((Arena arena) {
      final cpoints = arena.allocate<rlstructs.Vector2>(
        sizeOf<rlstructs.Vector2>() * points.length,
      );
      for (int x = 0; x < points.length; x++) cpoints[x] = points[x];

      drawSplineBezierQuadratic(
        cpoints,
        points.length,
        thick,
        color ?? rlstructs.Color.WHITE(),
      );
    });
  }

  /// Draw spline: Cubic Bezier, minimum 4 points (2 control points): [p1, c2, c3, p4, c5, c6...]
  static void DrawBezierCubic(
    List<rlstructs.Vector2> points,
    double thick, {
    rlstructs.Color? color,
  }) {
    using((Arena arena) {
      final cpoints = arena.allocate<rlstructs.Vector2>(
        sizeOf<rlstructs.Vector2>() * points.length,
      );
      for (int x = 0; x < points.length; x++) cpoints[x] = points[x];

      drawSplineBezierCubic(
        cpoints,
        points.length,
        thick,
        color ?? rlstructs.Color.WHITE(),
      );
    });
  }

  /// Draw spline segment: Linear, 2 points
  static void DrawSegmentLinear(
    rlstructs.Vector2 p1,
    rlstructs.Vector2 p2,
    double thick, {
    rlstructs.Color? color,
  }) =>
      drawSplineSegmentLinear(p1, p2, thick, color ?? rlstructs.Color.WHITE());

  /// Draw spline segment: B-Spline, 4 points
  static void DrawSegmentBasis(
    rlstructs.Vector2 p1,
    rlstructs.Vector2 p2,
    rlstructs.Vector2 p3,
    rlstructs.Vector2 p4,
    double thick, {
    rlstructs.Color? color,
  }) {
    drawSplineSegmentBasis(
      p1,
      p2,
      p3,
      p4,
      thick,
      color ?? rlstructs.Color.WHITE(),
    );
  }

  /// Draw spline segment: Catmull-Rom, 4 points
  static void DrawSegmentCatmullRom(
    rlstructs.Vector2 p1,
    rlstructs.Vector2 p2,
    rlstructs.Vector2 p3,
    rlstructs.Vector2 p4,
    double thick, {
    rlstructs.Color? color,
  }) => drawSplineSegmentCatmullRom(
    p1,
    p2,
    p3,
    p4,
    thick,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw spline segment: Quadratic Bezier, 2 points, 1 control point
  static void DrawSegmentBezierQuadratic(
    rlstructs.Vector2 p1,
    rlstructs.Vector2 c2,
    rlstructs.Vector2 p3,
    double thick, {
    rlstructs.Color? color,
  }) => drawSplineSegmentBezierQuadratic(
    p1,
    c2,
    p3,
    thick,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Draw spline segment: Cubic Bezier, 2 points, 2 control points
  static void DrawSegmentBezierCubic(
    rlstructs.Vector2 p1,
    rlstructs.Vector2 c2,
    rlstructs.Vector2 c3,
    rlstructs.Vector2 p4,
    double thick, {
    rlstructs.Color? color,
  }) => drawSplineSegmentBezierCubic(
    p1,
    c2,
    c3,
    p4,
    thick,
    color ?? rlstructs.Color.WHITE(),
  );

  /// Get (evaluate) spline point: Linear
  static rlstructs.Vector2 GetPointLinear(
    rlstructs.Vector2 startPos,
    rlstructs.Vector2 endPos,
    double t,
  ) => getSplinePointLinear(startPos, endPos, t);

  /// Get (evaluate) spline point: B-Spline
  static rlstructs.Vector2 GetPointBasis(
    rlstructs.Vector2 p1,
    rlstructs.Vector2 p2,
    rlstructs.Vector2 p3,
    rlstructs.Vector2 p4,
    double t,
  ) => getSplinePointBasis(p1, p2, p3, p4, t);

  /// Get (evaluate) spline point: Catmull-Rom
  static rlstructs.Vector2 GetPointCatmullRom(
    rlstructs.Vector2 p1,
    rlstructs.Vector2 p2,
    rlstructs.Vector2 p3,
    rlstructs.Vector2 p4,
    double t,
  ) => getSplinePointCatmullRom(p1, p2, p3, p4, t);

  /// Get (evaluate) spline point: Quadratic Bezier
  static rlstructs.Vector2 GetPointBezierQuadratic(
    rlstructs.Vector2 p1,
    rlstructs.Vector2 c2,
    rlstructs.Vector2 p3,
    double t,
  ) => getSplinePointBezierQuadratic(p1, c2, p3, t);

  /// Get (evaluate) spline point: Cubic Bezier
  static rlstructs.Vector2 GetPointBezierCubic(
    rlstructs.Vector2 p1,
    rlstructs.Vector2 c2,
    rlstructs.Vector2 c3,
    rlstructs.Vector2 p4,
    double t,
  ) => getSplinePointBezierCubic(p1, c2, c3, p4, t);
}

typedef CheckCollisionRecsC    = Bool Function(rlstructs.Rectangle, rlstructs.Rectangle);
typedef CheckCollisionRecsDart = bool Function(rlstructs.Rectangle, rlstructs.Rectangle);
final checkCollisionRecs = rlDyLib.lookupFunction<CheckCollisionRecsC, CheckCollisionRecsDart>('CheckCollisionRecs');

typedef CheckCollisionCirclesC    = Bool Function(rlstructs.Vector2, Float, rlstructs.Vector2, Float);
typedef CheckCollisionCirclesDart = bool Function(rlstructs.Vector2, double, rlstructs.Vector2, double);
final checkCollisionCircles = rlDyLib.lookupFunction<CheckCollisionCirclesC, CheckCollisionCirclesDart>('CheckCollisionCircles');

typedef CheckCollisionCircleRecC    = Bool Function(rlstructs.Vector2, Float, rlstructs.Rectangle);
typedef CheckCollisionCircleRecDart = bool Function(rlstructs.Vector2, double, rlstructs.Rectangle);
final checkCollisionCircleRec = rlDyLib.lookupFunction<CheckCollisionCircleRecC, CheckCollisionCircleRecDart>('CheckCollisionCircleRec');

typedef CheckCollisionCircleLineC    = Bool Function(rlstructs.Vector2, Float, rlstructs.Vector2, rlstructs.Vector2);
typedef CheckCollisionCircleLineDart = bool Function(rlstructs.Vector2, double, rlstructs.Vector2, rlstructs.Vector2);
final checkCollisionCircleLine = rlDyLib.lookupFunction<CheckCollisionCircleLineC, CheckCollisionCircleLineDart>('CheckCollisionCircleLine');

typedef CheckCollisionPointRecC    = Bool Function(rlstructs.Vector2, rlstructs.Rectangle);
typedef CheckCollisionPointRecDart = bool Function(rlstructs.Vector2, rlstructs.Rectangle);
final checkCollisionPointRec = rlDyLib.lookupFunction<CheckCollisionPointRecC, CheckCollisionPointRecDart>('CheckCollisionPointRec');

typedef CheckCollisionPointCircleC    = Bool Function(rlstructs.Vector2, rlstructs.Vector2, Float);
typedef CheckCollisionPointCircleDart = bool Function(rlstructs.Vector2, rlstructs.Vector2, double);
final checkCollisionPointCircle = rlDyLib.lookupFunction<CheckCollisionPointCircleC, CheckCollisionPointCircleDart>('CheckCollisionPointCircle');

typedef CheckCollisionPointTriangleC    = Bool Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2);
typedef CheckCollisionPointTriangleDart = bool Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2);
final checkCollisionPointTriangle = rlDyLib.lookupFunction<CheckCollisionPointTriangleC, CheckCollisionPointTriangleDart>('CheckCollisionPointTriangle');

typedef CheckCollisionPointLineC    = Bool Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Int32);
typedef CheckCollisionPointLineDart = bool Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, int);
final checkCollisionPointLine = rlDyLib.lookupFunction<CheckCollisionPointLineC, CheckCollisionPointLineDart>('CheckCollisionPointLine');

typedef CheckCollisionPointPolyC    = Bool Function(rlstructs.Vector2, Pointer<rlstructs.Vector2>, Int32);
typedef CheckCollisionPointPolyDart = bool Function(rlstructs.Vector2, Pointer<rlstructs.Vector2>, int);
final checkCollisionPointPoly = rlDyLib.lookupFunction<CheckCollisionPointPolyC, CheckCollisionPointPolyDart>('CheckCollisionPointPoly');

typedef CheckCollisionLinesC    = Bool Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Pointer<rlstructs.Vector2>);
typedef CheckCollisionLinesDart = bool Function(rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, rlstructs.Vector2, Pointer<rlstructs.Vector2>);
final checkCollisionLines = rlDyLib.lookupFunction<CheckCollisionLinesC, CheckCollisionLinesDart>('CheckCollisionLines');

typedef GetCollisionRecC    = rlstructs.Rectangle Function(rlstructs.Rectangle, rlstructs.Rectangle);
typedef GetCollisionRecDart = rlstructs.Rectangle Function(rlstructs.Rectangle, rlstructs.Rectangle);
final getCollisionRec = rlDyLib.lookupFunction<GetCollisionRecC, GetCollisionRecDart>('GetCollisionRec');

/// Basic shapes collision detection functions
abstract class Collision {
	/// Check collision between two rectangles
	static bool CheckRecs(rlstructs.Rectangle rec1, rlstructs.Rectangle rec2) => checkCollisionRecs(rec1, rec2);

	/// Check collision between two circles
	static bool CheckCircles(rlstructs.Vector2 center1, double radius1, rlstructs.Vector2 center2, double radius2) => checkCollisionCircles(center1, radius1, center2, radius2);

	/// Check collision between circle and rectangle
	static bool CheckCircleRec(rlstructs.Vector2 center, double radius, rlstructs.Rectangle rec) => checkCollisionCircleRec(center, radius, rec);

	/// Check if circle collides with a line created between two points [p1] and [p2]
	static bool CheckCircleLine(rlstructs.Vector2 center, double radius, rlstructs.Vector2 p1, rlstructs.Vector2 p2) => checkCollisionCircleLine(center, radius, p1, p2);

	/// Check if point is inside rectangle
	static bool CheckPointRec(rlstructs.Vector2 point, rlstructs.Rectangle rec) => checkCollisionPointRec(point, rec);

	/// Check if point is inside circle
	static bool CheckPointCircle(rlstructs.Vector2 point, rlstructs.Vector2 center, double radius) => checkCollisionPointCircle(point, center, radius);

	/// Check if point is inside a triangle
	static bool CheckPointTriangle(rlstructs.Vector2 point, rlstructs.Vector2 p1, rlstructs.Vector2 p2, rlstructs.Vector2 p3) => checkCollisionPointTriangle(point, p1, p2, p3);

	/// Check if point belongs to line created between two points [p1] and [p2] with defined margin in pixels [threshold]
	static bool CheckPointLine(rlstructs.Vector2 point, rlstructs.Vector2 p1, rlstructs.Vector2 p2, int threshold) => checkCollisionPointLine(point, p1, p2, threshold);

	/// Check if point is within a polygon described by array of vertices
	static bool CheckPointPoly(rlstructs.Vector2 point, List<rlstructs.Vector2> points) {
    return using((arena) {
      final pointsPtr = arena.allocate<rlstructs.Vector2>(sizeOf<rlstructs.Vector2>() * points.length);
      for (int x = 0; x < points.length; x++)
        pointsPtr[x] = points[x];

      return checkCollisionPointPoly(point, pointsPtr, points.length);
    });
  }

	/// Check the collision between two lines defined by two points each, returns collision point by reference
	static (bool, rlstructs.Vector2) CheckLines(rlstructs.Vector2 startPos1, rlstructs.Vector2 endPos1, rlstructs.Vector2 startPos2, rlstructs.Vector2 endPos2) {
    return using((arena) {
      final pointPtr = arena.allocate<rlstructs.Vector2>(sizeOf<rlstructs.Vector2>());
      var collisionPoint = rlstructs.Vector2(0.0, 0.0);
      final hit = checkCollisionLines(startPos1, endPos1, startPos2, endPos2, pointPtr);
      collisionPoint = pointPtr.ref;

      return (hit, collisionPoint);
    });
  }

	/// Get collision rectangle for two rectangles collision
	static rlstructs.Rectangle GetRec(rlstructs.Rectangle rec1, rlstructs.Rectangle rec2) => getCollisionRec(rec1, rec2);
}

typedef DrawLine3DC    = Void Function(rlstructs.Vector3, rlstructs.Vector3, rlstructs.Color);
typedef DrawLine3DDart = void Function(rlstructs.Vector3, rlstructs.Vector3, rlstructs.Color);
final drawLine3D = rlDyLib.lookupFunction<DrawLine3DC, DrawLine3DDart>('DrawLine3D');

typedef DrawPoint3DC    = Void Function(rlstructs.Vector3, rlstructs.Color);
typedef DrawPoint3DDart = void Function(rlstructs.Vector3, rlstructs.Color);
final drawPoint3D = rlDyLib.lookupFunction<DrawPoint3DC, DrawPoint3DDart>('DrawPoint3D');

typedef DrawCircle3DC    = Void Function(rlstructs.Vector3, Float, rlstructs.Vector3, Float, rlstructs.Color);
typedef DrawCircle3DDart = void Function(rlstructs.Vector3, double, rlstructs.Vector3, double, rlstructs.Color);
final drawCircle3D = rlDyLib.lookupFunction<DrawCircle3DC, DrawCircle3DDart>('DrawCircle3D');

typedef DrawTriangle3DC    = Void Function(rlstructs.Vector3, rlstructs.Vector3, rlstructs.Vector3, rlstructs.Color);
typedef DrawTriangle3DDart = void Function(rlstructs.Vector3, rlstructs.Vector3, rlstructs.Vector3, rlstructs.Color);
final drawTriangle3D = rlDyLib.lookupFunction<DrawTriangle3DC, DrawTriangle3DDart>('DrawTriangle3D');

typedef DrawTriangleStrip3DC    = Void Function(Pointer<rlstructs.Vector3>, Int32, rlstructs.Color);
typedef DrawTriangleStrip3DDart = void Function(Pointer<rlstructs.Vector3>, int, rlstructs.Color);
final drawTriangleStrip3D = rlDyLib.lookupFunction<DrawTriangleStrip3DC, DrawTriangleStrip3DDart>('DrawTriangleStrip3D');

typedef DrawCubeC    = Void Function(rlstructs.Vector3, Float, Float, Float, rlstructs.Color);
typedef DrawCubeDart = void Function(rlstructs.Vector3, double, double, double, rlstructs.Color);
final drawCube = rlDyLib.lookupFunction<DrawCubeC, DrawCubeDart>('DrawCube');

typedef DrawCubeVC    = Void Function(rlstructs.Vector3, rlstructs.Vector3, rlstructs.Color);
typedef DrawCubeVDart = void Function(rlstructs.Vector3, rlstructs.Vector3, rlstructs.Color);
final drawCubeV = rlDyLib.lookupFunction<DrawCubeVC, DrawCubeVDart>('DrawCubeV');

typedef DrawCubeWiresC    = Void Function(rlstructs.Vector3, Float, Float, Float, rlstructs.Color);
typedef DrawCubeWiresDart = void Function(rlstructs.Vector3, double, double, double, rlstructs.Color);
final drawCubeWires = rlDyLib.lookupFunction<DrawCubeWiresC, DrawCubeWiresDart>('DrawCubeWires');

typedef DrawCubeWiresVC    = Void Function(rlstructs.Vector3, rlstructs.Vector3, rlstructs.Color);
typedef DrawCubeWiresVDart = void Function(rlstructs.Vector3, rlstructs.Vector3, rlstructs.Color);
final drawCubeWiresV = rlDyLib.lookupFunction<DrawCubeWiresVC, DrawCubeWiresVDart>('DrawCubeWiresV');

typedef DrawSphereC    = Void Function(rlstructs.Vector3, Float, rlstructs.Color);
typedef DrawSphereDart = void Function(rlstructs.Vector3, double, rlstructs.Color);
final drawSphere = rlDyLib.lookupFunction<DrawSphereC, DrawSphereDart>('DrawSphere');

typedef DrawSphereExC    = Void Function(rlstructs.Vector3, Float, Int32, Int32, rlstructs.Color);
typedef DrawSphereExDart = void Function(rlstructs.Vector3, double, int, int, rlstructs.Color);
final drawSphereEx = rlDyLib.lookupFunction<DrawSphereExC, DrawSphereExDart>('DrawSphereEx');

typedef DrawSphereWiresC    = Void Function(rlstructs.Vector3, Float, Int32, Int32, rlstructs.Color);
typedef DrawSphereWiresDart = void Function(rlstructs.Vector3, double, int, int, rlstructs.Color);
final drawSphereWires = rlDyLib.lookupFunction<DrawSphereWiresC, DrawSphereWiresDart>('DrawSphereWires');

typedef DrawCylinderC    = Void Function(rlstructs.Vector3, Float, Float, Float, Int32, rlstructs.Color);
typedef DrawCylinderDart = void Function(rlstructs.Vector3, double, double, double, int, rlstructs.Color);
final drawCylinder = rlDyLib.lookupFunction<DrawCylinderC, DrawCylinderDart>('DrawCylinder');

typedef DrawCylinderExC    = Void Function(rlstructs.Vector3, rlstructs.Vector3, Float, Float, Int32, rlstructs.Color);
typedef DrawCylinderExDart = void Function(rlstructs.Vector3, rlstructs.Vector3, double, double, int, rlstructs.Color);
final drawCylinderEx = rlDyLib.lookupFunction<DrawCylinderExC, DrawCylinderExDart>('DrawCylinderEx');

typedef DrawCylinderWiresC    = Void Function(rlstructs.Vector3, Float, Float, Float, Int32, rlstructs.Color);
typedef DrawCylinderWiresDart = void Function(rlstructs.Vector3, double, double, double, int, rlstructs.Color);
final drawCylinderWires = rlDyLib.lookupFunction<DrawCylinderWiresC, DrawCylinderWiresDart>('DrawCylinderWires');

typedef DrawCylinderWiresExC    = Void Function(rlstructs.Vector3, rlstructs.Vector3, Float, Float, Int32, rlstructs.Color);
typedef DrawCylinderWiresExDart = void Function(rlstructs.Vector3, rlstructs.Vector3, double, double, int, rlstructs.Color);
final drawCylinderWiresEx = rlDyLib.lookupFunction<DrawCylinderWiresExC, DrawCylinderWiresExDart>('DrawCylinderWiresEx');

typedef DrawCapsuleC    = Void Function(rlstructs.Vector3, rlstructs.Vector3, Float, Int32, Int32, rlstructs.Color);
typedef DrawCapsuleDart = void Function(rlstructs.Vector3, rlstructs.Vector3, double, int, int, rlstructs.Color);
final drawCapsule = rlDyLib.lookupFunction<DrawCapsuleC, DrawCapsuleDart>('DrawCapsule');

typedef DrawCapsuleWiresC    = Void Function(rlstructs.Vector3, rlstructs.Vector3, Float, Int32, Int32, rlstructs.Color);
typedef DrawCapsuleWiresDart = void Function(rlstructs.Vector3, rlstructs.Vector3, double, int, int, rlstructs.Color);
final drawCapsuleWires = rlDyLib.lookupFunction<DrawCapsuleWiresC, DrawCapsuleWiresDart>('DrawCapsuleWires');

typedef DrawPlaneC    = Void Function(rlstructs.Vector3, rlstructs.Vector2, rlstructs.Color);
typedef DrawPlaneDart = void Function(rlstructs.Vector3, rlstructs.Vector2, rlstructs.Color);
final drawPlane = rlDyLib.lookupFunction<DrawPlaneC, DrawPlaneDart>('DrawPlane');

typedef DrawRayC    = Void Function(rlstructs.Ray, rlstructs.Color);
typedef DrawRayDart = void Function(rlstructs.Ray, rlstructs.Color);
final drawRay = rlDyLib.lookupFunction<DrawRayC, DrawRayDart>('DrawRay');

typedef DrawGridC    = Void Function(Int32, Float);
typedef DrawGridDart = void Function(int, double);
final drawGrid = rlDyLib.lookupFunction<DrawGridC, DrawGridDart>('DrawGrid');

abstract class Shapes3D {
	/// Draw a line in 3D world space
	static void DrawLine3D(rlstructs.Vector3 startPos, rlstructs.Vector3 endPos, [rlstructs.Color? color]) => drawLine3D(startPos, endPos, color ?? rlstructs.Color.WHITE());

	/// Draw a point in 3D space, actually a small line
	static void DrawPoint3D(rlstructs.Vector3 position, [rlstructs.Color? color]) => drawPoint3D(position, color ?? rlstructs.Color.WHITE());

	/// Draw a circle in 3D world space
	static void DrawCircle3D(rlstructs.Vector3 center, double radius, rlstructs.Vector3 rotationAxis, double rotationAngle, [rlstructs.Color? color]) => drawCircle3D(center, radius, rotationAxis, rotationAngle, color ?? rlstructs.Color.WHITE());

	/// Draw a color-filled triangle, counter-clockwise vertex order
	static void DrawTriangle3D(rlstructs.Vector3 v1, rlstructs.Vector3 v2, rlstructs.Vector3 v3, [rlstructs.Color? color]) => drawTriangle3D(v1, v2, v3, color ?? rlstructs.Color.WHITE());

	/// Draw a triangle strip defined by points
	static void DrawTriangleStrip3D(Pointer<rlstructs.Vector3> points, int pointCount, [rlstructs.Color? color]) => drawTriangleStrip3D(points, pointCount, color ?? rlstructs.Color.WHITE());

	/// Draw cube
	static void DrawCube(rlstructs.Vector3 position, double width, double height, double length, [rlstructs.Color? color]) => drawCube(position, width, height, length, color ?? rlstructs.Color.WHITE());

	/// Draw cube (Vector version)
	static void DrawCubeV(rlstructs.Vector3 position, rlstructs.Vector3 size, [rlstructs.Color? color]) => drawCubeV(position, size, color ?? rlstructs.Color.WHITE());

	/// Draw cube wires
	static void DrawCubeWires(rlstructs.Vector3 position, double width, double height, double length, [rlstructs.Color? color]) => drawCubeWires(position, width, height, length, color ?? rlstructs.Color.WHITE());

	/// Draw cube wires (Vector version)
	static void DrawCubeWiresV(rlstructs.Vector3 position, rlstructs.Vector3 size, [rlstructs.Color? color]) => drawCubeWiresV(position, size, color ?? rlstructs.Color.WHITE());

	/// Draw sphere
	static void DrawSphere(rlstructs.Vector3 centerPos, double radius, [rlstructs.Color? color]) => drawSphere(centerPos, radius, color ?? rlstructs.Color.WHITE());

	/// Draw sphere with defined rings and slices
	static void DrawSphereEx(rlstructs.Vector3 centerPos, double radius, int rings, int slices, [rlstructs.Color? color]) => drawSphereEx(centerPos, radius, rings, slices, color ?? rlstructs.Color.WHITE());

	/// Draw sphere wires
	static void DrawSphereWires(rlstructs.Vector3 centerPos, double radius, int rings, int slices, [rlstructs.Color? color]) => drawSphereWires(centerPos, radius, rings, slices, color ?? rlstructs.Color.WHITE());

	/// Draw a cylinder/cone
	static void DrawCylinder(rlstructs.Vector3 position, double radiusTop, double radiusBottom, double height, int sides, [rlstructs.Color? color]) => drawCylinder(position, radiusTop, radiusBottom, height, sides, color ?? rlstructs.Color.WHITE());

	/// Draw a cylinder with base at startPos and top at endPos
	static void DrawCylinderEx(rlstructs.Vector3 startPos, rlstructs.Vector3 endPos, double startRadius, double endRadius, int sides, [rlstructs.Color? color]) => drawCylinderEx(startPos, endPos, startRadius, endRadius, sides, color ?? rlstructs.Color.WHITE());

	/// Draw a cylinder/cone wires
	static void DrawCylinderWires(rlstructs.Vector3 position, double radiusTop, double radiusBottom, double height, int sides, [rlstructs.Color? color]) => drawCylinderWires(position, radiusTop, radiusBottom, height, sides, color ?? rlstructs.Color.WHITE());

	/// Draw a cylinder wires with base at startPos and top at endPos
	static void DrawCylinderWiresEx(rlstructs.Vector3 startPos, rlstructs.Vector3 endPos, double startRadius, double endRadius, int sides, [rlstructs.Color? color]) => drawCylinderWiresEx(startPos, endPos, startRadius, endRadius, sides, color ?? rlstructs.Color.WHITE());

	/// Draw a capsule with the center of its sphere caps at startPos and endPos
	static void DrawCapsule(rlstructs.Vector3 startPos, rlstructs.Vector3 endPos, double radius, int rings, int slices, [rlstructs.Color? color]) => drawCapsule(startPos, endPos, radius, rings, slices, color ?? rlstructs.Color.WHITE());

	/// Draw capsule wireframe with the center of its sphere caps at startPos and endPos
	static void DrawCapsuleWires(rlstructs.Vector3 startPos, rlstructs.Vector3 endPos, double radius, int rings, int slices, [rlstructs.Color? color]) => drawCapsuleWires(startPos, endPos, radius, rings, slices, color ?? rlstructs.Color.WHITE());

	/// Draw a plane XZ
	static void DrawPlane(rlstructs.Vector3 centerPos, rlstructs.Vector2 size, [rlstructs.Color? color]) => drawPlane(centerPos, size, color ?? rlstructs.Color.WHITE());

	/// Draw a ray line
	static void DrawRay(rlstructs.Ray ray, [rlstructs.Color? color]) => drawRay(ray, color ?? rlstructs.Color.WHITE());

	/// Draw a grid (centered at (0, 0, 0))
	static void DrawGrid(int slices, double spacing) => drawGrid(slices, spacing);
}


typedef CheckCollisionSpheresC    = Bool Function(rlstructs.Vector3, Float, rlstructs.Vector3, Float);
typedef CheckCollisionSpheresDart = bool Function(rlstructs.Vector3, double, rlstructs.Vector3, double);
final checkCollisionSpheres = rlDyLib.lookupFunction<CheckCollisionSpheresC, CheckCollisionSpheresDart>('CheckCollisionSpheres');

typedef CheckCollisionBoxesC    = Bool Function(rlstructs.BoundingBox, rlstructs.BoundingBox);
typedef CheckCollisionBoxesDart = bool Function(rlstructs.BoundingBox, rlstructs.BoundingBox);
final checkCollisionBoxes = rlDyLib.lookupFunction<CheckCollisionBoxesC, CheckCollisionBoxesDart>('CheckCollisionBoxes');

typedef CheckCollisionBoxSphereC    = Bool Function(rlstructs.BoundingBox, rlstructs.Vector3, Float);
typedef CheckCollisionBoxSphereDart = bool Function(rlstructs.BoundingBox, rlstructs.Vector3, double);
final checkCollisionBoxSphere = rlDyLib.lookupFunction<CheckCollisionBoxSphereC, CheckCollisionBoxSphereDart>('CheckCollisionBoxSphere');

typedef GetRayCollisionSphereC    = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.Vector3, Float);
typedef GetRayCollisionSphereDart = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.Vector3, double);
final getRayCollisionSphere = rlDyLib.lookupFunction<GetRayCollisionSphereC, GetRayCollisionSphereDart>('GetRayCollisionSphere');

typedef GetRayCollisionBoxC    = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.BoundingBox);
typedef GetRayCollisionBoxDart = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.BoundingBox);
final getRayCollisionBox = rlDyLib.lookupFunction<GetRayCollisionBoxC, GetRayCollisionBoxDart>('GetRayCollisionBox');

typedef GetRayCollisionMeshC    = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.Mesh, rlstructs.Matrix);
typedef GetRayCollisionMeshDart = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.Mesh, rlstructs.Matrix);
final getRayCollisionMesh = rlDyLib.lookupFunction<GetRayCollisionMeshC, GetRayCollisionMeshDart>('GetRayCollisionMesh');

typedef GetRayCollisionTriangleC    = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.Vector3, rlstructs.Vector3, rlstructs.Vector3);
typedef GetRayCollisionTriangleDart = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.Vector3, rlstructs.Vector3, rlstructs.Vector3);
final getRayCollisionTriangle = rlDyLib.lookupFunction<GetRayCollisionTriangleC, GetRayCollisionTriangleDart>('GetRayCollisionTriangle');

typedef GetRayCollisionQuadC    = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.Vector3, rlstructs.Vector3, rlstructs.Vector3, rlstructs.Vector3);
typedef GetRayCollisionQuadDart = rlstructs.RayCollision Function(rlstructs.Ray, rlstructs.Vector3, rlstructs.Vector3, rlstructs.Vector3, rlstructs.Vector3);
final getRayCollisionQuad = rlDyLib.lookupFunction<GetRayCollisionQuadC, GetRayCollisionQuadDart>('GetRayCollisionQuad');

/// Collision detection functions
abstract class Collision3D {
  /// Check collision between two spheres
	static bool CheckSpheres(rlstructs.Vector3 center1, num radius1, rlstructs.Vector3 center2, num radius2) => checkCollisionSpheres(center1, radius1.toDouble(), center2, radius2.toDouble());

	/// Check collision between two bounding boxes
	static bool CheckBoxes(rlstructs.BoundingBox box1, rlstructs.BoundingBox box2) => checkCollisionBoxes(box1, box2);

	/// Check collision between box and sphere
	static bool CheckBoxSphere(rlstructs.BoundingBox box, rlstructs.Vector3 center, num radius) => checkCollisionBoxSphere(box, center, radius.toDouble());

	/// Get collision info between ray and sphere
	static rlstructs.RayCollision GetRaySphere(rlstructs.Ray ray, rlstructs.Vector3 center, num radius) => getRayCollisionSphere(ray, center, radius.toDouble());

	/// Get collision info between ray and box
	static rlstructs.RayCollision GetRayBox(rlstructs.Ray ray, rlstructs.BoundingBox box) => getRayCollisionBox(ray, box);

	/// Get collision info between ray and mesh
	static rlstructs.RayCollision GetRayMesh(rlstructs.Ray ray, rlstructs.Mesh mesh, rlstructs.Matrix transform) => getRayCollisionMesh(ray, mesh, transform);

	/// Get collision info between ray and triangle
	static rlstructs.RayCollision GetRayTriangle(rlstructs.Ray ray, rlstructs.Vector3 p1, rlstructs.Vector3 p2, rlstructs.Vector3 p3) => getRayCollisionTriangle(ray, p1, p2, p3);

	/// Get collision info between ray and quad
	static rlstructs.RayCollision GetRayQuad(rlstructs.Ray ray, rlstructs.Vector3 p1, rlstructs.Vector3 p2, rlstructs.Vector3 p3, rlstructs.Vector3 p4) => getRayCollisionQuad(ray, p1, p2, p3, p4);
}

typedef InitAudioDeviceC    = Void Function();
typedef InitAudioDeviceDart = void Function();
final initAudioDevice = rlDyLib.lookupFunction<InitAudioDeviceC, InitAudioDeviceDart>('InitAudioDevice');

typedef CloseAudioDeviceC    = Void Function();
typedef CloseAudioDeviceDart = void Function();
final closeAudioDevice = rlDyLib.lookupFunction<CloseAudioDeviceC, CloseAudioDeviceDart>('CloseAudioDevice');

typedef IsAudioDeviceReadyC    = Bool Function();
typedef IsAudioDeviceReadyDart = bool Function();
final isAudioDeviceReady = rlDyLib.lookupFunction<IsAudioDeviceReadyC, IsAudioDeviceReadyDart>('IsAudioDeviceReady');

typedef SetMasterVolumeC    = Void Function(Float);
typedef SetMasterVolumeDart = void Function(double);
final setMasterVolume = rlDyLib.lookupFunction<SetMasterVolumeC, SetMasterVolumeDart>('SetMasterVolume');

typedef GetMasterVolumeC    = Float Function();
typedef GetMasterVolumeDart = double Function();
final getMasterVolume = rlDyLib.lookupFunction<GetMasterVolumeC, GetMasterVolumeDart>('GetMasterVolume');

/// Audio device management functions
abstract class Audio {
  /// Initialize audio device and context
	static void InitDevice() => initAudioDevice();

	/// Close the audio device and context
	static void CloseDevice() => closeAudioDevice();

	/// Check if audio device has been initialized successfully
	static bool IsDeviceReady() => isAudioDeviceReady();

	/// Set master volume (listener)
	static void SetMasterVolume(double volume) => setMasterVolume(volume);

	/// Get master volume (listener)
	static num GetMasterVolume() => getMasterVolume();
}