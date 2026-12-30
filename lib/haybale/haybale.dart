import '../raylib/raylib.dart';
import '../native_wrapper/native_wrapper.dart';
// ignore: unused_import
import 'package:meta/meta.dart';
import 'dart:math' as math;

import '../raylib/rlstructs.dart' show EPSILON;

export '../raylib/raylib.dart';
export 'package:meta/meta.dart';

enum HayXAxisAlign { LEFT, RIGHT, CENTER }

enum HayYAxisAlign { TOP, CENTER, BOTTOM }

class HaySize {
  final double width, height;

  static const double ExpandWidth = -1;
  static const double ExpandHeight = -1;

  const HaySize({required this.width, required this.height});
  const HaySize.Expand() : width = ExpandWidth, height = ExpandHeight;
  const HaySize.FullWidth({required this.height}) : width = ExpandWidth;
  const HaySize.FullHeight({required this.width}) : height = ExpandHeight;
}

class HayPadding {
  double bottom, top, left, right;

  HayPadding.All([double value = 0])
    : bottom = value,
      top = value,
      left = value,
      right = value;

  HayPadding.BTLR([
    this.bottom = 0,
    this.top = 0,
    this.left = 0,
    this.right = 0,
  ]);

  HayPadding.Symetric([double vertical = 0, double horizontal = 0])
    : bottom = vertical,
      top = vertical,
      left = horizontal,
      right = horizontal;
}

/// Defines the border sizes used by a nine-patch button texture.
extension type const NPatchConfig._(
  ({int top, int left, int right, int bottom}) _value
) {
  const NPatchConfig({
    required int top,
    required int left,
    required int right,
    required int bottom,
  }) : this._((top: top, left: left, right: right, bottom: bottom));

  const NPatchConfig.symmetric({required int horizontal, required int vertical})
    : this._((
        top: vertical,
        left: horizontal,
        right: horizontal,
        bottom: vertical,
      ));

  const NPatchConfig.none() : this._((top: 0, left: 0, right: 0, bottom: 0));

  const NPatchConfig.all(int value)
    : this._((top: value, left: value, right: value, bottom: value));

  bool NoNPatch() =>
      _value.left == 0 &&
      _value.top == 0 &&
      _value.right == 0 &&
      _value.bottom == 0;

  int get top => _value.top;
  int get left => _value.left;
  int get right => _value.right;
  int get bottom => _value.bottom;
}

class Widget {
  final HaySize sizing;
  final Rectangle rect;

  double get x => rect.x;
  double get y => rect.y;
  double get width => rect.width;
  double get height => rect.height;

  set x(num value) => this.x = value;
  set y(num value) => this.y = value;
  set width(num value) => this.width = value;
  set height(num value) => this.height = value;

  Iterable<Widget> get children => const [];

  Widget({required this.sizing, Rectangle? rect})
    : rect = rect ?? Rectangle(0.0, 0.0, 0.0, 0.0);

  void Mount() {}
  void Draw() {}
  void Free() {}

  void Set({
    num? x,
    num? y,
    num? width,
    num? height
  }) => rect.Set(x: x, y: y, width: width, height: height);

  void SetSizing([double width = 0.0, double height = 0.0]) {
    if (sizing.width == -1)
      width = width;
    else
      width = sizing.width;

    if (sizing.height == -1)
      height = height;
    else
      height = sizing.height;
  }
}

class Center extends Widget {
  Widget widget;

  Center({super.sizing = const .Expand(), required this.widget});

  @override
  Iterable<Widget> get children => [widget];

  @override
  void Mount() {
    widget.SetSizing(width, height);
    widget.Set(
      x: (width - widget.width) / 2 + x,
      y: (height - widget.height) / 2 + y,
    );

    widget.Mount();
  }

  @override
  void Draw() {
    widget.Draw();
  }

  @override
  void Free() {
    widget.Free();
  }
}

class Padding extends Widget {
  HayPadding padding;
  Widget widget;
  Padding({
    super.sizing = const .Expand(),
    required this.padding,
    required Widget child,
  }) : widget = child;

  @override
  Iterable<Widget> get children => [widget];

  @override
  void Mount() {
    widget.SetSizing(
      width - (padding.left + padding.right),
      height - (padding.top + padding.bottom),
    );
    widget.Set(x: (x + padding.left).round(), y: (y + padding.top).round());

    widget.Mount();
  }

  @override
  void Draw() {
    widget.Draw();
  }

  @override
  void Free() {
    widget.Free();
  }
}

class Column extends Widget {
  final HayYAxisAlign MainAxis;
  final HayXAxisAlign CrossAxis;
  final List<Widget> widgets;
  final double spacing;
  final double borderRadius;
  final Color? backgroundColor;

  Column({
    super.sizing = const .Expand(),
    List<Widget>? children,
    this.spacing = 0.0,
    this.borderRadius = 0.0,
    HayYAxisAlign? mainAxis,
    HayXAxisAlign? crossAxis,
    this.backgroundColor,
  }) : widgets = children ?? const [],
       MainAxis = mainAxis ?? HayYAxisAlign.TOP,
       CrossAxis = crossAxis ?? HayXAxisAlign.LEFT;

  @override
  Iterable<Widget> get children => widgets;

  @override
  void Draw() {
    if (backgroundColor != null)
      Shapes.DrawRectangleRounded(
        rect,
        borderRadius,
        4,
        backgroundColor,
      );
    for (Widget widget in widgets) widget.Draw();
  }

  @override
  void Mount() {
    double startY = super.y;
    double widHeight =
        (widgets.fold(0.0, (x, y) => x + y.height.clamp(0.0, double.infinity)) +
                (widgets.length - 1) * spacing)
            .clamp(0.0, height);

    switch (MainAxis) {
      case HayYAxisAlign.CENTER:
        startY = (height - widHeight) / 2;
        break;
      case HayYAxisAlign.BOTTOM:
        startY = height - widHeight;
        break;
      default:
        break;
    }

    double totalHeight = 0.0;

    for (int index = 0; index < widgets.length; index++) {
      widgets[index].SetSizing(width, height - totalHeight);

      switch (CrossAxis) {
        case HayXAxisAlign.CENTER:
          widgets[index].x = (width - widgets[index].width) / 2;
          widgets[index].x += x;
          break;
        case HayXAxisAlign.RIGHT:
          widgets[index].x = width - widgets[index].width;
          widgets[index].x += x;
          break;
        default:
          widgets[index].x = x;
          break;
      }

      widgets[index].y = startY + totalHeight;

      widgets[index].y = widgets[index].y.round();
      widgets[index].x = widgets[index].x.round();
      widgets[index].Mount();

      totalHeight += widgets[index].height + spacing;
    }
  }

  @override
  void Free() {
    for (Widget widget in widgets) widget.Free();
  }
}

class Row extends Widget {
  HayYAxisAlign MainAxis = HayYAxisAlign.TOP;
  HayXAxisAlign CrossAxis = HayXAxisAlign.LEFT;

  final List<Widget> widgets;
  final double spacing;
  final double borderRadius;
  final Color? backgroundColor;

  Row({
    super.sizing = const .Expand(),
    List<Widget>? children,
    this.spacing = 0.0,
    this.borderRadius = 0.0,
    HayYAxisAlign? mainAxis,
    HayXAxisAlign? crossAxis,
    this.backgroundColor,
  }) : widgets = children ?? [],
       MainAxis = mainAxis ?? HayYAxisAlign.TOP,
       CrossAxis = crossAxis ?? HayXAxisAlign.LEFT;

  @override
  Iterable<Widget> get children => widgets;

  @override
  void Mount() {
    double widWidth =
        (widgets.fold(0.0, (x, y) => x + y.width.clamp(0.0, double.infinity)) +
                (widgets.length - 1) * spacing)
            .clamp(0.0, width);

    double startX = x;

    switch (CrossAxis) {
      case HayXAxisAlign.CENTER:
        startX = (width - widWidth) / 2;
        startX += x;
        break;
      case HayXAxisAlign.RIGHT:
        startX = width - widWidth;
        startX += x;
        break;
      default:
        break;
    }

    double totalWidth = 0.0;

    for (int index = 0; index < widgets.length; index++) {
      widgets[index].SetSizing(width - totalWidth, height);

      switch (MainAxis) {
        case HayYAxisAlign.BOTTOM:
          widgets[index].y = height - widgets[index].height;
          widgets[index].y += y;
          break;
        case HayYAxisAlign.CENTER:
          widgets[index].y = (height - widgets[index].height) / 2;
          widgets[index].y += y;
          break;
        default:
          widgets[index].y = y;
          break;
      }

      widgets[index].x = startX + totalWidth;

      widgets[index].y = widgets[index].y.round();
      widgets[index].x = widgets[index].x.round();
      widgets[index].Mount();

      totalWidth += widgets[index].width + spacing;
    }
  }

  @override
  void Draw() {
    if (backgroundColor != null)
      Shapes.DrawRectangleRounded(
        rect,
        borderRadius,
        4,
        backgroundColor,
      );
    for (Widget widget in widgets) widget.Draw();
  }

  @override
  void Free() {
    for (Widget widget in widgets) widget.Free();
  }
}

class TextBox extends Widget {
  final TextCodepoint _text;
  final Font font;
  late final double fontSize;
  final double lineSpacing;
  final HayXAxisAlign mainAxisAlign;
  final HayYAxisAlign crossAxisAlign;
  final Color color;

  TextCodepoint get text => _text;
  set text(String value) {
    _text.text = value;
    Mount();
  }

  final List<({int cutIndex, double lineWidth})> _lineInfo = [];

  TextBox(
    String text, {
    Font? font,
    double? fontSize,
    this.lineSpacing = 2.0,
    this.mainAxisAlign = HayXAxisAlign.LEFT,
    this.crossAxisAlign = HayYAxisAlign.TOP,
    Color? color,
  }) : _text = TextCodepoint.fromString(text),
       font = font ?? Font.Default(),
       color = color ?? Color.WHITE(),
       super(sizing: HaySize.Expand()) {
    this.fontSize = fontSize ?? this.font.baseSize.toDouble();
  }

  @override
  void Mount() {
    if (text.isEmpty) return;

    _lineInfo.clear();
    Vector2 textSize = font.MeasureTextCodepoints(
      text.typedList,
      fontSize,
      lineSpacing,
    );

    double textWidth = textSize.x;
    double textHeight = 0.0;
    double scale = fontSize / font.baseSize;
    double widthAtLastSpace = 0.0;
    int pin = 0;
    int lineBreakPin = 0;
    bool lineIsNotEmpty = false;
    bool hasLineBreak = text.typedList.any(
      (test) => test == '\n'.codeUnitAt(0) || test == '\r'.codeUnitAt(0),
    );

    if (!hasLineBreak && textWidth <= width) {
      _lineInfo.add((cutIndex: text.length, lineWidth: textWidth));
      return;
    }

    textWidth = 0.0;

    for (int index = 0; index <= text.length; index++) {
      if (index == text.length) {
        _lineInfo.add((cutIndex: index, lineWidth: textWidth));
        break;
      } else if (textHeight > height) {
        break;
      }

      // Get codepoint in [index] position
      int codepoint = text.pointer[index];
      // Get glyph index of codepoint
      int glyphIndex = font.GetGlyphIndex(codepoint);
      // Get glyph info of codepoints
      var glyph = font.GetGlyphInfo(glyphIndex);
      // Calculate advance with given fontSize
      double glyphWidth =
          (glyph.advanceX == 0
              ? font.GetGlyphAtlasRec(codepoint).width
              : glyph.advanceX.toDouble()) *
          scale;
      double nextLineWidth =
          textWidth +
          (lineIsNotEmpty ? lineSpacing : 0.0) +
          glyphWidth; // Skip spacing calculations at the begginning of the line

      // If hit a line break, set the line index
      if (codepoint == '\n'.codeUnitAt(0) || codepoint == '\r'.codeUnitAt(0)) {
        _lineInfo.add((cutIndex: index, lineWidth: textWidth));
        lineBreakPin = index;
        textWidth = 0.0;
        lineIsNotEmpty = false;
        textHeight += fontSize;
        continue;
        // If line passes the TextBox area
      } else if (nextLineWidth > width) {
        int cutIndex;
        if (pin > lineBreakPin) {
          textWidth = widthAtLastSpace;
          cutIndex = pin;
          index = pin - 1;
        } else {
          cutIndex = index;
          index--;
        }

        _lineInfo.add((cutIndex: cutIndex, lineWidth: textWidth));
        lineBreakPin = cutIndex;
        textWidth = 0.0;
        lineIsNotEmpty = false;
        textHeight += fontSize;
        // Calculate the textWidth
      } else {
        textWidth = nextLineWidth;
        lineIsNotEmpty = true;
      }

      // Track the width at the last space
      if (codepoint == ' '.codeUnitAt(0)) {
        pin = index + 1;
        widthAtLastSpace = textWidth;
      }
    }
  }

  @override
  void Draw() {
    if (_lineInfo.isEmpty) return;
    Drawing.WithScissorMode(
      rect: rect,
      renderLogic: () {
        var textPos = Vector2();
        final textHeight =
            (fontSize * _lineInfo.length) +
            (lineSpacing * (_lineInfo.length - 1));
        var textStartY = 0.0;

        switch (crossAxisAlign) {
          case HayYAxisAlign.BOTTOM:
            textStartY = height - textHeight;
            textStartY += y;
            break;
          case HayYAxisAlign.CENTER:
            textStartY = (height - textHeight) / 2;
            textStartY += y;
            break;
          case HayYAxisAlign.TOP:
            textStartY = y;
            break;
        }

        for (int index = 0; index < _lineInfo.length; index++) {
          double posX = 0.0;
          switch (mainAxisAlign) {
            case HayXAxisAlign.RIGHT:
              posX = width - _lineInfo[index].lineWidth;
              break;
            case HayXAxisAlign.CENTER:
              posX = (width - _lineInfo[index].lineWidth) / 2;
              break;
            case HayXAxisAlign.LEFT:
              break;
          }
          textPos.x = posX + x;
          textPos.y = textStartY + index * (fontSize + lineSpacing);

          int start = 0;
          if (index > 0) {
            start = _lineInfo[index - 1].cutIndex;

            if (start < text.length &&
                (text.pointer[start] == '\n'.codeUnitAt(0) ||
                    text.pointer[start] == '\r'.codeUnitAt(0)))
              start++;
          }

          int length = _lineInfo[index].cutIndex - start;

          Text.DrawTextCodepoints(font, text.pointer, length, textPos, fontSize, lineSpacing);
        }
      },
    );
  }

  @override
  void Free() {
    text.Free();
    font.Free();
    super.Free();
  }
}

enum InteractState { Idle, Selected, Pressed }

abstract class IInteractible extends Widget {
  /// Inner member which computer the interaction state of the active widget.
  InteractState state;
  double? clickTime;
  final MouseCursor cursor;

  /// Static member used to lock onto a single widget on interaction and prevent conflicts;
  static IInteractible? PinnedWidget;
  static double doubleClickTimer = 0.5;

  /// Conveniency member used to compute mouse position in collision checks.
  ///
  /// This member is automatically updated on [Canvas] widgets to correctly determine the
  /// mouse position, independent of the canvas scale itself
  static Vector2 MousePosition = Vector2.Zero();

  /// Logic to compute an interaction, eg if the user clicks on it.
  ///
  /// Override this function to set a custom interact behavior
  bool OnFocus() => _OnFocus.call();

  final bool Function() _OnUnfocus;

  /// Logic to compute an interaction stop, eg the user released the click
  ///
  /// Override this function to set a custom stop interact behavior
  bool OnUnfocus() => _OnUnfocus.call();

  late final bool Function() _OnSelect;

  /// Logic to compute a selection, eg the user hovers the mouse
  ///
  /// Override this function to set a custom interaction behavior
  bool OnSelect() => _OnSelect.call();

  final void Function()? _OnPress;
  final void Function()? _OnDoublePress;

  /// Function call when the widget computes [OnUnfocus]
  ///
  /// [OnPress] precedes [OnDoublePress]
  void OnPress() {
    if (_OnPress != null) {
      _OnPress.call();
      return;
    }
    if (_OnDoublePress != null && clickTime != null) {
      final time = Window.GetTime();

      if (time - clickTime! < doubleClickTimer) _OnDoublePress.call();

      clickTime = time;
      return;
    } else {
      clickTime = Window.GetTime();
    }
  }

  final bool Function() _OnFocus;

  /// Used in UpdateState to run the interaction area check.
  ///
  /// Override this parameter to define a custom interaction area.
  Rectangle get interactArea => rect;

  bool get isIdle => state == .Idle;
  bool get isSelected => state == .Selected;
  bool get isPressed => state == .Pressed;

  IInteractible({
    required super.sizing,
    void Function()? OnPress,
    void Function()? OnDoublePress,
    bool Function()? OnSelect,
    bool Function()? OnFocus,
    bool Function()? OnUnfocus,
    this.cursor = .POINTING_HAND,
  }) : _OnPress = OnPress,
       _OnDoublePress = OnDoublePress,
       _OnFocus =
           OnFocus ?? (() => Mouse.IsPressed(.LEFT) || Mouse.IsPressed(.RIGHT)),
       _OnUnfocus =
           OnUnfocus ??
           (() => Mouse.IsReleased(.LEFT) || Mouse.IsReleased(.RIGHT)),
       state = .Idle {
    _OnSelect =
        OnSelect ??
        (() => Collision.CheckPointRec(MousePosition, interactArea));
  }

  /// ## Processes interaction status.
  ///
  /// ### Logic Flow:
  /// 1. **Pinned Priority**: If this is the [PinnedWidget], it handles [_OnUnfocus]
  ///    logic and returns `true` to maintain exclusive focus.
  /// 2. **Interaction Test**: Checks if [this] OnSelect() computes false, allowing other widgets to be checked.
  ///
  /// 3. **Capture**: If an interaction occurs, it updates [state], sets the [cursor],
  ///    and checks [_OnFocus] to capture the [PinnedWidget].
  ///
  /// Returns true when an interaction occurs. Useful for breaking an update loop.
  bool UpdateState() {
    if (this == PinnedWidget) {
      if (OnUnfocus()) {
        PinnedWidget = null;
        state = .Selected;

        OnPress();
      }

      return true;
    }

    if (!OnSelect()) {
      if (state == .Selected) {
        Cursor.Set(.DEFAULT);
        state = .Idle;
      }

      return false;
    }

    if (state == .Idle) {
      state = .Selected;
      Cursor.Set(cursor);
    }

    // Compute iteraction
    if (OnFocus()) {
      PinnedWidget = this;
      state = .Pressed;
    }

    // When interacted, skip all the remaining Interactible Widgets Updates
    return true;
  }

  /// Recursively updates the interaction state for a widget subtree.
  ///
  /// Traverses children from the top-most rendered layer downward and returns
  /// `true` when an [IInteractible] widget handles the current interaction state.
  /// This is useful for hover and click resolution across nested widget trees.
  static bool UpdateWidgetTree(Widget node) {
    // Recursive call
    if (node.children.isNotEmpty)
      for (var node in node.children.toList().reversed) UpdateWidgetTree(node);

    // If a widget is on focus, enable skip gate
    bool skip = false;
    if (PinnedWidget != null) {
      PinnedWidget!.UpdateState();
      skip = true;
    }

    // Update node state
    if (node case IInteractible iInteractible) {
      if (skip && node != PinnedWidget)
        iInteractible.state = .Idle;
      else
        return iInteractible.UpdateState();
    }

    return false;
  }
}

class Canvas extends Widget {
  Widget widget;
  final double scale;
  RenderTexture2D _renderTexture;
  final Rectangle _dest = Rectangle();

  /// When drawing and updating [IInteractible.MousePosition] for Interactible widgets,
  /// this boolean blocks this update to cases where the Canvas its not alone (eg. Stacked)
  bool blockInteraction = false;

  Canvas({
    super.sizing = const .Expand(),
    required Widget child,
    this.scale = 1.0,
  }) : widget = child,
       _renderTexture = RenderTexture(10, 10);

  @override
  Iterable<Widget> get children => [widget];

  @override
  void Mount() {
    SetSizing(Window.Width().toDouble(), Window.Height().toDouble());
    widget.SetSizing(width * scale, height * scale);
    widget.Mount();

    if ((_renderTexture.width - width).abs() > EPSILON ||
        (_renderTexture.height - height).abs() > EPSILON) {
      _renderTexture.Free();
      _renderTexture = RenderTexture(
        (width * scale).round(),
        (height * scale).round(),
      );
    }
  }

  @override
  void Draw() {
    if (!blockInteraction)
      IInteractible.MousePosition
        ..x = Mouse.GetX() * scale
        ..y = Mouse.GetY() * scale;

    Drawing.WithTextureMode(
      renderLogic: () {
        Drawing.ClearBackground(.BLANK());
        widget.Draw();
      },
      render: _renderTexture,
    );

    _dest
      ..x = x
      ..y = y
      ..width = _renderTexture.width.toDouble()
      ..height = -_renderTexture.height.toDouble();

    Texture2D.DrawPro(_renderTexture.texture, _dest, rect);
  }

  @override
  void Free() {
    widget.Free();
    _renderTexture.Free();
    super.Free();
  }
}

class Grid extends Widget {
  late int _rows, _cols;
  int get columns => _cols;
  int get rows => _rows;

  Vector2 cellSize;
  double spacing;
  double _scroll = 0.0;
  double _sensitivity = 1.0;
  double _totalHeight = 0.0;
  double _rowStride = 0.0;
  double _colStride = 0.0;

  double get sensitivity => _sensitivity;
  set sensitivity(double value) {
    if (value <= 0.0) value = 0.0;
    _sensitivity = value;
  }

  List<Widget> widgets;
  HayPadding padding;

  @override
  double get x => super.x + padding.left;
  @override
  double get y => super.y + padding.top;
  @override
  double get width => super.width - padding.left - padding.right;
  @override
  double get height => super.height - padding.bottom - padding.top;

  Grid({
    super.sizing = const .Expand(),
    required this.cellSize,
    this.spacing = 0.0,
    HayPadding? padding,
    double sensitivity = 0.0,
    List<Widget>? children,
  }) : widgets = children ?? [],
       padding = padding ?? .All(0.0) {
    this.sensitivity = sensitivity;
  }

  @override
  Iterable<Widget> get children => widgets;

  @override
  void Mount() {
    // Clamp cellSize to grid width
    if (cellSize.x > width) cellSize.x = width;

    _cols = (width / cellSize.x).floor();
    _rows = (widgets.length / _cols).ceil();

    if (_cols == 1) return;
    double widWidth = cellSize.x * _cols;
    spacing = (width - widWidth) / (_cols - 1);

    _totalHeight = (cellSize.y * _rows) + (spacing * (_rows - 1));
    _rowStride = (cellSize.y + spacing);
    _colStride = (cellSize.x + spacing);

    for (Widget widget in widgets)
      widget.Set(width: cellSize.x, height: cellSize.y);

    for (int row = 0; row < _rows; row++) {
      for (int col = 0; col < _cols; col++) {
        int index = (row * _cols) + col;
        if (index >= widgets.length) break;

        widgets[index].Set(
          x: x + col * _colStride,
          y: y + (row * _rowStride) - _scroll,
        );
      }
    }

    for (Widget widget in widgets) widget.Mount();

    super.Mount();
  }

  @override
  void Draw() {
    // Updating scoll on update
    _scroll -= Mouse.GetWheelMove() * _sensitivity;
    _scroll = _scroll.clamp(0.0, math.max(0.0, _totalHeight - height));

    Drawing.WithScissorMode(
      rect: rect,
      renderLogic: () {
        for (
          int row = (math.max(0.0, _scroll) / _rowStride).round();
          row < _rows;
          row++
        ) {
          // bool skip = false;
          for (int col = 0; col < _cols; col++) {
            int index = (row * _cols) + col;
            if (index >= widgets.length) break;

            widgets[index].Set(
              x: (x + col * _colStride).round(),
              y: (y + (row * _rowStride) - _scroll).round(),
            );

            widgets[index].Draw();

            // if (widgets[index] case IInteractible widget) {
            //   if (skip)
            //     widget.state = .Idle;
            //   else
            //     skip = widget.UpdateState();
            // }
          }
        }
      },
    );

    super.Draw();
  }

  @override
  void Free() {
    for (Widget widget in widgets) widget.Free();

    super.Free();
  }
}

class ListView extends Widget {
  HayXAxisAlign aligment;
  HayPadding padding;
  List<Widget> widgets;

  double spacing;
  double _scroll = 0.0;
  double _totalHeight = 0.0;
  double _sensitivity = 1.0;

  double get sensitivity => _sensitivity;
  set sensitivity(double value) {
    if (value <= 0.0) value = 0.0;
    _sensitivity = value;
  }

  @override
  double get x => super.x + padding.left;
  @override
  double get y => super.y + padding.top;
  @override
  double get width => super.width - padding.left - padding.right;
  @override
  double get height => super.height - padding.bottom - padding.top;

  ListView({
    super.sizing = const .Expand(),
    this.aligment = .LEFT,
    HayPadding? padding,
    List<Widget>? children,
    this.spacing = 0.0,
    double sensitivity = 0.0,
  }) : widgets = children ?? [],
       this.padding = padding ?? .All(0.0) {
    this.sensitivity = sensitivity;
  }

  @override
  Iterable<Widget> get children => widgets;

  @override
  void Mount() {
    _totalHeight = 0.0;

    for (Widget widget in widgets) {
      _totalHeight += widget.height;

      widget.Set(x: x, y: y);
      widget.SetSizing(width, height);

      switch (aligment) {
        case .RIGHT:
          widget.x = x + widget.width - width;
          break;
        case .CENTER:
          widget.x = x + (widget.width - width) / 2;
          break;
        default:
          widget.x = x;
      }

      widget.Mount();
    }

    _totalHeight += spacing * widgets.length - 1;
  }

  @override
  void Draw() {
    // Updating scoll on update
    _scroll -= Mouse.GetWheelMove() * _sensitivity;
    _scroll = _scroll.clamp(0.0, math.max(0.0, _totalHeight - height));

    Drawing.WithScissorMode(
      rect: rect,
      renderLogic: () {
        for (int index = 0; index < widgets.length; index++) {
          Widget widget = widgets[index];

          widget.Set(y: y + (widget.height + spacing) * index);
          widget.y -= _scroll;

          if (!Collision.CheckRecs(rect, widget.rect)) continue;

          widget.Draw();
        }
      },
    );

    // IInteractible.UpdateWidgets(widgets);
    super.Draw();
  }

  @override
  void Free() {
    for (Widget widget in widgets) widget.Free();

    super.Free();
  }
}

class Stack extends Widget {
  List<Widget> widgets;
  Stack({super.sizing = const .Expand(), required List<Widget> children})
    : widgets = children;

  @override
  Iterable<Widget> get children => widgets;

  @override
  void Mount() {
    for (Widget widget in widgets) {
      widget.SetSizing(width, height);
      widget.Set(x: x, y: y);
    }

    for (Widget widget in widgets) widget.Mount();
  }

  @override
  void Draw() {
    for (Widget widget in widgets) widget.Draw();
    // IInteractible.UpdateWidgets(widgets);
  }

  @override
  void Free() {
    for (Widget widget in widgets) widget.Free();
    super.Free();
  }
}

class Aling extends Widget {
  final Widget widget;
  final HayXAxisAlign hayXAxisAlign;
  final HayYAxisAlign hayYAxisAlign;

  @override
  Iterable<Widget> get children => [widget];

  Aling({
    super.sizing = const .Expand(),
    required Widget child,
    this.hayXAxisAlign = .LEFT,
    this.hayYAxisAlign = .TOP,
  }) : widget = child;

  @override
  void Draw() {
    widget.Draw();
    // IInteractible.UpdateWidgets([widget]);
  }

  @override
  void Mount() {
    widget
      ..SetSizing(width, height)
      ..Mount();
    int posX = 0, posY = 0;

    switch (hayXAxisAlign) {
      case HayXAxisAlign.LEFT:
        posX = x.round();
        break;
      case HayXAxisAlign.RIGHT:
        posX = (width - widget.width).round();
        break;
      case HayXAxisAlign.CENTER:
        posX = ((width / 2) - (widget.width / 2)).round();
        break;
    }

    switch (hayYAxisAlign) {
      case HayYAxisAlign.TOP:
        posY = y.round();
        break;
      case HayYAxisAlign.BOTTOM:
        posY = (height - widget.height).round();
        break;
      case HayYAxisAlign.CENTER:
        posY = ((height / 2) - (widget.height / 2)).round();
        break;
    }

    widget.Set(x: posX, y: posY);
    widget.Mount();
  }
}

typedef WidgetBuilder = Widget Function();

typedef WidgetTransition = bool Function(Widget, double);

abstract class Router {
  static Widget? _activeWidget;
  static Widget? get activeWidget => _activeWidget;
  static Widget? _destWidget;
  static Widget? get destWidget => _destWidget;
  // static Map<String, WidgetBuilder> overlays = {};
  // static Widget? _activeOverlay;

  /// Used by Router class to compute what route builder should be called when called Push/Pop methods
  static List<String> history = [];

  /// Map os String / Widget builder, a funcion instance to create the widget on the go
  static Map<String, WidgetBuilder> routes = {};

  /// Initializer function set the [home] page and the [routes] map
  static void Init(
    WidgetBuilder home, [
    Map<String, WidgetBuilder>? routes,
    // Map<String, WidgetBuilder> overlays = const {}
  ]) {
    // Router.overlays = overlays;
    Router.routes = routes ?? {};

    Router.routes['home/'] = home;
    history.add('home/');

    _activeWidget = home.call();
    _activeWidget!.Mount();
  }

  //-----------------------------------Pages--------------------------------------------

  static bool _PutPage(String uri) {
    if (!routes.containsKey(uri)) {
      print("[Haybale] The uri $uri passed doesn't exist!");
      return false;
    }

    _destWidget = routes[uri]!.call();
    _destWidget!.Mount();
    return true;
  }

  /// When called by an [IIteractible] widget or another function, computes what route should the class go to, defaults to home/
  static void PushPage([String uri = 'home/']) {
    if (!_PutPage(uri)) return;
    history.add(uri);
  }

  /// When called by an [IIteractible] widget or another function, releases the currect page and build the previous page registred on [history]
  static void PopPage() {
    if (history.length == 1) {
      print("[Haybale] You can't pop the home page!");
      return;
    }
    history.removeLast();
    _PutPage(history.last);
  }

  //----------------------------------Overlays-----------------------------------------

  // To implement

  //----------------------------------Methods------------------------------------------

  static void Reload() {
    // Recycle home page
    _activeWidget?.Free();
    _activeWidget = routes[history.last]!.call();
    _activeWidget?.Mount();

    // Recycle destination page
    _destWidget?.Free();
    _destWidget = routes[history.last]!.call();
    _destWidget?.Mount();
  }

  /// Simply update the active widgets
  static void Update() {
    _activeWidget?.Mount();
    _destWidget?.Mount();
  }

  /// Simply free the active widgets memory
  static void Release() {
    _activeWidget?.Free();
    _destWidget?.Free();
    // _activeOverlay?.Dispose();
  }

  static double _elapsedTime = 0.0;

  /// Draws the Widget on the destination page with [transition].
  ///
  /// Set [transition] to compute a custom transition animation to [destWidget] with [_elapsedTime], return [true] when complete.
  static void DrawPage([WidgetTransition? transition]) {
    transition ??= (destWidget, elapsedTime) => true;

    if (_destWidget != null) {
      if (!transition(_destWidget!, _elapsedTime)) {
        _elapsedTime += Window.GetTime();
        _destWidget?.Draw();
      } else {
        _elapsedTime = 0.0;
        _activeWidget?.Free();
        _activeWidget = _destWidget;
        _destWidget = null;
      }
    }

    _activeWidget?.Draw();
  }
}

/* /// Creates a gate to avoid 
class ReadOnlyWidget extends Widget {
  final Widget widget;

  @override double get x => widget.x;
  @override double get y => widget.y;
  @override double get width => widget.width;
  @override double get height => widget.height;

  @override set x(num value) => widget.x = value;
  @override set y(num value) => widget.y = value;
  @override set width(num value) => widget.width = value;
  @override set height(num value) => widget.height = value;

  ReadOnlyWidget(Widget child)
    : widget = child,
    super(sizing: child.sizing);
  
  @override
  void Mount() => widget.Mount();
  
  @override
  void DrawWidget() => widget.DrawWidget();

  @override
  void SetSizing([double width = 0.0, double height = 0.0])
      => widget.SetSizing(width, height);
  
  @override
  void Set({num? x, num? y, num? width, num? height})
      => widget.Set(x: x, y: y, width: width, height: height);
} */

class ValueNotifier<T> {
  T _value;
  bool updated = false;

  T get value {
    updated = true;
    return _value;
  }

  set value(T value) {
    updated = true;
    _value = value;
  }

  ValueNotifier(T value) : _value = value;
}

class NotificationBuilder extends Widget {
  final ValueNotifier _valueNotifier;
  final Widget Function(ValueNotifier) _widgetBuilder;
  late Widget _widget;

  @override
  Iterable<Widget> get children => [_widget];

  NotificationBuilder({
    required ValueNotifier valueNotifier,
    required Widget Function(ValueNotifier) widgetBuilder,
  }) : _valueNotifier = valueNotifier,
       _widgetBuilder = widgetBuilder,
       super(sizing: .Expand()) {
    _widget = widgetBuilder.call(_valueNotifier);
  }

  @override
  void Draw() {
    if (_valueNotifier.updated) {
      _widget.Free();
      _widget = _widgetBuilder.call(_valueNotifier);
      Mount();
      _valueNotifier.updated = false;
    }

    _widget.Draw();
  }

  @override
  void Mount() {
    _widget
      ..SetSizing(width, height)
      ..Set(x: x, y: y)
      ..Mount();
  }

  @override
  void Free() {
    _widget.Free();
    super.Free();
  }
}
