// dart format off
part of '../rlclasses.dart';

class Material extends NativeWrapper<rlstructs.Material> implements Finalizable {
	rlstructs.Material get ref => pointer.ref;
	set ref(rlstructs.Material value) => pointer.ref = value;

	Shader get shader => Shader._Recieve(ref.shader, IsOwner: false);
	MaterialMap get maps => MaterialMap._Encapsulate(ref.maps, IsOwner: false);

	set shader(Shader value) => ref.shader = value.ref;
	set maps(MaterialMap value) => ref.maps = value.pointer;

	// ignore: unused_element_parameter, unused_element
	Material._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Material._Recieve(rlstructs.Material result): super(sizeOf<rlstructs.Material>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load materials from model file
	Material LoadMaterials(String fileName) {
    return using((arena) {
      final materialCount = arena.allocate<Int32>(sizeOf<Int32>());
      Pointer<rlstructs.Material> result = rlstructs.loadMaterials(fileName.toNativeUtf8(allocator: arena), materialCount);
    
      Material material = Material._Encapsulate(result, length: materialCount.value);
      return material;
    });
	}

	// ===================================== Named Constructors ======================================

	/// Load default material (Supports: DIFFUSE, SPECULAR, NORMAL maps)
	factory Material.LoadDefault() {
		rlstructs.Material result = rlstructs.loadMaterialDefault();
	
		Material material = Material._Recieve(result);
		return material;
	}

	// =========================================== Methods ===========================================

	/// Check if material is valid (shader assigned, map textures loaded in GPU)
	bool IsMaterialValid() => rlstructs.isMaterialValid(ref);

	/// Set texture for a material map type (MATERIAL_MAP_DIFFUSE, MATERIAL_MAP_SPECULAR...)
	static void SetMaterialTexture(Material material, MaterialMapIndex mapType, Texture texture) => rlstructs.setMaterialTexture(material.pointer, mapType.index, texture.ref);

	/// Set material for a mesh
	static void SetModelMeshMaterial(Model model, int meshId, int materialId) => rlstructs.setModelMeshMaterial(model.pointer, meshId, materialId);

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.Material>>((pointer) {
		rlstructs.unloadMaterial(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload material from GPU memory (VRAM)
	@override
	void Free() {
		rlstructs.unloadMaterial(ref);
		super.Free();
	}
}
