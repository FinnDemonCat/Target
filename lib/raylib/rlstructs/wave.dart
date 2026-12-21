// dart format off
part of '../rlstructs.dart';

// Wave, audio wave data
final class Wave extends Struct {
	@Uint32() external int frameCount; // Total number of frames (considering channels)
	@Uint32() external int sampleRate; // Frequency (samples per second)
	@Uint32() external int sampleSize; // Bit depth (bits per sample): 8, 16, 32 (24 not supported)
	@Uint32() external int channels;   // Number of channels (1-mono, 2-stereo, ...)
	external Pointer<Void> data;       // Buffer data pointer
}

typedef LoadWaveC    = Wave Function(Pointer<Utf8>);
typedef LoadWaveDart = Wave Function(Pointer<Utf8>);
final loadWave = rlDyLib.lookupFunction<LoadWaveC, LoadWaveDart>('LoadWave');

typedef UnloadWaveC    = Void Function(Wave);
typedef UnloadWaveDart = void Function(Wave);
final unloadWave = rlDyLib.lookupFunction<UnloadWaveC, UnloadWaveDart>('UnloadWave');

typedef LoadWaveFromMemoryC    = Wave Function(Pointer<Utf8>, Pointer<Uint8>, Int32);
typedef LoadWaveFromMemoryDart = Wave Function(Pointer<Utf8>, Pointer<Uint8>, int);
final loadWaveFromMemory = rlDyLib.lookupFunction<LoadWaveFromMemoryC, LoadWaveFromMemoryDart>('LoadWaveFromMemory');

typedef LoadWaveSamplesC    = Pointer<Float> Function(Wave);
typedef LoadWaveSamplesDart = Pointer<Float> Function(Wave);
final loadWaveSamples = rlDyLib.lookupFunction<LoadWaveSamplesC, LoadWaveSamplesDart>('LoadWaveSamples');

typedef UnloadWaveSamplesC    = Void Function(Pointer<Float>);
typedef UnloadWaveSamplesDart = void Function(Pointer<Float>);
final unloadWaveSamples = rlDyLib.lookupFunction<UnloadWaveSamplesC, UnloadWaveSamplesDart>('UnloadWaveSamples');

typedef IsWaveValidC    = Bool Function(Wave);
typedef IsWaveValidDart = bool Function(Wave);
final isWaveValid = rlDyLib.lookupFunction<IsWaveValidC, IsWaveValidDart>('IsWaveValid');

typedef ExportWaveC    = Bool Function(Wave, Pointer<Utf8>);
typedef ExportWaveDart = bool Function(Wave, Pointer<Utf8>);
final exportWave = rlDyLib.lookupFunction<ExportWaveC, ExportWaveDart>('ExportWave');

typedef ExportWaveAsCodeC    = Bool Function(Wave, Pointer<Utf8>);
typedef ExportWaveAsCodeDart = bool Function(Wave, Pointer<Utf8>);
final exportWaveAsCode = rlDyLib.lookupFunction<ExportWaveAsCodeC, ExportWaveAsCodeDart>('ExportWaveAsCode');

typedef WaveCopyC    = Wave Function(Wave);
typedef WaveCopyDart = Wave Function(Wave);
final waveCopy = rlDyLib.lookupFunction<WaveCopyC, WaveCopyDart>('WaveCopy');

typedef WaveCropC    = Void Function(Pointer<Wave>, Int32, Int32);
typedef WaveCropDart = void Function(Pointer<Wave>, int, int);
final waveCrop = rlDyLib.lookupFunction<WaveCropC, WaveCropDart>('WaveCrop');

typedef WaveFormatC    = Void Function(Pointer<Wave>, Int32, Int32, Int32);
typedef WaveFormatDart = void Function(Pointer<Wave>, int, int, int);
final waveFormat = rlDyLib.lookupFunction<WaveFormatC, WaveFormatDart>('WaveFormat');
