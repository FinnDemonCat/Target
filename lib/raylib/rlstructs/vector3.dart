// dart format off
part of '../rlstructs.dart';

/// Vector3, 3 components
final class Vector3 extends Struct {
	@Float() external double x; // Vector x component
	@Float() external double y; // Vector y component
	@Float() external double z; // Vector z component

	factory Vector3(num x, num y, num z) {
		return Struct.create<Vector3>()
			..x = x.toDouble()
			..y = y.toDouble()
			..z = z.toDouble();
	}
}
