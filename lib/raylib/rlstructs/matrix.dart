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

  factory Matrix.Identity() => Matrix(
    1.0, 0.0, 0.0, 0.0,
    0.0, 1.0, 0.0, 0.0,
    0.0, 0.0, 1.0, 0.0,
    0.0, 0.0, 0.0, 1.0,
  );
  
  /// Compose a transformation matrix from rotational, translational and scaling components
  factory Matrix.Compose(Vector3 translation, Quaternion rotation, Vector3 scale) {
    // Initialize vectors
    Vector3 right = Vector3(1.0, 0.0, 0.0);
    Vector3 up = Vector3(0.0, 1.0, 0.0);
    Vector3 forward = Vector3(0.0, 0.0, 1.0);

    // Scale vectors
    right.x *= scale.x;
    right.y *= scale.x;
    right.z *= scale.x;

    up.x *= scale.y;
    up.y *= scale.y;
    up.z *= scale.y;

    forward.x *= scale.z;
    forward.y *= scale.z;
    forward.z *= scale.z;

    // Rotate vectors
    // NOTE: A copy of each vector is required, every rotated component depends on all original components
    Vector3 temp = right;
    //right = Vector3RotateByQuaternion(right, rotation);
    right.x = temp.x*(rotation.x*rotation.x + rotation.w*rotation.w - rotation.y*rotation.y - rotation.z*rotation.z) + temp.y*(2*rotation.x*rotation.y - 2*rotation.w*rotation.z) + temp.z*(2*rotation.x*rotation.z + 2*rotation.w*rotation.y);
    right.y = temp.x*(2*rotation.w*rotation.z + 2*rotation.x*rotation.y) + temp.y*(rotation.w*rotation.w - rotation.x*rotation.x + rotation.y*rotation.y - rotation.z*rotation.z) + temp.z*(-2*rotation.w*rotation.x + 2*rotation.y*rotation.z);
    right.z = temp.x*(-2*rotation.w*rotation.y + 2*rotation.x*rotation.z) + temp.y*(2*rotation.w*rotation.x + 2*rotation.y*rotation.z)+ temp.z*(rotation.w*rotation.w - rotation.x*rotation.x - rotation.y*rotation.y + rotation.z*rotation.z);

    temp = up;
    //up = Vector3RotateByQuaternion(up, rotation);
    up.x = temp.x*(rotation.x*rotation.x + rotation.w*rotation.w -  rotation.y*rotation.y - rotation.z*rotation.z) + temp.y*(2*rotation.x*rotation.y - 2*rotation.w*rotation.z) + temp.z*(2*rotation.x*rotation.z + 2*rotation.w*rotation.y);
    up.y = temp.x*(2*rotation.w*rotation.z + 2*rotation.x*rotation.y) + temp.y*(rotation.w*rotation.w - rotation.x*rotation.x + rotation.y*rotation.y - rotation.z*rotation.z) + temp.z*(-2*rotation.w*rotation.x + 2*rotation.y*rotation.z);
    up.z = temp.x*(-2*rotation.w*rotation.y + 2*rotation.x*rotation.z) + temp.y*(2*rotation.w*rotation.x + 2*rotation.y*rotation.z)+ temp.z*(rotation.w*rotation.w - rotation.x*rotation.x - rotation.y*rotation.y + rotation.z*rotation.z);

    temp = forward;
    //forward = Vector3RotateByQuaternion(forward, rotation);
    forward.x = temp.x*(rotation.x*rotation.x + rotation.w*rotation.w -  rotation.y*rotation.y - rotation.z*rotation.z) + temp.y*(2*rotation.x*rotation.y - 2*rotation.w*rotation.z) + temp.z*(2*rotation.x*rotation.z + 2*rotation.w*rotation.y);
    forward.y = temp.x*(2*rotation.w*rotation.z + 2*rotation.x*rotation.y) + temp.y*(rotation.w*rotation.w - rotation.x*rotation.x + rotation.y*rotation.y - rotation.z*rotation.z) + temp.z*(-2*rotation.w*rotation.x + 2*rotation.y*rotation.z);
    forward.z = temp.x*(-2*rotation.w*rotation.y + 2*rotation.x*rotation.z) + temp.y*(2*rotation.w*rotation.x + 2*rotation.y*rotation.z)+ temp.z*(rotation.w*rotation.w - rotation.x*rotation.x - rotation.y*rotation.y + rotation.z*rotation.z);

    // Set result matrix output
    Matrix result = Matrix(
      right.x, up.x, forward.x, translation.x,
      right.y, up.y, forward.y, translation.y,
      right.z, up.z, forward.z, translation.z,
      0.0, 0.0, 0.0, 1.0
    );

    return result;
  }

  // ========================================== Operators ==========================================

  /// Add two matrices
  Matrix operator +(Matrix right) => Matrix(
        m0 + right.m0,   m1 + right.m1,   m2 + right.m2,   m3 + right.m3,
        m4 + right.m4,   m5 + right.m5,   m6 + right.m6,   m7 + right.m7,
        m8 + right.m8,   m9 + right.m9,   m10 + right.m10, m11 + right.m11,
        m12 + right.m12, m13 + right.m13, m14 + right.m14, m15 + right.m15,
      );

  /// Subtract two matrices (left - right)
  Matrix operator -(Matrix right) => Matrix(
        m0 - right.m0,   m1 - right.m1,   m2 - right.m2,   m3 - right.m3,
        m4 - right.m4,   m5 - right.m5,   m6 - right.m6,   m7 - right.m7,
        m8 - right.m8,   m9 - right.m9,   m10 - right.m10, m11 - right.m11,
        m12 - right.m12, m13 - right.m13, m14 - right.m14, m15 - right.m15,
      );

  /// Get two matrix multiplication
  /// 
  /// NOTE: When multiplying matrices... the order matters!
  Matrix operator *(Matrix right) {
    final result = Matrix();

    result.m0 = this.m0*right.m0 + this.m1*right.m4 + this.m2*right.m8 + this.m3*right.m12;
    result.m1 = this.m0*right.m1 + this.m1*right.m5 + this.m2*right.m9 + this.m3*right.m13;
    result.m2 = this.m0*right.m2 + this.m1*right.m6 + this.m2*right.m10 + this.m3*right.m14;
    result.m3 = this.m0*right.m3 + this.m1*right.m7 + this.m2*right.m11 + this.m3*right.m15;
    result.m4 = this.m4*right.m0 + this.m5*right.m4 + this.m6*right.m8 + this.m7*right.m12;
    result.m5 = this.m4*right.m1 + this.m5*right.m5 + this.m6*right.m9 + this.m7*right.m13;
    result.m6 = this.m4*right.m2 + this.m5*right.m6 + this.m6*right.m10 + this.m7*right.m14;
    result.m7 = this.m4*right.m3 + this.m5*right.m7 + this.m6*right.m11 + this.m7*right.m15;
    result.m8 = this.m8*right.m0 + this.m9*right.m4 + this.m10*right.m8 + this.m11*right.m12;
    result.m9 = this.m8*right.m1 + this.m9*right.m5 + this.m10*right.m9 + this.m11*right.m13;
    result.m10 = this.m8*right.m2 + this.m9*right.m6 + this.m10*right.m10 + this.m11*right.m14;
    result.m11 = this.m8*right.m3 + this.m9*right.m7 + this.m10*right.m11 + this.m11*right.m15;
    result.m12 = this.m12*right.m0 + this.m13*right.m4 + this.m14*right.m8 + this.m15*right.m12;
    result.m13 = this.m12*right.m1 + this.m13*right.m5 + this.m14*right.m9 + this.m15*right.m13;
    result.m14 = this.m12*right.m2 + this.m13*right.m6 + this.m14*right.m10 + this.m15*right.m14;
    result.m15 = this.m12*right.m3 + this.m13*right.m7 + this.m14*right.m11 + this.m15*right.m15;

    return result;
  }

  // =========================================== Methods ===========================================

  ({Vector3 translation, Quaternion rotation, Vector3 scale}) Decompose() {
    var translation = Vector3.Zero();
    var rotation = Quaternion.Identity();
    var scale = Vector3.One();

    // Extract Translation
    translation.x = this.m12;
    translation.y = this.m13;
    translation.z = this.m14;

    // Matrix Columns - Rotation will be extracted into here
    List<Vector3> matColumns = [
      Vector3(this.m0, this.m1, this.m2),
      Vector3(this.m4, this.m5, this.m6),
      Vector3(this.m8, this.m9, this.m10)
    ];

    // Shear Parameters XY, XZ, and YZ (extract and ignored)
    List<double> shear = [0.0, 0.0, 0.0];

    // Normalized Scale Parameters
    Vector3 scl = Vector3.Zero();

    // Max-Normalizing helps numerical stability
    double stabilizer = EPSILON;

    for (int i = 0; i < 3; i++) {
      stabilizer = math.max(stabilizer, (matColumns[i].x).abs());
      stabilizer = math.max(stabilizer, (matColumns[i].y).abs());
      stabilizer = math.max(stabilizer, (matColumns[i].z).abs());
    }

    matColumns[0] = Vector3.Scale(matColumns[0], 1.0/stabilizer);
    matColumns[1] = Vector3.Scale(matColumns[1], 1.0/stabilizer);
    matColumns[2] = Vector3.Scale(matColumns[2], 1.0/stabilizer);

    // X Scale
    scl.x = matColumns[0].Length();
    if (scl.x > EPSILON) matColumns[0] = Vector3.Scale(matColumns[0], 1.0/scl.x);

    // Compute XY shear and make col2 orthogonal
    shear[0] = Vector3.DotProduct(matColumns[0], matColumns[1]);
    matColumns[1] = (matColumns[1] - Vector3.Scale(matColumns[0], shear[0]));

    // Y Scale
    scl.y = matColumns[1].Length();
    if (scl.y > EPSILON){
      matColumns[1] = Vector3.Scale(matColumns[1], 1.0/scl.y);
      shear[0] /= scl.y; // Correct XY shear
    }

    // Compute XZ and YZ shears and make col3 orthogonal
    shear[1] = Vector3.DotProduct(matColumns[0], matColumns[2]);
    matColumns[2] = (matColumns[2] - Vector3.Scale(matColumns[0], shear[1]));
    shear[2] = Vector3.DotProduct(matColumns[1], matColumns[2]);
    matColumns[2] = (matColumns[2] - Vector3.Scale(matColumns[1], shear[2]));

    // Z Scale
    scl.z = matColumns[2].Length();
    if (scl.z > EPSILON) {
      matColumns[2] = Vector3.Scale(matColumns[2], 1.0/scl.z);
      shear[1] /= scl.z; // Correct XZ shear
      shear[2] /= scl.z; // Correct YZ shear
    }

    // matColumns are now orthonormal in O(3). Now ensure its in SO(3) by enforcing det = 1
    if (Vector3.DotProduct(matColumns[0], Vector3.CrossProduct(matColumns[1], matColumns[2])) < 0) {
      scl = -scl;
      matColumns[0] = -matColumns[0];
      matColumns[1] = -matColumns[1];
      matColumns[2] = -matColumns[2];
    }

    // Set Scale
    scale = Vector3.Scale(scl, stabilizer);

    // Extract Rotation
    Matrix rotationMatrix = Matrix(matColumns[0].x, matColumns[1].x, matColumns[2].x, 0,
                                   matColumns[0].y, matColumns[1].y, matColumns[2].y, 0,
                                   matColumns[0].z, matColumns[1].z, matColumns[2].z, 0,
                                   0              ,                0,              0, 1 );
    rotation = Quaternion.FromMatrix(rotationMatrix);

    return (translation: translation, rotation: rotation, scale: scale);
  }

  Matrix MultiplyValue(double value)
    => Matrix(
        this.m0*value, this.m4*value, this.m8*value, this.m12*value,
        this.m1*value, this.m5*value, this.m9*value, this.m13*value,
        this.m2*value, this.m6*value, this.m10*value, this.m14*value,
        this.m3*value, this.m7*value, this.m11*value, this.m15*value
    );

  /// Compute matrix determinant
  double Determinant() {
    // Using Laplace expansion (https://en.wikipedia.org/wiki/Laplace_expansion),
    // previous operation can be simplified to 40 multiplications, decreasing matrix
    // size from 4x4 to 2x2 using minors

    // Cache the matrix values (speed optimization)
    final m0 =  this.m0 , m1 = this.m1  , m2 = this.m2  , m3 = this.m3;
    final m4 =  this.m4 , m5 = this.m5  , m6 = this.m6  , m7 = this.m7;
    final m8 =  this.m8 , m9 = this.m9  , m10 = this.m10, m11 = this.m11;
    final m12 = this.m12, m13 = this.m13, m14 = this.m14, m15 = this.m15;

    return (m0*((m5*(m10*m15 - m11*m14) - m9*(m6*m15 - m7*m14) + m13*(m6*m11 - m7*m10))) -
        m4*((m1*(m10*m15 - m11*m14) - m9*(m2*m15 - m3*m14) + m13*(m2*m11 - m3*m10))) +
        m8*((m1*(m6*m15 - m7*m14) - m5*(m2*m15 - m3*m14) + m13*(m2*m7 - m3*m6))) -
        m12*((m1*(m6*m11 - m7*m10) - m5*(m2*m11 - m3*m10) + m9*(m2*m7 - m3*m6))));
  }

  /// Get the trace of the matrix (sum of the values along the diagonal)
  double Trace() => m0 + m5 + m10 + m15;

  /// Transposes provided matrix
  factory Matrix.Transpose(Matrix mat){
    final result = Matrix.Identity();

    result.m0 = mat.m0;
    result.m1 = mat.m4;
    result.m2 = mat.m8;
    result.m3 = mat.m12;
    result.m4 = mat.m1;
    result.m5 = mat.m5;
    result.m6 = mat.m9;
    result.m7 = mat.m13;
    result.m8 = mat.m2;
    result.m9 = mat.m6;
    result.m10 = mat.m10;
    result.m11 = mat.m14;
    result.m12 = mat.m3;
    result.m13 = mat.m7;
    result.m14 = mat.m11;
    result.m15 = mat.m15;

    return result;
  }

  /// Invert provided matrix
  factory Matrix.Invert(Matrix mat) {
    final result = Matrix.Identity();

    // Cache the matrix values (speed optimization)
    final a00 = mat.m0, a01 = mat.m1, a02 = mat.m2, a03 = mat.m3;
    final a10 = mat.m4, a11 = mat.m5, a12 = mat.m6, a13 = mat.m7;
    final a20 = mat.m8, a21 = mat.m9, a22 = mat.m10, a23 = mat.m11;
    final a30 = mat.m12, a31 = mat.m13, a32 = mat.m14, a33 = mat.m15;

    final b00 = a00*a11 - a01*a10;
    final b01 = a00*a12 - a02*a10;
    final b02 = a00*a13 - a03*a10;
    final b03 = a01*a12 - a02*a11;
    final b04 = a01*a13 - a03*a11;
    final b05 = a02*a13 - a03*a12;
    final b06 = a20*a31 - a21*a30;
    final b07 = a20*a32 - a22*a30;
    final b08 = a20*a33 - a23*a30;
    final b09 = a21*a32 - a22*a31;
    final b10 = a21*a33 - a23*a31;
    final b11 = a22*a33 - a23*a32;

    // Calculate the invert determinant (inlined to avoid double-caching)
    final invDet = 1.0/(b00*b11 - b01*b10 + b02*b09 + b03*b08 - b04*b07 + b05*b06);

    result.m0 = (a11*b11 - a12*b10 + a13*b09)*invDet;
    result.m1 = (-a01*b11 + a02*b10 - a03*b09)*invDet;
    result.m2 = (a31*b05 - a32*b04 + a33*b03)*invDet;
    result.m3 = (-a21*b05 + a22*b04 - a23*b03)*invDet;
    result.m4 = (-a10*b11 + a12*b08 - a13*b07)*invDet;
    result.m5 = (a00*b11 - a02*b08 + a03*b07)*invDet;
    result.m6 = (-a30*b05 + a32*b02 - a33*b01)*invDet;
    result.m7 = (a20*b05 - a22*b02 + a23*b01)*invDet;
    result.m8 = (a10*b10 - a11*b08 + a13*b06)*invDet;
    result.m9 = (-a00*b10 + a01*b08 - a03*b06)*invDet;
    result.m10 = (a30*b04 - a31*b02 + a33*b00)*invDet;
    result.m11 = (-a20*b04 + a21*b02 - a23*b00)*invDet;
    result.m12 = (-a10*b09 + a11*b07 - a12*b06)*invDet;
    result.m13 = (a00*b09 - a01*b07 + a02*b06)*invDet;
    result.m14 = (-a30*b03 + a31*b01 - a32*b00)*invDet;
    result.m15 = (a20*b03 - a21*b01 + a22*b00)*invDet;

    return result;
  }

  /// Get translation matrix
  factory Matrix.Translate(double x, double y, double z) => Matrix(
        1.0, 0.0, 0.0, x,
        0.0, 1.0, 0.0, y,
        0.0, 0.0, 1.0, z,
        0.0, 0.0, 0.0, 1.0,
      );

  /// Create rotation matrix from axis and angle
  /// 
  /// NOTE: Angle should be provided in radians
  factory Matrix.Rotate(Vector3 axis, double angle) {
    final result = Matrix.Identity();

    double x = axis.x, y = axis.y, z = axis.z;

    double lengthSquared = x*x + y*y + z*z;

    if ((lengthSquared != 1.0) && (lengthSquared != 0.0))
    {
        double ilength = 1.0/math.sqrt(lengthSquared);
        x *= ilength;
        y *= ilength;
        z *= ilength;
    }

    double sinres = math.sin(angle);
    double cosres = math.cos(angle);
    double t = 1.0 - cosres;

    result.m0 = x*x*t + cosres;
    result.m1 = y*x*t + z*sinres;
    result.m2 = z*x*t - y*sinres;
    result.m3 = 0.0;

    result.m4 = x*y*t - z*sinres;
    result.m5 = y*y*t + cosres;
    result.m6 = z*y*t + x*sinres;
    result.m7 = 0.0;

    result.m8 = x*z*t + y*sinres;
    result.m9 = y*z*t - x*sinres;
    result.m10 = z*z*t + cosres;
    result.m11 = 0.0;

    result.m12 = 0.0;
    result.m13 = 0.0;
    result.m14 = 0.0;
    result.m15 = 1.0;

    return result;
  }

  /// Get x-rotation matrix
  /// NOTE: Angle must be provided in radians
  factory Matrix.RotateX(double angle) {
    final cosres = math.cos(angle);
    final sinres = math.sin(angle);

    return Matrix(
      1.0, 0.0, 0.0, 0.0,
      0.0, cosres, sinres, 0.0,
      0.0, -sinres, cosres, 0.0,
      0.0, 0.0, 0.0, 1.0,
    );
  }

  /// Get y-rotation matrix
  /// NOTE: Angle must be provided in radians
  factory Matrix.RotateY(double angle) {
    final cosres = math.cos(angle);
    final sinres = math.sin(angle);

    return Matrix(
      cosres, 0.0, -sinres, 0.0,
      0.0   , 1.0, 0.0    , 0.0,
      sinres, 0.0, cosres , 0.0,
      0.0   , 0.0, 0.0    , 1.0,
    );
  }

  /// Get z-rotation matrix
  /// NOTE: Angle must be provided in radians
  factory Matrix.RotateZ(double angle) {
    final cosres = math.cos(angle);
    final sinres = math.sin(angle);

    return Matrix(
      cosres, sinres, 0.0, 0.0,
      -sinres, cosres, 0.0, 0.0,
      0.0, 0.0, 1.0, 0.0,
      0.0, 0.0, 0.0, 1.0,
    );
  }

  /// Get xyz-rotation matrix
  /// NOTE: Angle must be provided in radians
  factory Matrix.RotateXYZ(Vector3 angle) {
    final cosz = math.cos(-angle.z);
    final sinz = math.sin(-angle.z);
    final cosy = math.cos(-angle.y);
    final siny = math.sin(-angle.y);
    final cosx = math.cos(-angle.x);
    final sinx = math.sin(-angle.x);

    final result = Matrix.Identity();

    result.m0 = cosz*cosy;
    result.m1 = (cosz*siny*sinx) - (sinz*cosx);
    result.m2 = (cosz*siny*cosx) + (sinz*sinx);

    result.m4 = sinz*cosy;
    result.m5 = (sinz*siny*sinx) + (cosz*cosx);
    result.m6 = (sinz*siny*cosx) - (cosz*sinx);

    result.m8 = -siny;
    result.m9 = cosy*sinx;
    result.m10= cosy*cosx;

    return result;
  }

  /// Get zyx-rotation matrix
  /// NOTE: Angle must be provided in radians
  factory Matrix.RotateZYX(Vector3 angle) {
    final cz = math.cos(angle.z);
    final sz = math.sin(angle.z);
    final cy = math.cos(angle.y);
    final sy = math.sin(angle.y);
    final cx = math.cos(angle.x);
    final sx = math.sin(angle.x);

    final result = Matrix.Identity();

    result.m0 = cz*cy;
    result.m4 = cz*sy*sx - cx*sz;
    result.m8 = sz*sx + cz*cx*sy;
    result.m12 = 0;

    result.m1 = cy*sz;
    result.m5 = cz*cx + sz*sy*sx;
    result.m9 = cx*sz*sy - cz*sx;
    result.m13 = 0;

    result.m2 = -sy;
    result.m6 = cy*sx;
    result.m10 = cy*cx;
    result.m14 = 0;

    result.m3 = 0;
    result.m7 = 0;
    result.m11 = 0;
    result.m15 = 1;

    return result;
  }

  /// Get scaling matrix
  factory Matrix.Scale(double x, double y, double z) => Matrix(
        x  , 0.0, 0.0, 0.0,
        0.0, y  , 0.0, 0.0,
        0.0, 0.0, z  , 0.0,
        0.0, 0.0, 0.0, 1.0,
      );

  /// Get perspective projection matrix
  factory Matrix.Frustum(
    double left,
    double right,
    double bottom,
    double top,
    double nearPlane,
    double farPlane,
  ) {
    final rl = right - left;
    final tb = top - bottom;
    final fn = farPlane - nearPlane;

    final result = Matrix.Identity();

    result.m0 = (nearPlane*2.0)/rl;
    result.m1 = 0.0;
    result.m2 = 0.0;
    result.m3 = 0.0;

    result.m4 = 0.0;
    result.m5 = (nearPlane*2.0)/tb;
    result.m6 = 0.0;
    result.m7 = 0.0;

    result.m8 = (right + left)/rl;
    result.m9 = (top + bottom)/tb;
    result.m10 = -(farPlane + nearPlane)/fn;
    result.m11 = -1.0;

    result.m12 = 0.0;
    result.m13 = 0.0;
    result.m14 = -(farPlane*nearPlane*2.0)/fn;
    result.m15 = 0.0;

    return result;
  }

  /// Get perspective projection matrix
  /// NOTE: Fovy angle must be provided in radians
  factory Matrix.Perspective(
    double fovY,
    double aspect,
    double nearPlane,
    double farPlane,
  ) {
    final result = Matrix.Identity();

    double top = nearPlane*math.tan(fovY*0.5);
    double bottom = -top;
    double right = top*aspect;
    double left = -right;

    // MatrixFrustum(-right, right, -top, top, near, far);
    double rl = right - left;
    double tb = top - bottom;
    double fn = farPlane - nearPlane;

    result.m0 = (nearPlane*2.0)/rl;
    result.m5 = (nearPlane*2.0)/tb;
    result.m8 = (right + left)/rl;
    result.m9 = (top + bottom)/tb;
    result.m10 = -(farPlane + nearPlane)/fn;
    result.m11 = -1.0;
    result.m14 = -(farPlane*nearPlane*2.0)/fn;

    return result;
  }

  /// Get orthographic projection matrix
  factory Matrix.Ortho(
    double left,
    double right,
    double bottom,
    double top,
    double nearPlane,
    double farPlane,
  ) {
    final rl = right - left;
    final tb = top - bottom;
    final fn = farPlane - nearPlane;

    final result = Matrix.Identity();

    result.m0 = 2.0/rl;
    result.m1 = 0.0;
    result.m2 = 0.0;
    result.m3 = 0.0;
    result.m4 = 0.0;
    result.m5 = 2.0/tb;
    result.m6 = 0.0;
    result.m7 = 0.0;
    result.m8 = 0.0;
    result.m9 = 0.0;
    result.m10 = -2.0/fn;
    result.m11 = 0.0;
    result.m12 = -(left + right)/rl;
    result.m13 = -(top + bottom)/tb;
    result.m14 = -(farPlane + nearPlane)/fn;
    result.m15 = 1.0;

    return result;
  }

  /// Get camera look-at matrix (view matrix)
  factory Matrix.LookAt(Vector3 eye, Vector3 target, Vector3 up) {
    final result = Matrix.Identity();
    
    double length = 0.0;
    double ilength = 0.0;

    // Vector3Subtract(eye, target)
    Vector3 vz = Vector3(eye.x - target.x, eye.y - target.y, eye.z - target.z);

    // Vector3Normalize(vz)
    Vector3 v = vz;
    length = math.sqrt(v.x*v.x + v.y*v.y + v.z*v.z);
    if (length == 0.0) length = 1.0;
    ilength = 1.0/length;
    vz.x *= ilength;
    vz.y *= ilength;
    vz.z *= ilength;

    // Vector3CrossProduct(up, vz)
    Vector3 vx = Vector3(up.y*vz.z - up.z*vz.y, up.z*vz.x - up.x*vz.z, up.x*vz.y - up.y*vz.x);

    // Vector3Normalize(x)
    v = vx;
    length = math.sqrt(v.x*v.x + v.y*v.y + v.z*v.z);
    if (length == 0.0) length = 1.0;
    ilength = 1.0/length;
    vx.x *= ilength;
    vx.y *= ilength;
    vx.z *= ilength;

    // Vector3CrossProduct(vz, vx)
    Vector3 vy = Vector3(vz.y*vx.z - vz.z*vx.y, vz.z*vx.x - vz.x*vx.z, vz.x*vx.y - vz.y*vx.x);

    result.m0 = vx.x;
    result.m1 = vy.x;
    result.m2 = vz.x;
    result.m3 = 0.0;
    result.m4 = vx.y;
    result.m5 = vy.y;
    result.m6 = vz.y;
    result.m7 = 0.0;
    result.m8 = vx.z;
    result.m9 = vy.z;
    result.m10 = vz.z;
    result.m11 = 0.0;
    result.m12 = -(vx.x*eye.x + vx.y*eye.y + vx.z*eye.z);   // Vector3DotProduct(vx, eye)
    result.m13 = -(vy.x*eye.x + vy.y*eye.y + vy.z*eye.z);   // Vector3DotProduct(vy, eye)
    result.m14 = -(vz.x*eye.x + vz.y*eye.y + vz.z*eye.z);   // Vector3DotProduct(vz, eye)
    result.m15 = 1.0;

    return result;
  }

  @override
  String toString() =>
      "|${m0.toStringAsFixed(1)}, ${m1.toStringAsFixed(1)}, ${m2.toStringAsFixed(1)}, ${m3.toStringAsFixed(1)}|\n"
      "|${m4.toStringAsFixed(1)}, ${m5.toStringAsFixed(1)}, ${m6.toStringAsFixed(1)}, ${m7.toStringAsFixed(1)}|\n"
      "|${m8.toStringAsFixed(1)}, ${m9.toStringAsFixed(1)}, ${m10.toStringAsFixed(1)}, ${m11.toStringAsFixed(1)}|\n"
      "|${m12.toStringAsFixed(1)}, ${m13.toStringAsFixed(1)}, ${m14.toStringAsFixed(1)}, ${m15.toStringAsFixed(1)}|\n";
}