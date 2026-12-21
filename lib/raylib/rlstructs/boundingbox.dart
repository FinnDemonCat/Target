// dart format off
part of '../rlstructs.dart';

/// BoundingBox
final class BoundingBox extends Struct {
	external Vector3 min; // Minimum vertex box-corner
	external Vector3 max; // Maximum vertex box-corner

	factory BoundingBox(Vector3 min, Vector3 max) {
		return Struct.create<BoundingBox>()
			..min = min
			..max = max;
	}
}