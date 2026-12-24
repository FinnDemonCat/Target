// ignore_for_file: unused_shown_name

import 'package:target_engine/native_wrapper/native_wrapper.dart';
// ignore: unused_import
import 'rlenums.dart';
// ignore: unused_import
import 'rlclasses.dart';
// ignore: unused_import
import 'rlstructs.dart'
    show
        Vector2,
        Vector3,
        Vector4,
        Quaternion,
        Matrix,
        Ray,
        RayCollision,
        Color,
        Rectangle,
        NPatchInfo,
        Camera3D,
        Camera2D,
        Transform,
        BoundingBox,
        VrDeviceInfo,
        VrStereoConfig,
        BoneInfo,
        ModelSkeleton,
        rAudioBuffer,
        rAudioProcessor;

// ignore: unused_import
import 'rlstructs.dart' as rlstructs;

// ignore: unused_import
export 'rlenums.dart';
// ignore: unused_import
export 'rlclasses.dart';
// ignore: unused_import
export 'rlstructs.dart'
    show
        Vector2,
        Vector3,
        Vector4,
        Quaternion,
        Matrix,
        Ray,
        RayCollision,
        Color,
        Rectangle,
        NPatchInfo,
        Camera3D,
        Camera2D,
        Transform,
        BoundingBox,
        VrDeviceInfo,
        VrStereoConfig,
        BoneInfo,
        ModelSkeleton,
        rAudioBuffer,
        rAudioProcessor;

late final DynamicLibrary rlDyLib;

abstract class Raylib {
  static void Init(String pathToLib) {
    try {
      rlDyLib = DynamicLibrary.open(pathToLib);
    } catch (error) {
      rethrow;
    }
  }
}
