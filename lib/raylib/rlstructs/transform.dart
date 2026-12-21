// dart format off
part of '../rlstructs.dart';

/// Transform, vertex transformation data
final class Transform extends Struct {
	external Vector3 translation;
	external Quaternion rotation;
	external Vector3 scale;

	factory Transform(Vector3 translation, Quaternion rotation, Vector3 scale) {
		return Struct.create<Transform>()
			..translation = translation
			..rotation = rotation
			..scale = scale;
	}
}

typedef ModelAnimPose = Pointer<Transform>;