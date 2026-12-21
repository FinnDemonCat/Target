import 'dart:collection';
import 'dart:typed_data';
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