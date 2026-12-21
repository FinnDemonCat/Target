// dart format off
part of '../rlstructs.dart';

/// Vector2, 2 components
final class Vector2 extends Struct {
	@Float() external double x; // Vector x component
	@Float() external double y; // Vector y component

	factory Vector2(num x, num y) {
		return Struct.create<Vector2>()
			..x = x.toDouble()
			..y = y.toDouble();
	}
}
