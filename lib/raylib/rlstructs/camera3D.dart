// dart format off
part of '../rlstructs.dart';

/// Camera, defines position/orientation in 3d space
final class Camera3D extends Struct {
	external Vector3 position;
	external Vector3 target;
	external Vector3 up;
	@Float() external double fovy;
	@Int32() external int projection;

	factory Camera3D(Vector3 position, Vector3 target, Vector3 up, num fovy, CameraProjection projection) {
		return Struct.create<Camera3D>()
			..position = position
			..target = target
			..up = up
			..fovy = fovy.toDouble()
			..projection = projection.index;
	}
}

typedef Camera = Camera3D;