// dart format off
part of '../rlstructs.dart';

/// VrDeviceInfo, Head-Mounted-Display device parameters
final class VrDeviceInfo extends Struct {
	@Float() external double one;
	@Float() external double two;
	@Float() external double three;
	@Array(4) external Array<Float> lensDistortionValues; // Lens distortion constant parameters
	@Array(4) external Array<Float> chromaAbCorrection;   // Chromatic aberration correction parameters
	@Int32() external int hResolution;                    // Horizontal resolution in pixels
	@Int32() external int vResolution;                    // Vertical resolution in pixels
	@Float() external double hScreenSize;                 // Horizontal size in meters
	@Float() external double vScreenSize;                 // Vertical size in meters
	@Float() external double eyeToScreenDistance;         // Distance between eye and display in meters
	@Float() external double lensSeparationDistance;      // Lens separation distance in meters
	@Float() external double interpupillaryDistance;      // IPD (distance between pupils) in meters

  // dart format on
  factory VrDeviceInfo(
    num one,
    num two,
    num three,
    Array<Float> lensDistortionValues,
    Array<Float> chromaAbCorrection,
    int hResolution,
    int vResolution,
    num hScreenSize,
    num vScreenSize,
    num eyeToScreenDistance,
    num lensSeparationDistance,
    num interpupillaryDistance,
  ) {
    return Struct.create<VrDeviceInfo>()
      ..one = one.toDouble()
      ..two = two.toDouble()
      ..three = three.toDouble()
      ..lensDistortionValues = lensDistortionValues
      ..chromaAbCorrection = chromaAbCorrection
      ..hResolution = hResolution
      ..vResolution = vResolution
      ..hScreenSize = hScreenSize.toDouble()
      ..vScreenSize = vScreenSize.toDouble()
      ..eyeToScreenDistance = eyeToScreenDistance.toDouble()
      ..lensSeparationDistance = lensSeparationDistance.toDouble()
      ..interpupillaryDistance = interpupillaryDistance.toDouble();
  }
}
