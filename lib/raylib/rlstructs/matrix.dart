// dart format off
part of '../rlstructs.dart';

/// Matrix, 4x4 components, column major, OpenGL style, right-handed
final class Matrix extends Struct {
	@Float() external double m0;
	@Float() external double m4;
	@Float() external double m8;
	@Float() external double m12;
	@Float() external double m1;
	@Float() external double m5;
	@Float() external double m9;
	@Float() external double m13;
	@Float() external double m2;
	@Float() external double m6;
	@Float() external double m10;
	@Float() external double m14;
	@Float() external double m3;
	@Float() external double m7;
	@Float() external double m11;
	@Float() external double m15;

	factory Matrix([
    num m0 = 1.0, num m4 = 0.0, num m8  = 0.0, num m12 = 0.0,
    num m1 = 0.0, num m5 = 1.0, num m9  = 0.0, num m13 = 0.0,
    num m2 = 0.0, num m6 = 0.0, num m10 = 1.0, num m14 = 0.0,
    num m3 = 0.0, num m7 = 0.0, num m11 = 0.0, num m15 = 1.0
  ]) {
		return Struct.create<Matrix>()
			..m0 = m0.toDouble()
			..m4 = m4.toDouble()
			..m8 = m8.toDouble()
			..m12 = m12.toDouble()
			..m1 = m1.toDouble()
			..m5 = m5.toDouble()
			..m9 = m9.toDouble()
			..m13 = m13.toDouble()
			..m2 = m2.toDouble()
			..m6 = m6.toDouble()
			..m10 = m10.toDouble()
			..m14 = m14.toDouble()
			..m3 = m3.toDouble()
			..m7 = m7.toDouble()
			..m11 = m11.toDouble()
			..m15 = m15.toDouble();
	}
}

