import 'dart:math' as math;

import 'package:target_engine/native_wrapper/native_wrapper.dart';
import 'package:target_engine/raylib/rlenums.dart';

import 'raylib.dart' show rlDyLib;

// Math types
part 'rlstructs/vector2.dart';
part 'rlstructs/vector3.dart';
part 'rlstructs/vector4.dart';
part 'rlstructs/quaternion.dart';
part 'rlstructs/matrix.dart';
part 'rlstructs/ray.dart';
part 'rlstructs/raycollision.dart';

// Parameter types
part 'rlstructs/color.dart';
part 'rlstructs/rectangle.dart';
part 'rlstructs/npatchinfo.dart';
part 'rlstructs/camera3D.dart';
part 'rlstructs/camera2D.dart';
part 'rlstructs/transform.dart';
part 'rlstructs/boundingbox.dart';
part 'rlstructs/vrdeviceinfo.dart';
part 'rlstructs/vrstereoconfig.dart';

// Data types
part 'rlstructs/image.dart';
part 'rlstructs/texture.dart';
part 'rlstructs/rendertexture.dart';
part 'rlstructs/glyphinfo.dart';
part 'rlstructs/font.dart';
part 'rlstructs/mesh.dart';
part 'rlstructs/shader.dart';
part 'rlstructs/materialmap.dart';
part 'rlstructs/material.dart';
part 'rlstructs/boneinfo.dart';
part 'rlstructs/modelskeleton.dart';
part 'rlstructs/model.dart';
part 'rlstructs/modelanimation.dart';

// Sound types
part 'rlstructs/wave.dart';
part 'rlstructs/raudiobuffer.dart';
part 'rlstructs/raudioprocessor.dart';
part 'rlstructs/audiostream.dart';
part 'rlstructs/sound.dart';
part 'rlstructs/music.dart';

const EPSILON = 1e-6;