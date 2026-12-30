part of '../rlclasses.dart';

abstract class Text {
	/// Draw current FPS
	static void DrawFPS(int posX, int posY) => rlstructs.drawFPS(posX, posY);

	/// Draw text (using default font)
	static void DrawText(String text, int posX, int posY, int fontSize, [rlstructs.Color? color]) => using((arena) => rlstructs.drawText(text.toNativeUtf8(allocator: arena), posX, posY, fontSize, color ?? rlstructs.Color.WHITE()));

	/// Draw text using font and additional parameters
	static void DrawTextEx(Font font, String text, rlstructs.Vector2 position, num fontSize, num spacing, [rlstructs.Color? tint]) => using(((arena) => rlstructs.drawTextEx(font.ref, text.toNativeUtf8(allocator: arena), position, fontSize.toDouble(), spacing.toDouble(), tint ?? rlstructs.Color.WHITE())));

	/// Draw text using Font and pro parameters (rotation)
	static void DrawTextPro(Font font, String text, rlstructs.Vector2 position, rlstructs.Vector2 origin, num rotation, num fontSize, num spacing, [rlstructs.Color? tint]) => using(((arena) => rlstructs.drawTextPro(font.ref, text.toNativeUtf8(allocator: arena), position, origin, rotation.toDouble(), fontSize.toDouble(), spacing.toDouble(), tint ?? rlstructs.Color.WHITE())));

	/// Draw one character (codepoint)
	static void DrawTextCodepoint(Font font, int codepoint, rlstructs.Vector2 position, num fontSize, [rlstructs.Color? tint]) => rlstructs.drawTextCodepoint(font.ref, codepoint, position, fontSize.toDouble(), tint ?? rlstructs.Color.WHITE());

	/// Draw multiple characters (codepoint)
	static void DrawTextCodepoints(Font font, Pointer<Int32> codepoints, int codepointCount, rlstructs.Vector2 position, num fontSize, num spacing, [rlstructs.Color? tint]) => rlstructs.drawTextCodepoints(font.ref, codepoints, codepointCount, position, fontSize.toDouble(), spacing.toDouble(), tint ?? rlstructs.Color.WHITE());

}

class TextCodepoint implements Disposeable {
  Pointer<Int32> _pointer;
  // Not including null terminator
  int _length;
  // size of pointer
  int _capacity;

  Pointer<Int32> get pointer => _pointer;
  int get length => _length;
  int get capacity => _capacity;

  bool get isEmpty => _length == 0;
  bool get isNotEmpty => _length > 0;

  Int32List get typedList => _pointer.asTypedList(_length);

  String get text => String.fromCharCodes(_pointer.asTypedList(_length));

  set text(String value) {
    if (value.runes.length >= _capacity) {
      while (_capacity < value.runes.length)
        _capacity += 1024;
      
      final newPtr = malloc.allocate<Int32>(sizeOf<Int32>() * _capacity);

      malloc.free(_pointer);
      _pointer = newPtr;
    }

    _pointer.asTypedList(value.runes.length).setAll(0, value.runes);
    _length = value.runes.length;
    _pointer[_length] = 0;
  }

  TextCodepoint([int capacity = 1024]) :
    _capacity = capacity,
    _length = 0,
    _pointer = malloc.allocate<Int32>(sizeOf<Int32>() * capacity);

  factory TextCodepoint.fromString([String text = '']) {
    final textcodepoint = TextCodepoint();
    textcodepoint.text = text;

    return textcodepoint;
  }

  @override
  void Free() {
    malloc.free(_pointer);
  }
}