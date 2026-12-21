// dart format off
part of '../rlstructs.dart';

/// Ray, ray for raycasting
final class Ray extends Struct {
	external Vector3 position;  // Ray position (origin)
	external Vector3 direction; // Ray direction (normalized)

	factory Ray(Vector3 position, Vector3 direction) {
		return Struct.create<Ray>()
			..position = position
			..direction = direction;
	}
}