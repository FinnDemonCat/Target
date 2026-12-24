// dart format off
part of '../rlstructs.dart';

/// Vector2, 2 components
final class Vector2 extends Struct {
	@Float() external double x; // Vector x component
	@Float() external double y; // Vector y component

	factory Vector2([num x = 0.0, num y = 0.0]) {
		return Struct.create<Vector2>()
			..x = x.toDouble()
			..y = y.toDouble();
	}

  factory Vector2.Zero() => Vector2(0.0, 0.0);

  factory Vector2.One() => Vector2(1.0, 1.0);

  // ========================================== Operators ==========================================

  /// Add two vectors
  Vector2 operator +(Vector2 other) => Vector2(x + other.x, y + other.y);

  /// Subtract two vectors
  Vector2 operator -(Vector2 other) => Vector2(x - other.x, y - other.y);

  /// Negate provided vector (invert direction)
  Vector2 operator -() => Vector2(-x, -y);

  /// Multiply vector by vector
  Vector2 operator *(double scale) => Vector2(x * scale, y * scale);

  /// Divide vector by vector
  Vector2 operator /(double scale) => Vector2(x / scale, y / scale);

  @override
  int get hashCode => Object.hash(x, y);

  /// Check whether two given vectors are equal within a margin
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! Vector2) return false;
    return (x - other.x).abs() <=
            EPSILON * math.max(1.0, math.max(x.abs(), other.x.abs())) &&
        (y - other.y).abs() <=
            EPSILON * math.max(1.0, math.max(y.abs(), other.y.abs()));
  }

  // =========================================== Methods ===========================================

  /// Add vector and float value
  static Vector2 AddValue(Vector2 v, double add)
    => Vector2 (
      v.x + add,
      v.y + add,
    );

  /// Subtract vector by float value
  static Vector2 SubtractValue(Vector2 v, double sub)
    => Vector2 (
      v.x - sub,
      v.y - sub,
    );

  /// Multiply vector by scalar
  static Vector2 Scale(Vector2 v, double scale)
    => Vector2 (
      v.x * scale,
      v.y * scale,
    );

  /// Calculate vector length — [Vector2Length]
  double Length() => math.sqrt(x * x + y * y);

  /// Calculate vector square length — [Vector2LengthSqr]
  double LengthSqr() => x * x + y * y;

  /// Calculate two vectors dot product — [Vector2DotProduct]
  static double DotProduct(Vector2 v1, Vector2 v2) => v1.x * v2.x + v1.y * v2.y;

  /// Calculate two vectors cross product — [Vector2CrossProduct]
  static double CrossProduct(Vector2 v1, Vector2 v2) => (v1.x * v2.y) - (v1.y * v2.x);

  /// Calculate distance between two vectors — [Vector2Distance]
  static double Distance(Vector2 v1, Vector2 v2) {
    final dx = v1.x - v2.x;
    final dy = v1.y - v2.y;
    return math.sqrt(dx * dx + dy * dy);
  }

  /// Calculate square distance between two vectors — [Vector2DistanceSqr]
  static double DistanceSqr(Vector2 v1, Vector2 v2) {
    final dx = v1.x - v2.x;
    final dy = v1.y - v2.y;
    return dx * dx + dy * dy;
  }

  /// Calculate the signed angle from this to [other], relative to origin — [Vector2Angle]
  static double Angle(Vector2 v1, Vector2 v2) {
    final dot = v1.x * v2.x + v1.y * v2.y;
    final det = v1.x * v2.y - v1.y * v2.x;
    return math.atan2(det, dot);
  }

  /// Calculate angle defined by a two vectors line (parameters must be normalized) — [Vector2LineAngle]
  static double LineAngle(Vector2 start, Vector2 end) {
    return -math.atan2(end.y - start.y, end.x - start.x);
  }

  /// Normalize provided vector — [Vector2Normalize]
  void Normalize() {
    final len = Length();
    if (len > 0) {
      final ilen = 1.0 / len;
      x *= ilen;
      y *= ilen;
    }

    x = 0.0;
    y = 0.0;
  }

  /// Transforms a Vector2 by a given Matrix — [Vector2Transform]
  factory Vector2.Transform(Vector2 v1, Matrix mat) {
    final z = 0.0;
    return Vector2(
      mat.m0 * v1.x + mat.m4 * v1.y + mat.m8 * z + mat.m12,
      mat.m1 * v1.x + mat.m5 * v1.y + mat.m9 * z + mat.m13,
    );
  }

  /// Calculate linear interpolation between two vectors — [Vector2Lerp]
  factory Vector2.Lerp(Vector2 v1, Vector2 v2, double amount) {
    return Vector2(
      v1.x + amount * (v2.x - v1.x),
      v1.y + amount * (v2.y - v1.y),
    );
  }

  /// Calculate reflected vector to normal — [Vector2Reflect]
  factory Vector2.Reflect(Vector2 v, Vector2 normal) {
    final dot = v.x * normal.x + v.y * normal.y;
    return Vector2(
      v.x - (2.0 * normal.x) * dot,
      v.y - (2.0 * normal.y) * dot,
    );
  }

  /// Get min value for each pair of components — [Vector2Min]
  factory Vector2.Min(Vector2 v1, Vector2 v2) =>
      Vector2(math.min(v1.x, v2.x), math.min(v1.y, v2.y));

  /// Get max value for each pair of components — [Vector2Max]
  factory Vector2.Max(Vector2 v1, Vector2 v2) =>
      Vector2(math.max(v1.x, v2.x), math.max(v1.y, v2.y));

  /// Rotate vector by angle — [Vector2Rotate]
  factory Vector2.Rotate(Vector2 v, double angle) {
    final cosRes = math.cos(angle);
    final sinRes = math.sin(angle);
    return Vector2(
      v.x * cosRes - v.y * sinRes,
      v.x * sinRes + v.y * cosRes,
    );
  }

  /// Move vector towards target — [Vector2MoveTowards]
  factory Vector2.MoveTowards(Vector2 v, Vector2 target, double maxDistance) {
    final dx = target.x - v.x;
    final dy = target.y - v.y;
    final value = dx * dx + dy * dy;

    if (value == 0 ||
        (maxDistance >= 0 && value <= maxDistance * maxDistance)) {
      return Vector2(target.x, target.y);
    }

    final dist = math.sqrt(value);
    return Vector2(
      v.x + dx / dist * maxDistance,
      v.y + dy / dist * maxDistance,
    );
  }

  /// Invert the given vector — [Vector2Invert]
  void Invert() {
    x = 1.0 / x;
    y = 1.0 / y;
  }

  /// Clamp the components of the vector between min and max — [Vector2Clamp]
  factory Vector2.Clamp(Vector2 v, Vector2 min, Vector2 max) {
    return Vector2(
      math.min(max.x, math.max(min.x, v.x)),
      math.min(max.y, math.max(min.y, v.y)),
    );
  }

  /// Clamp the magnitude of the vector between two min and max values — [Vector2ClampValue]
  factory Vector2.ClampValue(Vector2 v, double min, double max) {
    var length = v.x * v.x + v.y * v.y;
    if (length > 0.0) {
      length = math.sqrt(length);
      var scale = 1.0;
      if (length < min) {
        scale = min / length;
      } else if (length > max) {
        scale = max / length;
      }
      return Vector2(v.x * scale, v.y * scale);
    }
    return Vector2(v.x, v.y);
  }

  /// Compute the direction of a refracted ray — [Vector2Refract]
  /// [v] normalized incoming ray, [n] normalized normal, [r] ratio of refractive indices
  factory Vector2.Refract(Vector2 v, Vector2 n, double r) {
    final dot = v.x * n.x + v.y * n.y;
    var d = 1.0 - r * r * (1.0 - dot * dot);

    if (d >= 0.0) {
      d = math.sqrt(d);
      return Vector2(
        r * v.x - (r * dot + d) * n.x,
        r * v.y - (r * dot + d) * n.y,
      );
    }
    return Vector2.Zero();
  }

  /// Debug/utility
  @override
  String toString() => '${x.toStringAsFixed(3)}, ${y.toStringAsFixed(3)}';
}
