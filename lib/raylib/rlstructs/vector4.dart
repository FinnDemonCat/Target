// dart format off
part of '../rlstructs.dart';

/// Vector4, 4 components
final class Vector4 extends Struct {
	@Float() external double x; // Vector x component
	@Float() external double y; // Vector y component
	@Float() external double z; // Vector z component
	@Float() external double w; // Vector w component

	factory Vector4(num x, num y, num z, num w) {
		return Struct.create<Vector4>()
			..x = x.toDouble()
			..y = y.toDouble()
			..z = z.toDouble()
			..w = w.toDouble();
	}
}