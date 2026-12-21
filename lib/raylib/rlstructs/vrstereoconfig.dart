// dart format off
part of '../rlstructs.dart';

typedef LoadVrStereoConfigC    = VrStereoConfig Function(VrDeviceInfo);
typedef LoadVrStereoConfigDart = VrStereoConfig Function(VrDeviceInfo);
final loadVrStereoConfig = rlDyLib.lookupFunction<LoadVrStereoConfigC, LoadVrStereoConfigDart>('LoadVrStereoConfig');

typedef UnloadVrStereoConfigC    = Void Function(VrStereoConfig);
typedef UnloadVrStereoConfigDart = void Function(VrStereoConfig);
final unloadVrStereoConfig = rlDyLib.lookupFunction<UnloadVrStereoConfigC, UnloadVrStereoConfigDart>('UnloadVrStereoConfig');

/// VrStereoConfig, VR stereo rendering configuration for simulator
final class VrStereoConfig extends Struct {
	@Array(2) external Array<Matrix> projection;       // VR projection matrices (per eye)
	@Array(2) external Array<Matrix> viewOffset;       // VR view offset matrices (per eye)
	@Array(2) external Array<Float> leftLensCenter;    // VR left lens center
	@Array(2) external Array<Float> rightLensCenter;   // VR right lens center
	@Array(2) external Array<Float> leftScreenCenter;  // VR left screen center
	@Array(2) external Array<Float> rightScreenCenter; // VR right screen center
	@Array(2) external Array<Float> scale;             // VR distortion scale
	@Array(2) external Array<Float> scaleIn;           // VR distortion scale in

	/// Load VR stereo config for VR simulator device parameters
	factory VrStereoConfig(VrDeviceInfo device) => loadVrStereoConfig(device);

	/// Unload VR stereo config
	void Unload(VrStereoConfig config) => unloadVrStereoConfig(config);
}