// dart format off
part of '../rlstructs.dart';

/// Camera2D, defines position/orientation in 2d space
final class Camera2D extends Struct {
	external Vector2 offset;
	external Vector2 target;
	@Float() external double rotation;
	@Float() external double zoom;

	factory Camera2D(Vector2 offset, Vector2 target, num rotation, num zoom) {
		return Struct.create<Camera2D>()
			..offset = offset
			..target = target
			..rotation = rotation.toDouble()
			..zoom = zoom.toDouble();
	}
}