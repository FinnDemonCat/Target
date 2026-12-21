// dart format off
part of '../rlstructs.dart';

// Mesh, vertex data and vao/vbo
final class Mesh extends Struct {
	@Int32() external int vertexCount;
	@Int32() external int triangleCount;

  // Vertex attributes data
	external Pointer<Float> vertices;
	external Pointer<Float> texcoords;
	external Pointer<Float> texcoords2;
	external Pointer<Float> normals;
	external Pointer<Float> tangents;
	external Pointer<Uint8> colors;
	external Pointer<Uint16> indices;

  // Skin data for animation
	@Int32() external int boneCount;
	external Pointer<Uint8> boneIndices;
	external Pointer<Float> boneWeights;

  // Runtime animation vertex data (CPU skinning)
  // NOTE: In case of GPU skinning, not used, pointers are NULL
	external Pointer<Float> animVertices;
	external Pointer<Float> animNormals;

  // OpenGL identifiers
	@Uint32() external int vaoId;
	external Pointer<Uint32> vboId;
}

typedef UploadMeshC    = Void Function(Pointer<Mesh>, Bool);
typedef UploadMeshDart = void Function(Pointer<Mesh>, bool);
final uploadMesh = rlDyLib.lookupFunction<UploadMeshC, UploadMeshDart>('UploadMesh');

typedef UnloadMeshC    = Void Function(Mesh);
typedef UnloadMeshDart = void Function(Mesh);
final unloadMesh = rlDyLib.lookupFunction<UnloadMeshC, UnloadMeshDart>('UnloadMesh');

typedef GenMeshPolyC    = Mesh Function(Int32, Float);
typedef GenMeshPolyDart = Mesh Function(int, double);
final genMeshPoly = rlDyLib.lookupFunction<GenMeshPolyC, GenMeshPolyDart>('GenMeshPoly');

typedef GenMeshPlaneC    = Mesh Function(Float, Float, Int32, Int32);
typedef GenMeshPlaneDart = Mesh Function(double, double, int, int);
final genMeshPlane = rlDyLib.lookupFunction<GenMeshPlaneC, GenMeshPlaneDart>('GenMeshPlane');

typedef GenMeshCubeC    = Mesh Function(Float, Float, Float);
typedef GenMeshCubeDart = Mesh Function(double, double, double);
final genMeshCube = rlDyLib.lookupFunction<GenMeshCubeC, GenMeshCubeDart>('GenMeshCube');

typedef GenMeshSphereC    = Mesh Function(Float, Int32, Int32);
typedef GenMeshSphereDart = Mesh Function(double, int, int);
final genMeshSphere = rlDyLib.lookupFunction<GenMeshSphereC, GenMeshSphereDart>('GenMeshSphere');

typedef GenMeshHemiSphereC    = Mesh Function(Float, Int32, Int32);
typedef GenMeshHemiSphereDart = Mesh Function(double, int, int);
final genMeshHemiSphere = rlDyLib.lookupFunction<GenMeshHemiSphereC, GenMeshHemiSphereDart>('GenMeshHemiSphere');

typedef GenMeshCylinderC    = Mesh Function(Float, Float, Int32);
typedef GenMeshCylinderDart = Mesh Function(double, double, int);
final genMeshCylinder = rlDyLib.lookupFunction<GenMeshCylinderC, GenMeshCylinderDart>('GenMeshCylinder');

typedef GenMeshConeC    = Mesh Function(Float, Float, Int32);
typedef GenMeshConeDart = Mesh Function(double, double, int);
final genMeshCone = rlDyLib.lookupFunction<GenMeshConeC, GenMeshConeDart>('GenMeshCone');

typedef GenMeshTorusC    = Mesh Function(Float, Float, Int32, Int32);
typedef GenMeshTorusDart = Mesh Function(double, double, int, int);
final genMeshTorus = rlDyLib.lookupFunction<GenMeshTorusC, GenMeshTorusDart>('GenMeshTorus');

typedef GenMeshKnotC    = Mesh Function(Float, Float, Int32, Int32);
typedef GenMeshKnotDart = Mesh Function(double, double, int, int);
final genMeshKnot = rlDyLib.lookupFunction<GenMeshKnotC, GenMeshKnotDart>('GenMeshKnot');

typedef GenMeshHeightmapC    = Mesh Function(Image, Vector3);
typedef GenMeshHeightmapDart = Mesh Function(Image, Vector3);
final genMeshHeightmap = rlDyLib.lookupFunction<GenMeshHeightmapC, GenMeshHeightmapDart>('GenMeshHeightmap');

typedef GenMeshCubicmapC    = Mesh Function(Image, Vector3);
typedef GenMeshCubicmapDart = Mesh Function(Image, Vector3);
final genMeshCubicmap = rlDyLib.lookupFunction<GenMeshCubicmapC, GenMeshCubicmapDart>('GenMeshCubicmap');

typedef UpdateMeshBufferC    = Void Function(Mesh, Int32, Pointer<Void>, Int32, Int32);
typedef UpdateMeshBufferDart = void Function(Mesh, int, Pointer<Void>, int, int);
final updateMeshBuffer = rlDyLib.lookupFunction<UpdateMeshBufferC, UpdateMeshBufferDart>('UpdateMeshBuffer');

typedef DrawMeshC    = Void Function(Mesh, Material, Matrix);
typedef DrawMeshDart = void Function(Mesh, Material, Matrix);
final drawMesh = rlDyLib.lookupFunction<DrawMeshC, DrawMeshDart>('DrawMesh');

typedef DrawMeshInstancedC    = Void Function(Mesh, Material, Pointer<Matrix>, Int32);
typedef DrawMeshInstancedDart = void Function(Mesh, Material, Pointer<Matrix>, int);
final drawMeshInstanced = rlDyLib.lookupFunction<DrawMeshInstancedC, DrawMeshInstancedDart>('DrawMeshInstanced');

typedef GetMeshBoundingBoxC    = BoundingBox Function(Mesh);
typedef GetMeshBoundingBoxDart = BoundingBox Function(Mesh);
final getMeshBoundingBox = rlDyLib.lookupFunction<GetMeshBoundingBoxC, GetMeshBoundingBoxDart>('GetMeshBoundingBox');

typedef GenMeshTangentsC    = Void Function(Pointer<Mesh>);
typedef GenMeshTangentsDart = void Function(Pointer<Mesh>);
final genMeshTangents = rlDyLib.lookupFunction<GenMeshTangentsC, GenMeshTangentsDart>('GenMeshTangents');

typedef ExportMeshC    = Bool Function(Mesh, Pointer<Utf8>);
typedef ExportMeshDart = bool Function(Mesh, Pointer<Utf8>);
final exportMesh = rlDyLib.lookupFunction<ExportMeshC, ExportMeshDart>('ExportMesh');

typedef ExportMeshAsCodeC    = Bool Function(Mesh, Pointer<Utf8>);
typedef ExportMeshAsCodeDart = bool Function(Mesh, Pointer<Utf8>);
final exportMeshAsCode = rlDyLib.lookupFunction<ExportMeshAsCodeC, ExportMeshAsCodeDart>('ExportMeshAsCode');
