// dart format off
part of '../rlstructs.dart';

/// RayCollision, ray hit information
final class RayCollision extends Struct {
	@Bool() external bool hit;         // Did the ray hit something?
	@Float() external double distance; // Distance to the nearest hit
	external Vector3 point;            // Point of the nearest hit
	external Vector3 normal;           // Surface normal of hit

	factory RayCollision(bool hit, num distance, Vector3 point, Vector3 normal) {
		return Struct.create<RayCollision>()
			..hit = hit
			..distance = distance.toDouble()
			..point = point
			..normal = normal;
	}
}