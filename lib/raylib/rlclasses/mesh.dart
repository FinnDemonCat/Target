// dart format off
part of '../rlclasses.dart';

class Mesh extends NativeWrapper<rlstructs.Mesh> implements Finalizable {
	rlstructs.Mesh get ref => pointer.ref;
	set ref(rlstructs.Mesh value) => pointer.ref = value;

  /// Number of vertices stored in arrays
  int get vertexCount => ref.vertexCount;
  /// Number of triangles stored (indexed or not)
  int get triangleCount => ref.triangleCount;
  /// OpenGL Vertex Array Object id
	int get vaoId => ref.vaoId;
  /// Number of bones
  int get boneCount => ref.boneCount;

  set vertexCount(int value) => ref.vertexCount = value;
  set triangleCount(int value) => ref.triangleCount = value;
  set vaoId(int value) => ref.vaoId = value;
  set boneCount(int value) => ref.boneCount = value;

  // Vertex attributes data
  /// Vertex position (XYZ - 3 components per vertex) (shader-location = 0)
  late final Float32List vertices;
  /// Vertex texture coordinates (UV - 2 components per vertex) (shader-location = 1)
  late final Float32List texcoords;
  /// Vertex texture second coordinates (UV - 2 components per vertex) (shader-location = 5)
  late final Float32List texcoords2;
  /// Vertex normals (XYZ - 3 components per vertex) (shader-location = 2)
  late final Float32List normals;
  /// Vertex tangents (XYZW - 4 components per vertex) (shader-location = 4)
  late final Float32List tangents;
  /// Vertex colors (RGBA - 4 components per vertex) (shader-location = 3)
  late final Uint8List colors;
  /// Vertex indices (in case vertex data comes indexed)
  late final Uint16List indices;
  /// Vertex bone ids, max 255 bone ids, up to 4 bones influence by vertex (skinning) (shader-location = 6)
  late final Uint8List boneIndices;
  /// Vertex bone weight, up to 4 bones influence by vertex (skinning) (shader-location = 7)
  late final Float32List boneWeights;
  /// Animated vertex positions (after bones transformations)
  late final Float32List animVertices;
  /// Animated normals (after bones transformations)
  late final Float32List animNormals;
  /// Bones animated transformation matrices
  late final Uint32List vboId;

  void _setReferences() {
    vertices = ref.vertices.IsNotNull
        ? ref.vertices.asTypedList(vertexCount * 3)
        : Float32List(vertexCount);

    texcoords = ref.texcoords.IsNotNull
        ? ref.texcoords.asTypedList(vertexCount * 2)
        : Float32List(vertexCount * 2);

    texcoords2 = ref.texcoords2.IsNotNull
        ? ref.texcoords2.asTypedList(vertexCount * 2)
        : Float32List(vertexCount * 2);

    normals = ref.normals.IsNotNull
        ? ref.normals.asTypedList(vertexCount * 3)
        : Float32List(vertexCount * 3);

    tangents = ref.tangents.IsNotNull
        ? ref.tangents.asTypedList(vertexCount * 4)
        : Float32List(vertexCount * 4);

    colors = ref.colors.IsNotNull
        ? ref.colors.asTypedList(vertexCount * 4)
        : Uint8List(vertexCount * 4);

    indices = ref.indices.IsNotNull
        ? ref.indices.asTypedList(triangleCount * 3)
        : Uint16List(triangleCount * 3);

    animVertices = ref.animVertices.IsNotNull
        ? ref.animVertices.asTypedList(vertexCount * 3)
        : Float32List(vertexCount * 3);

    animNormals = ref.animNormals.IsNotNull
        ? ref.animNormals.asTypedList(vertexCount * 3)
        : Float32List(vertexCount * 3);

    boneIndices = ref.boneIndices.IsNotNull
        ? ref.boneIndices.asTypedList(vertexCount * 4)
        : Uint8List(vertexCount * 4);

    boneWeights = ref.boneWeights.IsNotNull
        ? ref.boneWeights.asTypedList(vertexCount * 4)
        : Float32List(vertexCount * 4);

    vboId = ref.vboId.IsNotNull
        ? ref.vboId.asTypedList(16)
        : Uint32List(16);
  }

	// ignore: unused_element_parameter, unused_element
	Mesh._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
    
    	_setReferences();
	}

	// ignore: unused_element_parameter, unused_element
	Mesh._Recieve(rlstructs.Mesh result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.Mesh>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
   
    	_setReferences();
	}

	// dart format on

  Mesh(
    int vertexCount,
    int triangleCount,
    Pointer<Float> vertices,
    Pointer<Float> texcoords,
    Pointer<Float> texcoords2,
    Pointer<Float> normals,
    Pointer<Float> tangents,
    Pointer<Uint8> colors,
    Pointer<Uint16> indices,
    int boneCount,
    Pointer<Uint8> boneIndices,
    Pointer<Float> boneWeights,
    Pointer<Float> animVertices,
    Pointer<Float> animNormals,
    int vaoId,
    Pointer<Uint32> vboId,
  ) : super(sizeOf<rlstructs.Mesh>()) {
    ref
      ..vertexCount = vertexCount
      ..triangleCount = triangleCount
      ..vertices = vertices
      ..texcoords = texcoords
      ..texcoords2 = texcoords2
      ..normals = normals
      ..tangents = tangents
      ..colors = colors
      ..indices = indices
      ..boneCount = boneCount
      ..boneIndices = boneIndices
      ..boneWeights = boneWeights
      ..animVertices = animVertices
      ..animNormals = animNormals
      ..vaoId = vaoId
      ..vboId = vboId;

    _finalizer.attach(this, pointer, detach: this);
  }

  // ===================================== Named Constructors ======================================

  /// Generate polygonal mesh
  factory Mesh.GenPoly(int sides, num radius) {
    rlstructs.Mesh result = rlstructs.genMeshPoly(sides, radius.toDouble());

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate plane mesh (with subdivisions)
  factory Mesh.GenPlane(num width, num length, int resX, int resZ) {
    rlstructs.Mesh result = rlstructs.genMeshPlane(
      width.toDouble(),
      length.toDouble(),
      resX,
      resZ,
    );

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate cuboid mesh
  factory Mesh.GenCube(num width, num height, num length) {
    rlstructs.Mesh result = rlstructs.genMeshCube(
      width.toDouble(),
      height.toDouble(),
      length.toDouble(),
    );

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate sphere mesh (standard sphere)
  factory Mesh.GenSphere(num radius, int rings, int slices) {
    rlstructs.Mesh result = rlstructs.genMeshSphere(
      radius.toDouble(),
      rings,
      slices,
    );

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate half-sphere mesh (no bottom cap)
  factory Mesh.GenHemiSphere(num radius, int rings, int slices) {
    rlstructs.Mesh result = rlstructs.genMeshHemiSphere(
      radius.toDouble(),
      rings,
      slices,
    );

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate cylinder mesh
  factory Mesh.GenCylinder(num radius, num height, int slices) {
    rlstructs.Mesh result = rlstructs.genMeshCylinder(
      radius.toDouble(),
      height.toDouble(),
      slices,
    );

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate cone/pyramid mesh
  factory Mesh.GenCone(num radius, num height, int slices) {
    rlstructs.Mesh result = rlstructs.genMeshCone(
      radius.toDouble(),
      height.toDouble(),
      slices,
    );

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate torus mesh
  factory Mesh.GenTorus(num radius, num size, int radSeg, int sides) {
    rlstructs.Mesh result = rlstructs.genMeshTorus(
      radius.toDouble(),
      size.toDouble(),
      radSeg,
      sides,
    );

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate trefoil knot mesh
  factory Mesh.GenKnot(num radius, num size, int radSeg, int sides) {
    rlstructs.Mesh result = rlstructs.genMeshKnot(
      radius.toDouble(),
      size.toDouble(),
      radSeg,
      sides,
    );

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate heightmap mesh from image data
  factory Mesh.GenHeightmap(Image heightmap, rlstructs.Vector3 size) {
    rlstructs.Mesh result = rlstructs.genMeshHeightmap(heightmap.ref, size);

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  /// Generate cubes-based map mesh from image data
  factory Mesh.GenCubicmap(Image cubicmap, rlstructs.Vector3 cubeSize) {
    rlstructs.Mesh result = rlstructs.genMeshCubicmap(cubicmap.ref, cubeSize);

    Mesh mesh = Mesh._Recieve(result);
    return mesh;
  }

  // =========================================== Methods ===========================================

  /// Upload mesh vertex data in GPU and provide VAO/VBO ids
  void UploadMesh(bool dynamic) => rlstructs.uploadMesh(pointer, dynamic);

  /// Update mesh vertex data in GPU for a specific buffer index
  void UpdateMeshBuffer(
    int index,
    Pointer<Void> data,
    int dataSize,
    int offset,
  ) => rlstructs.updateMeshBuffer(ref, index, data, dataSize, offset);

  /// Draw a 3d mesh with material and transform
  void DrawMesh(rlstructs.Material material, rlstructs.Matrix transform) =>
      rlstructs.drawMesh(ref, material, transform);

  /// Draw multiple mesh instances with material and different transforms
  void DrawMeshInstanced(
    rlstructs.Material material,
    List<rlstructs.Matrix> transforms,
    int instances,
  ) => using((arena) {
    final transformsPtr = arena.allocate<rlstructs.Matrix>(sizeOf<rlstructs.Matrix>() * transforms.length);
    for (int x = 0; x < transforms.length; x++)
      transformsPtr[x] = transforms[x];

    rlstructs.drawMeshInstanced(ref, material, transformsPtr, instances);
  });
      

  /// Compute mesh bounding box limits
  rlstructs.BoundingBox GetMeshBoundingBox() =>
      rlstructs.getMeshBoundingBox(ref);

  /// Compute mesh tangents
  void GenMeshTangents() => rlstructs.genMeshTangents(pointer);

  /// Export mesh data to file, returns true on success
  bool ExportMesh(Pointer<Utf8> fileName) =>
      rlstructs.exportMesh(ref, fileName);

  /// Export mesh as code file (.h) defining multiple arrays of vertex attributes
  bool ExportMeshAsCode(Pointer<Utf8> fileName) =>
      rlstructs.exportMeshAsCode(ref, fileName);

  // ========================================== Finalizer ==========================================

  static final _finalizer = Finalizer<Pointer<rlstructs.Mesh>>((pointer) {
    rlstructs.unloadMesh(pointer.ref);
    malloc.free(pointer);
  });

  /// Unload mesh data from CPU and GPU
  @override
  void Free() {
    rlstructs.unloadMesh(ref);
    super.Free();
  }
}
