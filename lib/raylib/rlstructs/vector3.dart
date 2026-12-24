// dart format off
part of '../rlstructs.dart';

/// Vector3, 3 components
final class Vector3 extends Struct {
	@Float() external double x; // Vector x component
	@Float() external double y; // Vector y component
	@Float() external double z; // Vector z component

	factory Vector3([num x = 0.0, num y = 0.0, num z = 0.0]) {
		return Struct.create<Vector3>()
			..x = x.toDouble()
			..y = y.toDouble()
			..z = z.toDouble();
	}

  factory Vector3.Zero() => Vector3(0.0, 0.0, 0.0);

  factory Vector3.One() => Vector3(1.0, 1.0, 1.0);

  // ========================================== Operators ==========================================
  
  /// Add two vectors
  Vector3 operator +(Vector3 other) =>
      Vector3(x + other.x, y + other.y, z + other.z);

  /// Subtract two vectors
  Vector3 operator -(Vector3 other) =>
      Vector3(x - other.x, y - other.y, z - other.z);

  /// Negate provided vector (invert direction)
  Vector3 operator -() => Vector3(-x, -y, -z);

  /// Multiply vector by vector
  Vector3 operator *(Vector3 other) =>
      Vector3(x * other.x, y * other.y, z * other.z);

  /// Divide vector by vector
  Vector3 operator /(Vector3 other) =>
      Vector3(x / other.x, y / other.y, z / other.z);

  @override
  int get hashCode => Object.hash(x, y, z);

  /// Check whether two given vectors are equal within a margin
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (other is! Vector3) return false;
    return (x - other.x).abs() <=
            EPSILON * math.max(1.0, math.max(x.abs(), other.x.abs())) &&
        (y - other.y).abs() <=
            EPSILON * math.max(1.0, math.max(y.abs(), other.y.abs())) &&
        (z - other.z).abs() <=
            EPSILON * math.max(1.0, math.max(z.abs(), other.z.abs()));
  }

  // =========================================== Methods ===========================================

  /// Add vector and float value
  static Vector3 AddValue(Vector3 v, double add)
    => Vector3 (
      v.x + add,
      v.y + add,
      v.z + add
    );

  /// Subtract vector by float value
  static Vector3 SubtractValue(Vector3 v, double sub)
    => Vector3 (
      v.x - sub,
      v.y - sub,
      v.z - sub
    );

  /// Multiply vector by scalar
  static Vector3 Scale(Vector3 v, double scale)
    => Vector3 (
      v.x * scale,
      v.y * scale,
      v.z * scale
    );

  /// Normalize provided vector
  Vector3 Normalize() {
    final len = math.sqrt(x * x + y * y + z * z);
    if (len != 0.0) {
      final ilen = 1.0 / len;
      return Vector3(x * ilen, y * ilen, z * ilen);
    }
    return Vector3(x, y, z);
  }

  /// Calculate two vectors cross product
  static Vector3 CrossProduct(Vector3 v1, Vector3 v2) => Vector3(
    v1.y * v2.z - v1.z * v2.y,
    v1.z * v2.x - v1.x * v2.z,
    v1.x * v2.y - v1.y * v2.x,
  );

  /// Calculate vector length
  double Length() => math.sqrt(x * x + y * y + z * z);

  /// Calculate vector square length
  double LengthSqr() => (x * x + y * y + z * z);

  /// Calculate one vector perpendicular vector
  Vector3 Perpendicular() {
    var min = x.abs();
    var cardinalAxis = Vector3(1.0, 0.0, 0.0);

    if (y.abs() < min) {
      min = y.abs();
      cardinalAxis = Vector3(0.0, 1.0, 0.0);
    }

    if (z.abs() < min) {
      cardinalAxis = Vector3(0.0, 0.0, 1.0);
    }

    /// Cross product between vectors
    return Vector3(
      y * cardinalAxis.z - z * cardinalAxis.y,
      z * cardinalAxis.x - x * cardinalAxis.z,
      x * cardinalAxis.y - y * cardinalAxis.x,
    );
  }

  /// Calculate two vectors dot product
  static double DotProduct(Vector3 v1, Vector3 v2) => v1.x * v2.x + v1.y * v2.y + v1.z * v2.z;

  /// Calculate distance between two vectors
  static double Distance(Vector3 v1, Vector3 v2) {
    final dx = v2.x - v1.x;
    final dy = v2.y - v1.y;
    final dz = v2.z - v1.z;
    return math.sqrt(dx * dx + dy * dy + dz * dz);
  }

  /// Calculate square distance between two vectors
  static double DistanceSqr(Vector3 v1, Vector3 v2) {
    final dx = v2.x - v1.x;
    final dy = v2.y - v1.y;
    final dz = v2.z - v1.z;
    return dx * dx + dy * dy + dz * dz;
  }

  /// Calculate angle between two vectors
  double Angle(Vector3 other) {
    final cross = Vector3(
      y * other.z - z * other.y,
      z * other.x - x * other.z,
      x * other.y - y * other.x,
    );
    final len = math.sqrt(
      cross.x * cross.x + cross.y * cross.y + cross.z * cross.z,
    );
    final dot = x * other.x + y * other.y + z * other.z;
    return math.atan2(len, dot);
  }

  /// Calculate the projection of the vector v1 on to v2
  factory Vector3.Project(Vector3 v1, Vector3 v2) {
    final v1dv2 = v1.x * v2.x + v1.y * v2.y + v1.z * v2.z;
    final v2dv2 = v2.x * v2.x + v2.y * v2.y + v2.z * v2.z;
    final mag = v1dv2 / v2dv2;
    return Vector3(v2.x * mag, v2.y * mag, v2.z * mag);
  }

  /// Calculate the rejection of the vector v1 on to v2
  factory Vector3.Reject(Vector3 v1, Vector3 v2) {
    final v1dv2 = v1.x * v2.x + v1.y * v2.y + v1.z * v2.z;
    final v2dv2 = v2.x * v2.x + v2.y * v2.y + v2.z * v2.z;
    final mag = v1dv2 / v2dv2;
    return Vector3(
      v1.x - (v2.x * mag),
      v1.y - (v2.y * mag),
      v1.z - (v2.z * mag),
    );
  }

  /// Orthonormalize provided vectors
  /// 
  /// Makes vectors normalized and orthogonal to each other
  /// 
  /// Gram-Schmidt function implementation
  static ({Vector3 v1, Vector3 v2}) OrthoNormalize(Vector3 v1, Vector3 v2) {
    double length = 0.0;
    double ilength = 0.0;

    // Vector3Normalize(v1);
    Vector3 v = v1;
    length = math.sqrt(v.x*v.x + v.y*v.y + v.z*v.z);
    if (length == 0.0) length = 1.0;
    ilength = 1.0/length;
    v1.x *= ilength;
    v1.y *= ilength;
    v1.z *= ilength;

    // Vector3CrossProduct(*v1, *v2)
    Vector3 vn1 = Vector3(
      v1.y*v2.z - v1.z*v2.y,
      v1.z*v2.x - v1.x*v2.z,
      v1.x*v2.y - v1.y*v2.x
    );

    // Vector3Normalize(vn1);
    v = vn1;
    length = math.sqrt(v.x*v.x + v.y*v.y + v.z*v.z);
    if (length == 0.0) length = 1.0;
    ilength = 1.0/length;
    vn1.x *= ilength;
    vn1.y *= ilength;
    vn1.z *= ilength;

    // Vector3CrossProduct(vn1, *v1)
    Vector3 vn2 = Vector3(
      vn1.y*v1.z - vn1.z*v1.y,
      vn1.z*v1.x - vn1.x*v1.z,
      vn1.x*v1.y - vn1.y*v1.x
    );

    v2 = vn2;

    return (v1: v1, v2: v2);
  }

  /// Transforms a Vector3 by a given Matrix
  void Transform(Matrix mat) {
    double x = this.x;
    double y = this.y;
    double z = this.z;

    this.x = mat.m0*x + mat.m4*y + mat.m8*z + mat.m12;
    this.y = mat.m1*x + mat.m5*y + mat.m9*z + mat.m13;
    this.z = mat.m2*x + mat.m6*y + mat.m10*z + mat.m14;
  }

  /// Transform a vector by quaternion rotation
  void RotateByQuaternion(Quaternion q) {
    Vector3 result = Vector3.Zero();

    result.x = this.x*(q.x*q.x + q.w*q.w - q.y*q.y - q.z*q.z) + this.y*(2*q.x*q.y - 2*q.w*q.z) + this.z*(2*q.x*q.z + 2*q.w*q.y);
    result.y = this.x*(2*q.w*q.z + 2*q.x*q.y) + this.y*(q.w*q.w - q.x*q.x + q.y*q.y - q.z*q.z) + this.z*(-2*q.w*q.x + 2*q.y*q.z);
    result.z = this.x*(-2*q.w*q.y + 2*q.x*q.z) + this.y*(2*q.w*q.x + 2*q.y*q.z)+ this.z*(q.w*q.w - q.x*q.x - q.y*q.y + q.z*q.z);

    this.x = x;
    this.y = y;
    this.z = z;
  }

  void RotateByAxisAngle(Vector3 axis, double angle) {
    // Using Euler-Rodrigues Formula
    // Ref.: https://en.wikipedia.org/w/index.php?title=Euler%E2%80%93Rodrigues_formula

    double resultX = this.x;
    double resultY = this.y;
    double resultZ = this.z;

    double axisX = axis.x;
    double axisY = axis.y;
    double axisZ = axis.z;

    // Vector3Normalize(axis);
    double length = math.sqrt(axisX*axisX + axisY*axisY + axisZ*axisZ);
    if (length == 0.0) length = 1.0;
    double ilength = 1.0/length;
    axisX *= ilength;
    axisY *= ilength;
    axisZ *= ilength;

    angle /= 2.0;
    double a = math.sin(angle);
    double b = axisX*a;
    double c = axisY*a;
    double d = axisZ*a;
    a = math.cos(angle);
    Vector3 w = Vector3(b, c, d);

    // Vector3CrossProduct(w, v)
    Vector3 wv = Vector3(w.y*this.z - w.z*this.y, w.z*this.x - w.x*this.z, w.x*this.y - w.y*this.x);

    // Vector3CrossProduct(w, wv)
    Vector3 wwv = Vector3(w.y*wv.z - w.z*wv.y, w.z*wv.x - w.x*wv.z, w.x*wv.y - w.y*wv.x);

    // Vector3Scale(wv, 2*a)
    a *= 2;
    wv.x *= a;
    wv.y *= a;
    wv.z *= a;

    // Vector3Scale(wwv, 2)
    wwv.x *= 2;
    wwv.y *= 2;
    wwv.z *= 2;

    resultX += wv.x;
    resultY += wv.y;
    resultZ += wv.z;

    resultX += wwv.x;
    resultY += wwv.y;
    resultZ += wwv.z;

    this.x = resultX;
    this.y = resultY;
    this.z = resultZ;
  }

  /// Move Vector towards target
  factory Vector3.MoveTowards(Vector3 v, Vector3 target, double maxDistance) {
    final dx = target.x - v.x;
    final dy = target.y - v.y;
    final dz = target.z - v.z;
    final value = (dx * dx) + (dy * dy) + (dz * dz);

    if (value == 0 ||
        (maxDistance >= 0 && value <= maxDistance * maxDistance)) {
      return Vector3(target.x, target.y, target.z);
    }

    final dist = math.sqrt(value);
    return Vector3(
      v.x + dx / dist * maxDistance,
      v.y + dy / dist * maxDistance,
      v.z + dz / dist * maxDistance,
    );
  }

  /// Calculate linear interpolation between two vectors
  factory Vector3.Lerp(Vector3 v1, Vector3 v2, double amount) => Vector3(
    v1.x + amount * (v2.x - v1.x),
    v1.y + amount * (v2.y - v1.y),
    v1.z + amount * (v2.z - v1.z),
  );

  /// Calculate cubic hermite interpolation between two vectors and their tangents
  /// as described in the GLTF 2.0 specification: https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#interpolation-cubic
  factory Vector3.CubicHermite(Vector3 v1, Vector3 tangent1, Vector3 v2, Vector3 tangent2, double amount) {
    Vector3 result = Vector3.Zero();

    double amountPow2 = amount*amount;
    double amountPow3 = amount*amount*amount;

    result.x = (2*amountPow3 - 3*amountPow2 + 1)*v1.x + (amountPow3 - 2*amountPow2 + amount)*tangent1.x + (-2*amountPow3 + 3*amountPow2)*v2.x + (amountPow3 - amountPow2)*tangent2.x;
    result.y = (2*amountPow3 - 3*amountPow2 + 1)*v1.y + (amountPow3 - 2*amountPow2 + amount)*tangent1.y + (-2*amountPow3 + 3*amountPow2)*v2.y + (amountPow3 - amountPow2)*tangent2.y;
    result.z = (2*amountPow3 - 3*amountPow2 + 1)*v1.z + (amountPow3 - 2*amountPow2 + amount)*tangent1.z + (-2*amountPow3 + 3*amountPow2)*v2.z + (amountPow3 - amountPow2)*tangent2.z;

    return result;
  }

  /// Calculate reflected vector to normal
  Vector3 Reflect(Vector3 normal) {
    // I is the original vector
    // N is the normal of the incident plane
    // R = I - (2*N*(DotProduct[I, N]))
    final dotProduct = x * normal.x + y * normal.y + z * normal.z;
    return Vector3(
      x - (2.0 * normal.x) * dotProduct,
      y - (2.0 * normal.y) * dotProduct,
      z - (2.0 * normal.z) * dotProduct,
    );
  }

  /// Get min value for each pair of components
  Vector3 Min(Vector3 other) =>
      Vector3(math.min(x, other.x), math.min(y, other.y), math.min(z, other.z));

  /// Get max value for each pair of components
  Vector3 Max(Vector3 other) =>
      Vector3(math.max(x, other.x), math.max(y, other.y), math.max(z, other.z));

  /// Compute barycenter coordinates (u, v, w) for point p with respect to triangle (a, b, c)
  /// 
  /// NOTE: Assumes P is on the plane of the triangle
  factory Vector3.Barycenter(Vector3 p, Vector3 a, Vector3 b, Vector3 c) {
    Vector3 result = Vector3.Zero();

    Vector3 v0 = Vector3(b.x - a.x, b.y - a.y, b.z - a.z);   // Vector3Subtract(b, a)
    Vector3 v1 = Vector3(c.x - a.x, c.y - a.y, c.z - a.z);   // Vector3Subtract(c, a)
    Vector3 v2 = Vector3(p.x - a.x, p.y - a.y, p.z - a.z);   // Vector3Subtract(p, a)
    double d00 = (v0.x*v0.x + v0.y*v0.y + v0.z*v0.z);    // Vector3DotProduct(v0, v0)
    double d01 = (v0.x*v1.x + v0.y*v1.y + v0.z*v1.z);    // Vector3DotProduct(v0, v1)
    double d11 = (v1.x*v1.x + v1.y*v1.y + v1.z*v1.z);    // Vector3DotProduct(v1, v1)
    double d20 = (v2.x*v0.x + v2.y*v0.y + v2.z*v0.z);    // Vector3DotProduct(v2, v0)
    double d21 = (v2.x*v1.x + v2.y*v1.y + v2.z*v1.z);    // Vector3DotProduct(v2, v1)

    double denom = d00*d11 - d01*d01;

    result.y = (d11*d20 - d01*d21)/denom;
    result.z = (d00*d21 - d01*d20)/denom;
    result.x = 1.0 - (result.z + result.y);

    return result;
  }

  /// Projects a Vector3 from screen space into object space
  ///
  /// NOTE: Self-contained function, no other raymath functions are called
  factory Vector3.Unproject(Vector3 source, Matrix projection, Matrix view) {
    Vector3 result = Vector3.Zero();

    // Calculate unprojected matrix (multiply view matrix by projection matrix) and invert it
    Matrix matViewProj = Matrix(     // MatrixMultiply(view, projection);
        view.m0*projection.m0 + view.m1*projection.m4 + view.m2*projection.m8 + view.m3*projection.m12,
        view.m0*projection.m1 + view.m1*projection.m5 + view.m2*projection.m9 + view.m3*projection.m13,
        view.m0*projection.m2 + view.m1*projection.m6 + view.m2*projection.m10 + view.m3*projection.m14,
        view.m0*projection.m3 + view.m1*projection.m7 + view.m2*projection.m11 + view.m3*projection.m15,
        view.m4*projection.m0 + view.m5*projection.m4 + view.m6*projection.m8 + view.m7*projection.m12,
        view.m4*projection.m1 + view.m5*projection.m5 + view.m6*projection.m9 + view.m7*projection.m13,
        view.m4*projection.m2 + view.m5*projection.m6 + view.m6*projection.m10 + view.m7*projection.m14,
        view.m4*projection.m3 + view.m5*projection.m7 + view.m6*projection.m11 + view.m7*projection.m15,
        view.m8*projection.m0 + view.m9*projection.m4 + view.m10*projection.m8 + view.m11*projection.m12,
        view.m8*projection.m1 + view.m9*projection.m5 + view.m10*projection.m9 + view.m11*projection.m13,
        view.m8*projection.m2 + view.m9*projection.m6 + view.m10*projection.m10 + view.m11*projection.m14,
        view.m8*projection.m3 + view.m9*projection.m7 + view.m10*projection.m11 + view.m11*projection.m15,
        view.m12*projection.m0 + view.m13*projection.m4 + view.m14*projection.m8 + view.m15*projection.m12,
        view.m12*projection.m1 + view.m13*projection.m5 + view.m14*projection.m9 + view.m15*projection.m13,
        view.m12*projection.m2 + view.m13*projection.m6 + view.m14*projection.m10 + view.m15*projection.m14,
        view.m12*projection.m3 + view.m13*projection.m7 + view.m14*projection.m11 + view.m15*projection.m15 );

    // Calculate inverted matrix -> MatrixInvert(matViewProj);
    // Cache the matrix values (speed optimization)
    double a00 = matViewProj.m0, a01 = matViewProj.m1, a02 = matViewProj.m2, a03 = matViewProj.m3;
    double a10 = matViewProj.m4, a11 = matViewProj.m5, a12 = matViewProj.m6, a13 = matViewProj.m7;
    double a20 = matViewProj.m8, a21 = matViewProj.m9, a22 = matViewProj.m10, a23 = matViewProj.m11;
    double a30 = matViewProj.m12, a31 = matViewProj.m13, a32 = matViewProj.m14, a33 = matViewProj.m15;

    double b00 = a00*a11 - a01*a10;
    double b01 = a00*a12 - a02*a10;
    double b02 = a00*a13 - a03*a10;
    double b03 = a01*a12 - a02*a11;
    double b04 = a01*a13 - a03*a11;
    double b05 = a02*a13 - a03*a12;
    double b06 = a20*a31 - a21*a30;
    double b07 = a20*a32 - a22*a30;
    double b08 = a20*a33 - a23*a30;
    double b09 = a21*a32 - a22*a31;
    double b10 = a21*a33 - a23*a31;
    double b11 = a22*a33 - a23*a32;

    // Calculate the invert determinant (inlined to avoid double-caching)
    double invDet = 1.0/(b00*b11 - b01*b10 + b02*b09 + b03*b08 - b04*b07 + b05*b06);

    Matrix matViewProjInv = Matrix(
        (a11*b11 - a12*b10 + a13*b09)*invDet,
        (-a01*b11 + a02*b10 - a03*b09)*invDet,
        (a31*b05 - a32*b04 + a33*b03)*invDet,
        (-a21*b05 + a22*b04 - a23*b03)*invDet,
        (-a10*b11 + a12*b08 - a13*b07)*invDet,
        (a00*b11 - a02*b08 + a03*b07)*invDet,
        (-a30*b05 + a32*b02 - a33*b01)*invDet,
        (a20*b05 - a22*b02 + a23*b01)*invDet,
        (a10*b10 - a11*b08 + a13*b06)*invDet,
        (-a00*b10 + a01*b08 - a03*b06)*invDet,
        (a30*b04 - a31*b02 + a33*b00)*invDet,
        (-a20*b04 + a21*b02 - a23*b00)*invDet,
        (-a10*b09 + a11*b07 - a12*b06)*invDet,
        (a00*b09 - a01*b07 + a02*b06)*invDet,
        (-a30*b03 + a31*b01 - a32*b00)*invDet,
        (a20*b03 - a21*b01 + a22*b00)*invDet );

    // Create quaternion from source point
    Quaternion quat = Quaternion(source.x, source.y, source.z, 1.0);

    // Multiply quat point by unprojected matrix
    Quaternion qtransformed = Quaternion(     // QuaternionTransform(quat, matViewProjInv)
        matViewProjInv.m0*quat.x + matViewProjInv.m4*quat.y + matViewProjInv.m8*quat.z + matViewProjInv.m12*quat.w,
        matViewProjInv.m1*quat.x + matViewProjInv.m5*quat.y + matViewProjInv.m9*quat.z + matViewProjInv.m13*quat.w,
        matViewProjInv.m2*quat.x + matViewProjInv.m6*quat.y + matViewProjInv.m10*quat.z + matViewProjInv.m14*quat.w,
        matViewProjInv.m3*quat.x + matViewProjInv.m7*quat.y + matViewProjInv.m11*quat.z + matViewProjInv.m15*quat.w );

    // Normalized world points in vectors
    result.x = qtransformed.x/qtransformed.w;
    result.y = qtransformed.y/qtransformed.w;
    result.z = qtransformed.z/qtransformed.w;

    return result;
  }

  /// Invert the given vector
  void Invert() {
    x = 1.0 / x;
    y = 1.0 / y;
    z = 1.0 / z;
  }

  /// Clamp the components of the vector between
  /// 
  /// min and max values specified by the given vectors
  void Clamp(Vector3 min, Vector3 max) {
    x = math.min(max.x, math.max(min.x, x));
    y = math.min(max.y, math.max(min.y, y));
    z = math.min(max.z, math.max(min.z, z));
  }

  /// Clamp the magnitude of the vector between two values
  void ClampValue(double min, double max) {
    var len = (x * x) + (y * y) + (z * z);
    if (len > 0.0) {
      len = math.sqrt(len);
      var scale = 1.0;

      if (len < min)
        scale = min / len;
      else if (len > max)
        scale = max / len;

      x *= scale;
      y *= scale;
      z *= scale;
    }
  }

  /// Compute the direction of a refracted ray
  /// v: normalized direction of the incoming ray
  /// n: normalized normal vector of the interface of two optical media
  /// r: ratio of the refractive index of the medium from where the ray comes
  /// to the refractive index of the medium on the other side of the surface
  factory Vector3.Refract(Vector3 v, Vector3 n, double r) {
    final dot = v.x * n.x + v.y * n.y + v.z * n.z;
    var d = 1.0 - r * r * (1.0 - dot * dot);

    if (d >= 0.0) {
      d = math.sqrt(d);
      return Vector3(
        r * v.x - (r * dot + d) * n.x,
        r * v.y - (r * dot + d) * n.y,
        r * v.z - (r * dot + d) * n.z,
      );
    }

    return Vector3.Zero();
  }

  @override
  String toString() => '${x.toStringAsFixed(3)}, ${y.toStringAsFixed(3)}, ${z.toStringAsFixed(3)}';
}
