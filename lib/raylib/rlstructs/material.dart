// dart format off
part of '../rlstructs.dart';

// Material, includes shader and maps
final class Material extends Struct {
	external Shader shader;
	external Pointer<MaterialMap> maps;
}

typedef LoadMaterialsC    = Pointer<Material> Function(Pointer<Utf8>, Pointer<Int32>);
typedef LoadMaterialsDart = Pointer<Material> Function(Pointer<Utf8>, Pointer<Int32>);
final loadMaterials = rlDyLib.lookupFunction<LoadMaterialsC, LoadMaterialsDart>('LoadMaterials');

typedef UnloadMaterialC    = Void Function(Material);
typedef UnloadMaterialDart = void Function(Material);
final unloadMaterial = rlDyLib.lookupFunction<UnloadMaterialC, UnloadMaterialDart>('UnloadMaterial');

typedef LoadMaterialDefaultC    = Material Function();
typedef LoadMaterialDefaultDart = Material Function();
final loadMaterialDefault = rlDyLib.lookupFunction<LoadMaterialDefaultC, LoadMaterialDefaultDart>('LoadMaterialDefault');

typedef IsMaterialValidC    = Bool Function(Material);
typedef IsMaterialValidDart = bool Function(Material);
final isMaterialValid = rlDyLib.lookupFunction<IsMaterialValidC, IsMaterialValidDart>('IsMaterialValid');

typedef SetMaterialTextureC    = Void Function(Pointer<Material>, Int32, Texture2D);
typedef SetMaterialTextureDart = void Function(Pointer<Material>, int, Texture2D);
final setMaterialTexture = rlDyLib.lookupFunction<SetMaterialTextureC, SetMaterialTextureDart>('SetMaterialTexture');

typedef SetModelMeshMaterialC    = Void Function(Pointer<Model>, Int32, Int32);
typedef SetModelMeshMaterialDart = void Function(Pointer<Model>, int, int);
final setModelMeshMaterial = rlDyLib.lookupFunction<SetModelMeshMaterialC, SetModelMeshMaterialDart>('SetModelMeshMaterial');

