part of '../rlclasses.dart';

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
    _pointer[_length] = 0;
    _length = value.runes.length;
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