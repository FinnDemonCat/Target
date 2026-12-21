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
