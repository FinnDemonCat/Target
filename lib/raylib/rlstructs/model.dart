// dart format off
part of '../rlstructs.dart';

// Model, meshes, materials and animation data
final class Model extends Struct {
	external Matrix transform;
	@Int32() external int meshCount;
	@Int32() external int materialCount;
	external Pointer<Mesh> meshes;
	external Pointer<Material> materials;
	external Pointer<Int32> meshMaterial;

  // Animation data
	external ModelSkeleton skeleton;

  // Runtime animation data (CPU/GPU skinning)
	external ModelAnimPose currentPose;
	external Pointer<Matrix> boneMatrices;
}

typedef LoadModelC    = Model Function(Pointer<Utf8>);
typedef LoadModelDart = Model Function(Pointer<Utf8>);
final loadModel = rlDyLib.lookupFunction<LoadModelC, LoadModelDart>('LoadModel');

typedef UnloadModelC    = Void Function(Model);
typedef UnloadModelDart = void Function(Model);
final unloadModel = rlDyLib.lookupFunction<UnloadModelC, UnloadModelDart>('UnloadModel');

typedef LoadModelFromMeshC    = Model Function(Mesh);
typedef LoadModelFromMeshDart = Model Function(Mesh);
final loadModelFromMesh = rlDyLib.lookupFunction<LoadModelFromMeshC, LoadModelFromMeshDart>('LoadModelFromMesh');

typedef IsModelValidC    = Bool Function(Model);
typedef IsModelValidDart = bool Function(Model);
final isModelValid = rlDyLib.lookupFunction<IsModelValidC, IsModelValidDart>('IsModelValid');

typedef GetModelBoundingBoxC    = BoundingBox Function(Model);
typedef GetModelBoundingBoxDart = BoundingBox Function(Model);
final getModelBoundingBox = rlDyLib.lookupFunction<GetModelBoundingBoxC, GetModelBoundingBoxDart>('GetModelBoundingBox');

typedef DrawModelC    = Void Function(Model, Vector3, Float, Color);
typedef DrawModelDart = void Function(Model, Vector3, double, Color);
final drawModel = rlDyLib.lookupFunction<DrawModelC, DrawModelDart>('DrawModel');

typedef DrawModelExC    = Void Function(Model, Vector3, Vector3, Float, Vector3, Color);
typedef DrawModelExDart = void Function(Model, Vector3, Vector3, double, Vector3, Color);
final drawModelEx = rlDyLib.lookupFunction<DrawModelExC, DrawModelExDart>('DrawModelEx');

typedef DrawModelWiresC    = Void Function(Model, Vector3, Float, Color);
typedef DrawModelWiresDart = void Function(Model, Vector3, double, Color);
final drawModelWires = rlDyLib.lookupFunction<DrawModelWiresC, DrawModelWiresDart>('DrawModelWires');

typedef DrawModelWiresExC    = Void Function(Model, Vector3, Vector3, Float, Vector3, Color);
typedef DrawModelWiresExDart = void Function(Model, Vector3, Vector3, double, Vector3, Color);
final drawModelWiresEx = rlDyLib.lookupFunction<DrawModelWiresExC, DrawModelWiresExDart>('DrawModelWiresEx');

typedef DrawBoundingBoxC    = Void Function(BoundingBox, Color);
typedef DrawBoundingBoxDart = void Function(BoundingBox, Color);
final drawBoundingBox = rlDyLib.lookupFunction<DrawBoundingBoxC, DrawBoundingBoxDart>('DrawBoundingBox');

typedef DrawBillboardC    = Void Function(Camera, Texture2D, Vector3, Float, Color);
typedef DrawBillboardDart = void Function(Camera, Texture2D, Vector3, double, Color);
final drawBillboard = rlDyLib.lookupFunction<DrawBillboardC, DrawBillboardDart>('DrawBillboard');

typedef DrawBillboardRecC    = Void Function(Camera, Texture2D, Rectangle, Vector3, Vector2, Color);
typedef DrawBillboardRecDart = void Function(Camera, Texture2D, Rectangle, Vector3, Vector2, Color);
final drawBillboardRec = rlDyLib.lookupFunction<DrawBillboardRecC, DrawBillboardRecDart>('DrawBillboardRec');

typedef DrawBillboardProC    = Void Function(Camera, Texture2D, Rectangle, Vector3, Vector3, Vector2, Vector2, Float, Color);
typedef DrawBillboardProDart = void Function(Camera, Texture2D, Rectangle, Vector3, Vector3, Vector2, Vector2, double, Color);
final drawBillboardPro = rlDyLib.lookupFunction<DrawBillboardProC, DrawBillboardProDart>('DrawBillboardPro');

