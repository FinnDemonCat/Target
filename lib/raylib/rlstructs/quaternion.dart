// dart format off
part of '../rlstructs.dart';

/// Quaternion, 4 components
final class Quaternion extends Struct {
	@Float() external double x; // Quaternion x component
	@Float() external double y; // Quaternion y component
	@Float() external double z; // Quaternion z component
	@Float() external double w; // Quaternion w component

	factory Quaternion(num x, num y, num z, num w) {
		return Struct.create<Quaternion>()
			..x = x.toDouble()
			..y = y.toDouble()
			..z = z.toDouble()
			..w = w.toDouble();
	}
}