// dart format off
part of '../rlstructs.dart';

/// Skeleton, animation bones hierarchy
final class ModelSkeleton extends Struct {
	@Uint32() external int boneCount;
	external Pointer<BoneInfo> bones;
	external ModelAnimPose bindPose;

  /// DEV NOTE: You wouldln't usually create this manually, so I kept the pointer parameter
  /// 
  /// because the instance owns it, thus I can't wrap it into a list, which in turn is owned
  /// 
  /// and managed by the Model instance.
  /// 
  /// ***
  /// 
  /// Use [values] getter to iterate through all the bones with "for each" loop
	factory ModelSkeleton(int boneCount, Pointer<BoneInfo> bones, ModelAnimPose bindPose) {
		return Struct.create<ModelSkeleton>()
			..boneCount = boneCount
			..bones = bones
			..bindPose = bindPose;
	}
}

extension on ModelSkeleton {
  // ignore: unused_element
  Iterable<BoneInfo> get values sync* {
    for (int x = 0; x < boneCount; x++)
      yield bones[x];
  }
}
