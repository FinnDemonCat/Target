// dart format off
part of '../rlstructs.dart';

/// Bone, skeletal animation bone
final class BoneInfo extends Struct {
  @Array(32) external Array<Uint8> name;
	@Int32() external int parent;

	factory BoneInfo(int parent) {
		return Struct.create<BoneInfo>()
			..parent = parent;
	}
}

extension on BoneInfo {
  // ignore: unused_element
  String get boneName => String.fromCharCodes(this.name.elements);
}