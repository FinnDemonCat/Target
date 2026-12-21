// dart format off
part of '../rlstructs.dart';

// ModelAnimation, contains a full animation sequence
final class ModelAnimation extends Struct {
	@Uint32() external int boneCount;              // Number of bones (per pose)
	@Int32() external int keyframeCount;           // Number of animation key frames
	external ModelAnimPose keyframePoses;          // Animation sequence keyframe poses [keyframe][pose]
}

typedef LoadModelAnimationsC    = Pointer<ModelAnimation> Function(Pointer<Utf8>, Pointer<Int32>);
typedef LoadModelAnimationsDart = Pointer<ModelAnimation> Function(Pointer<Utf8>, Pointer<Int32>);
final loadModelAnimations = rlDyLib.lookupFunction<LoadModelAnimationsC, LoadModelAnimationsDart>('LoadModelAnimations');

typedef UnloadModelAnimationsC    = Void Function(Pointer<ModelAnimation>, Int32);
typedef UnloadModelAnimationsDart = void Function(Pointer<ModelAnimation>, int);
final unloadModelAnimations = rlDyLib.lookupFunction<UnloadModelAnimationsC, UnloadModelAnimationsDart>('UnloadModelAnimations');

typedef UpdateModelAnimationC    = Void Function(Model, ModelAnimation, Float);
typedef UpdateModelAnimationDart = void Function(Model, ModelAnimation, double);
final updateModelAnimation = rlDyLib.lookupFunction<UpdateModelAnimationC, UpdateModelAnimationDart>('UpdateModelAnimation');

typedef UpdateModelAnimationExC    = Void Function(Model, ModelAnimation, Float, ModelAnimation, Float, Float);
typedef UpdateModelAnimationExDart = void Function(Model, ModelAnimation, double, ModelAnimation, double, double);
final updateModelAnimationEx = rlDyLib.lookupFunction<UpdateModelAnimationExC, UpdateModelAnimationExDart>('UpdateModelAnimationEx');

typedef IsModelAnimationValidC    = Bool Function(Model, ModelAnimation);
typedef IsModelAnimationValidDart = bool Function(Model, ModelAnimation);
final isModelAnimationValid = rlDyLib.lookupFunction<IsModelAnimationValidC, IsModelAnimationValidDart>('IsModelAnimationValid');
