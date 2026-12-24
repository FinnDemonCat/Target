// dart format off
// ignore_for_file: unused_element

part of '../rlstructs.dart';

final class Quaternion extends Struct {
	@Float() external double x; // Vector x component
	@Float() external double y; // Vector y component
	@Float() external double z; // Vector z component
	@Float() external double w; // Vector w component

	factory Quaternion([num x = 0.0, num y = 0.0, num z = 0.0, num w = 0.0]) {
		return Struct.create<Quaternion>()
			..x = x.toDouble()
			..y = y.toDouble()
			..z = z.toDouble()
			..w = w.toDouble();
	}

	factory Quaternion.Identity() => Quaternion(0.0, 0.0, 0.0, 1.0);

	// ========================================== Operators ==========================================

	/// Add two quaternions
	Quaternion operator +(Quaternion other) =>
			Quaternion(x + other.x, y + other.y, z + other.z, w + other.w);

	/// Subtract two quaternions
	Quaternion operator -(Quaternion other) =>
			Quaternion(x - other.x, y - other.y, z - other.z, w - other.w);

	/// Calculate two quaternion multiplication
	Quaternion operator *(Quaternion other) {
		final result = Quaternion.Identity();

		double qax = this.x, qay = this.y, qaz = this.z, qaw = this.w;
		double qbx = other.x, qby = other.y, qbz = other.z, qbw = other.w;

		result.x = qax*qbw + qaw*qbx + qay*qbz - qaz*qby;
		result.y = qay*qbw + qaw*qby + qaz*qbx - qax*qbz;
		result.z = qaz*qbw + qaw*qbz + qax*qby - qay*qbx;
		result.w = qaw*qbw - qax*qbx - qay*qby - qaz*qbz;

		return result;
	}

	/// Divide two quaternions
	Quaternion operator /(Quaternion other) =>
			Quaternion(x / other.x, y / other.y, z / other.z, w / other.w);
	
	  @override
  int get hashCode => Object.hash(x, y, z);

  /// Check whether two given vectors are equal within a margin
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! Quaternion) return false;
    return (x - other.x).abs() <=
            EPSILON * math.max(1.0, math.max(x.abs(), other.x.abs())) &&
        (y - other.y).abs() <=
            EPSILON * math.max(1.0, math.max(y.abs(), other.y.abs())) &&
        (z - other.z).abs() <=
            EPSILON * math.max(1.0, math.max(z.abs(), other.z.abs())) &&
        (w - other.w).abs() <=
            EPSILON * math.max(1.0, math.max(w.abs(), other.w.abs()));
  }

	// =========================================== Methods ===========================================
	
	/// Add quaternion and float value
	static Quaternion AddValue(Quaternion q, double add)
		=> Quaternion(
			q.x + add,
			q.y + add,
			q.z + add,
			q.w + add
		);

	/// Subtract quaternion and float value
	static Quaternion SubtractValue(Quaternion q, double sub)
		=> Quaternion(
			q.x - sub,
			q.y - sub,
			q.z - sub,
			q.w - sub
		);

	/// Scale quaternion by float value
	static Quaternion Scale(Quaternion q, double mul)
		=> Quaternion(
			q.x * mul,
			q.y * mul,
			q.z * mul,
			q.w * mul
		);

	static Quaternion Divide(Quaternion q1, Quaternion q2) 
		=> Quaternion(
			q1.x / q2.x,
			q1.y / q2.y,
			q1.z / q2.z,
			q1.w / q2.w
		);
	
	/// Computes the length of a quaternion
	double Length() => math.sqrt(this.x*this.x + this.y*this.y + this.z*this.z + this.w*this.w);

	// Normalize provided quaternion
	Quaternion Normalize() {
		Quaternion result = Quaternion.Identity();

		double length = math.sqrt(this.x*this.x + this.y*this.y + this.z*this.z + this.w*this.w);
		if (length == 0.0) length = 1.0;
		double ilength = 1.0/length;

		result.x = this.x*ilength;
		result.y = this.y*ilength;
		result.z = this.z*ilength;
		result.w = this.w*ilength;

		return result;
	}

	/// Invert provided quaternion
	Quaternion Invert() {
		Quaternion result = Quaternion.Identity();

		double lengthSq = this.x*this.x + this.y*this.y + this.z*this.z + this.w*this.w;

		if (lengthSq != 0.0) {
			double invLength = 1.0/lengthSq;

			result.x *= -invLength;
			result.y *= -invLength;
			result.z *= -invLength;
			result.w *= invLength;
		}

		return result;
	}

	/// Calculate linear interpolation between two quaternions
	static Quaternion Lerp(Quaternion q1, Quaternion q2, double amount) {
		final result = Quaternion.Identity();

		// q2 and -q2 are the same rotation, take the shorter path like QuaternionSlerp()
		if ((q1.x*q2.x + q1.y*q2.y + q1.z*q2.z + q1.w*q2.w) < 0.0)
			q2.x = -q2.x; q2.y = -q2.y; q2.z = -q2.z; q2.w = -q2.w;

		// QuaternionLerp(q1, q2, amount)
		result.x = q1.x + amount*(q2.x - q1.x);
		result.y = q1.y + amount*(q2.y - q1.y);
		result.z = q1.z + amount*(q2.z - q1.z);
		result.w = q1.w + amount*(q2.w - q1.w);

		// QuaternionNormalize(q);
		Quaternion q = result;
		double length = math.sqrt(q.x*q.x + q.y*q.y + q.z*q.z + q.w*q.w);
		if (length == 0.0) length = 1.0;
		double ilength = 1.0/length;

		result.x = q.x*ilength;
		result.y = q.y*ilength;
		result.z = q.z*ilength;
		result.w = q.w*ilength;

		return result;
	}

	/// Calculate slerp-optimized interpolation between two quaternions
	static Quaternion Nlerp(Quaternion q1, Quaternion q2, double amount) {
		final result = Quaternion.Identity();

		// q2 and -q2 are the same rotation, take the shorter path like QuaternionSlerp()
		if ((q1.x*q2.x + q1.y*q2.y + q1.z*q2.z + q1.w*q2.w) < 0.0)
				q2.x = -q2.x; q2.y = -q2.y; q2.z = -q2.z; q2.w = -q2.w;

		// QuaternionLerp(q1, q2, amount)
		result.x = q1.x + amount*(q2.x - q1.x);
		result.y = q1.y + amount*(q2.y - q1.y);
		result.z = q1.z + amount*(q2.z - q1.z);
		result.w = q1.w + amount*(q2.w - q1.w);

		// QuaternionNormalize(q);
		Quaternion q = result;
		double length = math.sqrt(q.x*q.x + q.y*q.y + q.z*q.z + q.w*q.w);
		if (length == 0.0) length = 1.0;
		double ilength = 1.0/length;

		result.x = q.x*ilength;
		result.y = q.y*ilength;
		result.z = q.z*ilength;
		result.w = q.w*ilength;

		return result;
	}

	/// Calculates spherical linear interpolation between two quaternions
	static Quaternion Slerp(Quaternion q1, Quaternion q2, double amount) {
		var result = Quaternion.Identity();

		double cosHalfTheta = q1.x*q2.x + q1.y*q2.y + q1.z*q2.z + q1.w*q2.w;

		if (cosHalfTheta < 0) {
			q2.x = -q2.x; q2.y = -q2.y; q2.z = -q2.z; q2.w = -q2.w;
			cosHalfTheta = -cosHalfTheta;
		}

		if ((cosHalfTheta).abs() >= 1.0) result = q1;
		else if (cosHalfTheta > 0.95) result = Nlerp(q1, q2, amount);
		else {
			double halfTheta = math.acos(cosHalfTheta);
			double sinHalfTheta = math.sqrt(1.0 - cosHalfTheta*cosHalfTheta);

			if ((sinHalfTheta).abs() < EPSILON) {
				result.x = (q1.x*0.5 + q2.x*0.5);
				result.y = (q1.y*0.5 + q2.y*0.5);
				result.z = (q1.z*0.5 + q2.z*0.5);
				result.w = (q1.w*0.5 + q2.w*0.5);
			}
			else {
				double ratioA = math.sin((1 - amount)*halfTheta)/sinHalfTheta;
				double ratioB = math.sin(amount*halfTheta)/sinHalfTheta;

				result.x = (q1.x*ratioA + q2.x*ratioB);
				result.y = (q1.y*ratioA + q2.y*ratioB);
				result.z = (q1.z*ratioA + q2.z*ratioB);
				result.w = (q1.w*ratioA + q2.w*ratioB);
			}
		}

		return result;
	}

	/// Calculate quaternion cubic spline interpolation using Cubic Hermite Spline algorithm
	/// as described in the GLTF 2.0 specification: https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#interpolation-cubic
	static Quaternion CubicHermiteSpline(Quaternion q1, Quaternion outTangent1, Quaternion q2, Quaternion inTangent2, double t) {
		double t2 = t*t;
		double t3 = t2*t;
		double h00 = 2*t3 - 3*t2 + 1;
		double h10 = t3 - 2*t2 + t;
		double h01 = -2*t3 + 3*t2;
		double h11 = t3 - t2;

		Quaternion p0 = Scale(q1, h00);
		Quaternion m0 = Scale(outTangent1, h10);
		Quaternion p1 = Scale(q2, h01);
		Quaternion m1 = Scale(inTangent2, h11);

		Quaternion result = Quaternion.Identity();

		result = p0 + m0;
		result = result + p1;
		result = result + m1;
		result = result.Normalize();

		return result;
	}

	/// Calculate quaternion based on the rotation from one vector to another
	static Quaternion FromVector3ToVector3(Vector3 from, Vector3 to) {
		Quaternion result = Quaternion.Identity();

		double cos2Theta = (from.x*to.x + from.y*to.y + from.z*to.z); // Vector3DotProduct(from, to)
		Vector3 cross = Vector3(from.y*to.z - from.z*to.y, from.z*to.x - from.x*to.z, from.x*to.y - from.y*to.x); // Vector3CrossProduct(from, to)

		double lengths = math.sqrt(cross.x*cross.x + cross.y*cross.y + cross.z*cross.z + cos2Theta*cos2Theta); // |from|*|to|

		result.x = cross.x;
		result.y = cross.y;
		result.z = cross.z;
		result.w = lengths + cos2Theta;

		// Opposite vectors: cross product is zero, rotate 180 degrees around any axis perpendicular to 'from'
		if ((lengths > 0.0) && (result.w <= lengths*EPSILON))
		{
			if ((from.x).abs() > (from.z).abs()) {
				result.x = -from.y;
				result.y = from.x;
				result.z = 0.0;
			}
			else {
				result.x = 0.0;
				result.y = -from.z;
				result.z = from.y;
			}

			result.w = 0.0;
		}

		// QuaternionNormalize(q);
		// NOTE: Normalize to essentially nlerp the original and identity to 0.5
		Quaternion q = result;
		double length = math.sqrt(q.x*q.x + q.y*q.y + q.z*q.z + q.w*q.w);
		if (length == 0.0) length = 1.0;
		double ilength = 1.0/length;

		result.x = q.x*ilength;
		result.y = q.y*ilength;
		result.z = q.z*ilength;
		result.w = q.w*ilength;

		return result;
	}

	/// Get a quaternion for a given rotation matrix
	static Quaternion FromMatrix(Matrix mat) {
		Quaternion result = Quaternion.Identity();

		double fourWSquaredMinus1 = mat.m0  + mat.m5 + mat.m10;
		double fourXSquaredMinus1 = mat.m0  - mat.m5 - mat.m10;
		double fourYSquaredMinus1 = mat.m5  - mat.m0 - mat.m10;
		double fourZSquaredMinus1 = mat.m10 - mat.m0 - mat.m5;

		int biggestIndex = 0;
		double fourBiggestSquaredMinus1 = fourWSquaredMinus1;
		if (fourXSquaredMinus1 > fourBiggestSquaredMinus1) {
			fourBiggestSquaredMinus1 = fourXSquaredMinus1;
			biggestIndex = 1;
		}

		if (fourYSquaredMinus1 > fourBiggestSquaredMinus1) {
			fourBiggestSquaredMinus1 = fourYSquaredMinus1;
			biggestIndex = 2;
		}

		if (fourZSquaredMinus1 > fourBiggestSquaredMinus1) {
			fourBiggestSquaredMinus1 = fourZSquaredMinus1;  
			biggestIndex = 3;
		}

		double biggestVal = math.sqrt(fourBiggestSquaredMinus1 + 1.0)*0.5;
		double mult = 0.25/biggestVal;

		switch (biggestIndex) {
			case 0:
				result.w = biggestVal;
				result.x = (mat.m6 - mat.m9)*mult;
				result.y = (mat.m8 - mat.m2)*mult;
				result.z = (mat.m1 - mat.m4)*mult;
				break;
			case 1:
				result.x = biggestVal;
				result.w = (mat.m6 - mat.m9)*mult;
				result.y = (mat.m1 + mat.m4)*mult;
				result.z = (mat.m8 + mat.m2)*mult;
				break;
			case 2:
				result.y = biggestVal;
				result.w = (mat.m8 - mat.m2)*mult;
				result.x = (mat.m1 + mat.m4)*mult;
				result.z = (mat.m6 + mat.m9)*mult;
				break;
			case 3:
				result.z = biggestVal;
				result.w = (mat.m1 - mat.m4)*mult;
				result.x = (mat.m8 + mat.m2)*mult;
				result.y = (mat.m6 + mat.m9)*mult;
				break;
		}

		return result;
	}

	/// Get a matrix for a given quaternion
	Matrix ToMatrix() {
		Matrix result = Matrix( 1.0, 0.0, 0.0, 0.0,
														0.0, 1.0, 0.0, 0.0,
														0.0, 0.0, 1.0, 0.0,
														0.0, 0.0, 0.0, 1.0 ); // MatrixIdentity()

		double a2 = this.x*this.x;
		double b2 = this.y*this.y;
		double c2 = this.z*this.z;
		double ac = this.x*this.z;
		double ab = this.x*this.y;
		double bc = this.y*this.z;
		double ad = this.w*this.x;
		double bd = this.w*this.y;
		double cd = this.w*this.z;

		result.m0 = 1 - 2*(b2 + c2);
		result.m1 = 2*(ab + cd);
		result.m2 = 2*(ac - bd);

		result.m4 = 2*(ab - cd);
		result.m5 = 1 - 2*(a2 + c2);
		result.m6 = 2*(bc + ad);

		result.m8 = 2*(ac + bd);
		result.m9 = 2*(bc - ad);
		result.m10 = 1 - 2*(a2 + b2);

		return result;
	}

	/// Get rotation quaternion for an angle and axis
	/// 
	/// NOTE: Angle must be provided in radians
	static Quaternion FromAxisAngle(Vector3 axis, double angle) {
		Quaternion result = Quaternion(0.0, 0.0, 0.0, 1.0);

		double length = math.sqrt(axis.x*axis.x + axis.y*axis.y + axis.z*axis.z);

		if (length != 0.0) {
			angle *= 0.5;

			// Vector3Normalize(axis)
			double ilength = 1.0/length;
			axis.x *= ilength;
			axis.y *= ilength;
			axis.z *= ilength;

			double sinres = math.sin(angle);
			double cosres = math.cos(angle);

			result.x = axis.x*sinres;
			result.y = axis.y*sinres;
			result.z = axis.z*sinres;
			result.w = cosres;

			// QuaternionNormalize(q);
			Quaternion q = result;
			length = math.sqrt(q.x*q.x + q.y*q.y + q.z*q.z + q.w*q.w);
			if (length == 0.0) length = 1.0;
			ilength = 1.0/length;
			result.x = q.x*ilength;
			result.y = q.y*ilength;
			result.z = q.z*ilength;
			result.w = q.w*ilength;
		}

		return result;
	}

	/// Get the rotation angle and axis for a given quaternion
	({Vector3 outAxis, double outAngle}) ToAxisAngle() {
		if ((this.w).abs() > 1.0) {
				// QuaternionNormalize(q);
				double length = math.sqrt(this.x*this.x + this.y*this.y + this.z*this.z + this.w*this.w);
				if (length == 0.0) length = 1.0;
				double ilength = 1.0/length;

				this.x = this.x*ilength;
				this.y = this.y*ilength;
				this.z = this.z*ilength;
				this.w = this.w*ilength;
		}

		Vector3 resAxis = Vector3.Zero();
		double resAngle = 2.0*math.acos(this.w);
		double den = math.sqrt(1.0 - this.w*this.w);

		if (den > EPSILON) {
			resAxis.x = this.x/den;
			resAxis.y = this.y/den;
			resAxis.z = this.z/den;
		}
		else {
			// This occurs when the angle is zero
			// Not a problem, set an arbitrary normalized axis
			resAxis.x = 1.0;
		}

		return (outAxis: resAxis, outAngle: resAngle);
	}

	/// Get the quaternion equivalent to Euler angles
	/// NOTE: Rotation order is ZYX
	static Quaternion FromEuler(double pitch, double yaw, double roll) {
		Quaternion result = Quaternion.Identity();

		double x0 = math.cos(pitch*0.5);
		double x1 = math.sin(pitch*0.5);
		double y0 = math.cos(yaw*0.5);
		double y1 = math.sin(yaw*0.5);
		double z0 = math.cos(roll*0.5);
		double z1 = math.sin(roll*0.5);

		result.x = x1*y0*z0 - x0*y1*z1;
		result.y = x0*y1*z0 + x1*y0*z1;
		result.z = x0*y0*z1 - x1*y1*z0;
		result.w = x0*y0*z0 + x1*y1*z1;

		return result;
	}

	/// Get the Euler angles equivalent to quaternion (roll, pitch, yaw)
	/// NOTE: Angles are returned in a Vector3 struct in radians
	Vector3 ToEuler() {
		Vector3 result = Vector3.Zero();

		// Pitch (y-axis rotation)
		double y0 = 2.0*(this.w*this.y - this.z*this.x);
		y0 = y0 > 1.0 ? 1.0 : y0;
		y0 = y0 < -1.0 ? -1.0 : y0;
		result.y = math.sin(y0);

		if ((y0).abs() >= 0.9999995) {
			// Gimbal lock: roll and yaw turn about the same axis, keep the whole turn in roll
			double sign = (this.w < 0.0)? -1.0 : 1.0;
			result.x = 2.0*math.atan2(sign*this.x, sign*this.w);
		}
		else {
			// Roll (x-axis rotation)
			double x0 = 2.0*(this.w*this.x + this.y*this.z);
			double x1 = 1.0 - 2.0*(this.x*this.x + this.y*this.y);
			result.x = math.atan2(x0, x1);

			// Yaw (z-axis rotation)
			double z0 = 2.0*(this.w*this.z + this.x*this.y);
			double z1 = 1.0 - 2.0*(this.y*this.y + this.z*this.z);
			result.z = math.atan2(z0, z1);
		}

		return result;
	}

	/// Transform a quaternion given a transformation matrix
	void Transform(Matrix mat) {
		Quaternion result = Quaternion.Identity();

		result.x = mat.m0*this.x + mat.m4*this.y + mat.m8*this.z + mat.m12*this.w;
		result.y = mat.m1*this.x + mat.m5*this.y + mat.m9*this.z + mat.m13*this.w;
		result.z = mat.m2*this.x + mat.m6*this.y + mat.m10*this.z + mat.m14*this.w;
		result.w = mat.m3*this.x + mat.m7*this.y + mat.m11*this.z + mat.m15*this.w;

		this.x = result.x;
		this.y = result.y;
		this.z = result.z;
		this.w = result.w;
	}
}