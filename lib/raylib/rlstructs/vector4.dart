// dart format off
part of '../rlstructs.dart';

/// Vector4, 4 components
final class Vector4 extends Struct {
	@Float() external double x; // Vector x component
	@Float() external double y; // Vector y component
	@Float() external double z; // Vector z component
	@Float() external double w; // Vector w component

	factory Vector4([num x = 0.0, num y = 0.0, num z = 0.0, num w = 0.0]) {
		return Struct.create<Vector4>()
			..x = x.toDouble()
			..y = y.toDouble()
			..z = z.toDouble()
			..w = w.toDouble();
	}

  factory Vector4.Zero() => Vector4(0.0, 0.0, 0.0, 0.0);

  factory Vector4.One() => Vector4(1.0, 1.0, 1.0, 1.0);

  // ========================================== Operators ==========================================
  
  /// Add two vectors
  Vector4 operator +(Vector4 other) =>
      Vector4(x + other.x, y + other.y, z + other.z);

  /// Subtract two vectors
  Vector4 operator -(Vector4 other) =>
      Vector4(x - other.x, y - other.y, z - other.z);

  /// Negate provided vector (invert direction)
  Vector4 operator -() => Vector4(-x, -y, -z);

  /// Multiply vector by vector
  Vector4 operator *(Vector4 other) =>
      Vector4(x * other.x, y * other.y, z * other.z);

  /// Divide vector by vector
  Vector4 operator /(Vector4 other) =>
      Vector4(x / other.x, y / other.y, z / other.z);

  @override
  int get hashCode => Object.hash(x, y, z);

  /// Check whether two given vectors are equal within a margin
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! Vector4) return false;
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

  /// Add vector and float value
  static Vector4 AddValue(Vector4 v, double add)
    => Vector4 (
      v.x + add,
      v.y + add,
      v.z + add,
      v.w + add
    );

  /// Subtract vector by float value
  static Vector4 SubtractValue(Vector4 v, double sub)
    => Vector4 (
      v.x - sub,
      v.y - sub,
      v.z - sub,
      v.w - sub
    );

  /// Multiply vector by scalar
  static Vector4 Scale(Vector4 v, double scale)
    => Vector4 (
      v.x * scale,
      v.y * scale,
      v.z * scale,
      v.w * scale
    );

  /// Vector4Normalize
  Vector4 Normalize() {
    final len = math.sqrt(x * x + y * y + z * z + w * w);
    if (len > 0) {
      final ilen = 1.0 / len;
      return Vector4(x * ilen, y * ilen, z * ilen, w * ilen);
    }
    return Vector4.Zero();
  }

  /// Vector4Min
  factory Vector4.Min(Vector4 v1, Vector4 v2) => Vector4(
        math.min(v1.x, v2.x),
        math.min(v1.y, v2.y),
        math.min(v1.z, v2.z),
        math.min(v1.w, v2.w),
      );

  /// Vector4Max
  factory Vector4.Max(Vector4 v1, Vector4 v2) => Vector4(
        math.max(v1.x, v2.x),
        math.max(v1.y, v2.y),
        math.max(v1.z, v2.z),
        math.max(v1.w, v2.w),
      );

  /// Vector4Lerp
  factory Vector4.Lerp(Vector4 v1, Vector4 v2, double amount) => Vector4(
        v1.x + amount * (v2.x - v1.x),
        v1.y + amount * (v2.y - v1.y),
        v1.z + amount * (v2.z - v1.z),
        v1.w + amount * (v2.w - v1.w),
      );

  /// Vector4MoveTowards
  factory Vector4.MoveTowards(Vector4 v, Vector4 target, double maxDistance) {
    final dx = target.x - v.x;
    final dy = target.y - v.y;
    final dz = target.z - v.z;
    final dw = target.w - v.w;
    final value = dx * dx + dy * dy + dz * dz + dw * dw;

    if (value == 0 ||
        (maxDistance >= 0 && value <= maxDistance * maxDistance)) {
      return Vector4(target.x, target.y, target.z, target.w);
    }

    final dist = math.sqrt(value);
    return Vector4(
      v.x + dx / dist * maxDistance,
      v.y + dy / dist * maxDistance,
      v.z + dz / dist * maxDistance,
      v.w + dw / dist * maxDistance,
    );
  }

  /// Vector4Invert
  void Invert(Vector4 v) {
    x = 1.0 / x;
    y = 1.0 / y;
    z = 1.0 / z;
    w = 1.0 / w;
  }

  /// Vector4Length
  double Length() => math.sqrt(x * x + y * y + z * z + w * w);

  /// Vector4LengthSqr
  double LengthSqr() => x * x + y * y + z * z + w * w;

  /// Vector4DotProduct
  double DotProduct(Vector4 other) =>
      x * other.x + y * other.y + z * other.z + w * other.w;

  /// Vector4Distance
  static double Distance(Vector4 v1, Vector4 v2) {
    final dx = v1.x - v2.x;
    final dy = v1.y - v2.y;
    final dz = v1.z - v2.z;
    final dw = v1.w - v2.w;
    return math.sqrt(dx * dx + dy * dy + dz * dz + dw * dw);
  }

  /// Vector4DistanceSqr
  static double DistanceSqr(Vector4 v1, Vector4 v2) {
    final dx = v1.x - v2.x;
    final dy = v1.y - v2.y;
    final dz = v1.z - v2.z;
    final dw = v1.w - v2.w;
    return dx * dx + dy * dy + dz * dz + dw * dw;
  }

  @override
  String toString() => '${x.toStringAsFixed(3)}, ${y.toStringAsFixed(3)}, ${z.toStringAsFixed(3)}, ${w.toStringAsFixed(3)}';
}