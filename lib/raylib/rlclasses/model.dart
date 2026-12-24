// dart format off
part of '../rlclasses.dart';

class Model extends NativeWrapper<rlstructs.Model> implements Finalizable {
	rlstructs.Model get ref => pointer.ref;
	set ref(rlstructs.Model value) => pointer.ref = value;

	rlstructs.Matrix get transform => ref.transform;
	int get meshCount => ref.meshCount;
	int get materialCount => ref.materialCount;
	Mesh get meshes => Mesh._Encapsulate(ref.meshes, length: meshCount, IsOwner: false);
	Material get materials => Material._Encapsulate(ref.materials, length: materialCount, IsOwner: false);
	Int32List get meshMaterial => ref.meshMaterial.asTypedList(meshCount);
	rlstructs.ModelSkeleton get skeleton => ref.skeleton;
	rlstructs.ModelAnimPose get currentPose => ref.currentPose;
	Pointer<rlstructs.Matrix> get boneMatrices => ref.boneMatrices;

	set transform(rlstructs.Matrix value) => ref.transform = value;
	set meshCount(int value) => ref.meshCount = value;
	set materialCount(int value) => ref.materialCount = value;
	set meshes(Mesh value) => ref.meshes = value.pointer;
	set materials(Material value) => ref.materials = value.pointer;
	set meshMaterial(List<int> value) {
		using((arena) {
			final valuePtr = arena.allocate<Int32>(sizeOf<Int32>() * value.length);
			valuePtr.asTypedList(value.length).setAll(0, value);
			ref.meshMaterial = valuePtr;
		});
	}
	set skeleton(rlstructs.ModelSkeleton value) => ref.skeleton = value;
	set currentPose(rlstructs.ModelAnimPose value) => ref.currentPose = value;
	set boneMatrices(List<rlstructs.Matrix> value) {
		using((arena) {
			final valuePtr = arena.allocate<rlstructs.Matrix>(sizeOf<rlstructs.Matrix>() * value.length);
			for (int x = 0; x < value.length; x++)
				valuePtr[x] = value[x];

			ref.boneMatrices = valuePtr;
		});
	}

	// ignore: unused_element_parameter, unused_element
	Model._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Model._Recieve(rlstructs.Model result): super(sizeOf<rlstructs.Model>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load model from files (meshes and materials)
	factory Model.LoadModel(String fileName) {
    return using((arena) {
      rlstructs.Model result = rlstructs.loadModel(fileName.toNativeUtf8(allocator: arena));
    
      Model model = Model._Recieve(result);
      return model;
    });
	}

	// ===================================== Named Constructors ======================================

	/// Load model from generated mesh (default material)
	factory Model.LoadFromMesh(rlstructs.Mesh mesh) {
		rlstructs.Model result = rlstructs.loadModelFromMesh(mesh);
	
		Model model = Model._Recieve(result);
		return model;
	}

	// =========================================== Methods ===========================================

	/// Check if model is valid (loaded in GPU, VAO/VBOs)
	bool IsModelValid() => rlstructs.isModelValid(ref);

	/// Compute model bounding box limits (considers all meshes)
	rlstructs.BoundingBox GetModelBoundingBox() => rlstructs.getModelBoundingBox(ref);

  /// Draw a model (with texture if set)
	void Draw(rlstructs.Vector3 position, num scale, rlstructs.Color tint) => rlstructs.drawModel(ref, position, scale.toDouble(), tint);

	/// Draw a model with custom transform
	void DrawEx(rlstructs.Vector3 position, rlstructs.Vector3 rotationAxis, num rotationAngle, rlstructs.Vector3 scale, rlstructs.Color tint) => rlstructs.drawModelEx(ref, position, rotationAxis, rotationAngle.toDouble(), scale, tint);

	/// Draw a model wires (with texture if set)
	void DrawWires(rlstructs.Vector3 position, num scale, rlstructs.Color tint) => rlstructs.drawModelWires(ref, position, scale.toDouble(), tint);

	/// Draw a model wires with custom transform
	void DrawWiresEx(rlstructs.Vector3 position, rlstructs.Vector3 rotationAxis, num rotationAngle, rlstructs.Vector3 scale, rlstructs.Color tint) => rlstructs.drawModelWiresEx(ref, position, rotationAxis, rotationAngle.toDouble(), scale, tint);

	/// Draw bounding box (wires)
	static void DrawBoundingBox(rlstructs.BoundingBox box, rlstructs.Color color) => rlstructs.drawBoundingBox(box, color);

	/// Draw a billboard texture
	static void DrawBillboard(rlstructs.Camera camera, rlstructs.Texture2D texture, rlstructs.Vector3 position, num scale, rlstructs.Color tint) => rlstructs.drawBillboard(camera, texture, position, scale.toDouble(), tint);

	/// Draw a billboard texture defined by rectangle
	static void DrawBillboardRec(rlstructs.Camera camera, rlstructs.Texture2D texture, rlstructs.Rectangle rec, rlstructs.Vector3 position, rlstructs.Vector2 size, rlstructs.Color tint) => rlstructs.drawBillboardRec(camera, texture, rec, position, size, tint);

	/// Draw a billboard texture defined by source rectangle with scaling and rotation
	static void DrawBillboardPro(rlstructs.Camera camera, rlstructs.Texture2D texture, rlstructs.Rectangle rec, rlstructs.Vector3 position, rlstructs.Vector3 up, rlstructs.Vector2 size, rlstructs.Vector2 origin, num rotation, rlstructs.Color tint) => rlstructs.drawBillboardPro(camera, texture, rec, position, up, size, origin, rotation.toDouble(), tint);


	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.Model>>((pointer) {
		rlstructs.unloadModel(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload model (including meshes) from memory (RAM and/or VRAM)
	@override
	void Free() {
		rlstructs.unloadModel(ref);
		super.Free();
	}
}