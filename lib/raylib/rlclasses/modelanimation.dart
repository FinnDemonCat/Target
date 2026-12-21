// dart format off
part of '../rlclasses.dart';


class ModelAnimation extends NativeWrapper<rlstructs.ModelAnimation> implements Finalizable {
	rlstructs.ModelAnimation get ref => pointer.ref;
	set ref(rlstructs.ModelAnimation value) => pointer.ref = value;

	/// Number of bones (per pose)
	int get boneCount => ref.boneCount;
	/// Number of animation key frames
	int get keyframeCount => ref.keyframeCount;
	/// Animation sequence keyframe poses [keyframe][pose]
	rlstructs.ModelAnimPose get keyframePoses => ref.keyframePoses;

	set boneCount(int value) => ref.boneCount = value;
	set keyframeCount(int value) => ref.keyframeCount = value;
	set keyframePoses(rlstructs.ModelAnimPose value) => ref.keyframePoses = value;

	// ignore: unused_element_parameter, unused_element
	ModelAnimation._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, (pointer, length), detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	ModelAnimation._Recieve(rlstructs.ModelAnimation result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.ModelAnimation>()) {
		ref = result;
		_finalizer.attach(this, (pointer, length), detach: this);
	}

	/// Load model animations from file
	factory ModelAnimation(Pointer<Utf8> fileName) {
    return using((arena) {
      final animCount = arena.allocate<Int32>(sizeOf<Int32>())..value = 0;
      Pointer<rlstructs.ModelAnimation> result = rlstructs.loadModelAnimations(fileName, animCount);
    
      ModelAnimation modelAnimation = ModelAnimation._Encapsulate(result, length: animCount.value);
      return modelAnimation;
    });
	}

	// =========================================== Methods ===========================================

	/// Update model animation pose (vertex buffers and bone matrices)
	void UpdateModelAnimation(Model model, ModelAnimation anim, double frame) => rlstructs.updateModelAnimation(model.ref, anim.ref, frame);

	/// Update model animation pose, blending two animations
	void UpdateModelAnimationEx(Model model, ModelAnimation animA, double frameA, ModelAnimation animB, double frameB, double blend) => rlstructs.updateModelAnimationEx(model.ref, animA.ref, frameA, animB.ref, frameB, blend);

	/// Check model animation skeleton match
	bool IsModelAnimationValid(Model model, ModelAnimation anim) => rlstructs.isModelAnimationValid(model.ref, anim.ref);

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<(Pointer<rlstructs.ModelAnimation>, int)>((modelanim) {
		rlstructs.unloadModelAnimations(modelanim.$1, modelanim.$2);
		malloc.free(modelanim.$1);
	});

	/// Unload animation array data
	@override
	void Free() {
		rlstructs.unloadModelAnimations(pointer, length);
		super.Free();
	}
}