// dart format off
part of '../rlstructs.dart';

// AudioStream, custom audio stream
final class AudioStream extends Struct {
	external Pointer<rAudioBuffer> buffer;       // Pointer to internal data used by the audio system
	external Pointer<rAudioProcessor> processor; // Pointer to internal data processor, useful for audio effects
	@Uint32() external int sampleRate;           // Frequency (samples per second)
	@Uint32() external int sampleSize;           // Bit depth (bits per sample): 8, 16, 32 (24 not supported)
	@Uint32() external int channels;             // Number of channels (1-mono, 2-stereo, ...)
}

typedef LoadAudioStreamC    = AudioStream Function(Uint32, Uint32, Uint32);
typedef LoadAudioStreamDart = AudioStream Function(int, int, int);
final loadAudioStream = rlDyLib.lookupFunction<LoadAudioStreamC, LoadAudioStreamDart>('LoadAudioStream');

typedef UnloadAudioStreamC    = Void Function(AudioStream);
typedef UnloadAudioStreamDart = void Function(AudioStream);
final unloadAudioStream = rlDyLib.lookupFunction<UnloadAudioStreamC, UnloadAudioStreamDart>('UnloadAudioStream');

typedef IsAudioStreamValidC    = Bool Function(AudioStream);
typedef IsAudioStreamValidDart = bool Function(AudioStream);
final isAudioStreamValid = rlDyLib.lookupFunction<IsAudioStreamValidC, IsAudioStreamValidDart>('IsAudioStreamValid');

typedef UpdateAudioStreamC    = Void Function(AudioStream, Pointer<Void>, Int32);
typedef UpdateAudioStreamDart = void Function(AudioStream, Pointer<Void>, int);
final updateAudioStream = rlDyLib.lookupFunction<UpdateAudioStreamC, UpdateAudioStreamDart>('UpdateAudioStream');

typedef IsAudioStreamProcessedC    = Bool Function(AudioStream);
typedef IsAudioStreamProcessedDart = bool Function(AudioStream);
final isAudioStreamProcessed = rlDyLib.lookupFunction<IsAudioStreamProcessedC, IsAudioStreamProcessedDart>('IsAudioStreamProcessed');

typedef PlayAudioStreamC    = Void Function(AudioStream);
typedef PlayAudioStreamDart = void Function(AudioStream);
final playAudioStream = rlDyLib.lookupFunction<PlayAudioStreamC, PlayAudioStreamDart>('PlayAudioStream');

typedef PauseAudioStreamC    = Void Function(AudioStream);
typedef PauseAudioStreamDart = void Function(AudioStream);
final pauseAudioStream = rlDyLib.lookupFunction<PauseAudioStreamC, PauseAudioStreamDart>('PauseAudioStream');

typedef ResumeAudioStreamC    = Void Function(AudioStream);
typedef ResumeAudioStreamDart = void Function(AudioStream);
final resumeAudioStream = rlDyLib.lookupFunction<ResumeAudioStreamC, ResumeAudioStreamDart>('ResumeAudioStream');

typedef IsAudioStreamPlayingC    = Bool Function(AudioStream);
typedef IsAudioStreamPlayingDart = bool Function(AudioStream);
final isAudioStreamPlaying = rlDyLib.lookupFunction<IsAudioStreamPlayingC, IsAudioStreamPlayingDart>('IsAudioStreamPlaying');

typedef StopAudioStreamC    = Void Function(AudioStream);
typedef StopAudioStreamDart = void Function(AudioStream);
final stopAudioStream = rlDyLib.lookupFunction<StopAudioStreamC, StopAudioStreamDart>('StopAudioStream');

typedef SetAudioStreamVolumeC    = Void Function(AudioStream, Float);
typedef SetAudioStreamVolumeDart = void Function(AudioStream, double);
final setAudioStreamVolume = rlDyLib.lookupFunction<SetAudioStreamVolumeC, SetAudioStreamVolumeDart>('SetAudioStreamVolume');

typedef SetAudioStreamPitchC    = Void Function(AudioStream, Float);
typedef SetAudioStreamPitchDart = void Function(AudioStream, double);
final setAudioStreamPitch = rlDyLib.lookupFunction<SetAudioStreamPitchC, SetAudioStreamPitchDart>('SetAudioStreamPitch');

typedef SetAudioStreamPanC    = Void Function(AudioStream, Float);
typedef SetAudioStreamPanDart = void Function(AudioStream, double);
final setAudioStreamPan = rlDyLib.lookupFunction<SetAudioStreamPanC, SetAudioStreamPanDart>('SetAudioStreamPan');

typedef SetAudioStreamBufferSizeDefaultC    = Void Function(Int32);
typedef SetAudioStreamBufferSizeDefaultDart = void Function(int);
final setAudioStreamBufferSizeDefault = rlDyLib.lookupFunction<SetAudioStreamBufferSizeDefaultC, SetAudioStreamBufferSizeDefaultDart>('SetAudioStreamBufferSizeDefault');

typedef AudioCallbackC    = Void Function(Pointer<Void>, Uint32);
typedef AudioCallbackDart = void Function(Pointer<Void>, int);
typedef AudioCallback = Pointer<NativeFunction<AudioCallbackC>>;

typedef SetAudioStreamCallbackC    = Void Function(AudioStream, AudioCallback);
typedef SetAudioStreamCallbackDart = void Function(AudioStream, AudioCallback);
final setAudioStreamCallback = rlDyLib.lookupFunction<SetAudioStreamCallbackC, SetAudioStreamCallbackDart>('SetAudioStreamCallback');

typedef AttachAudioStreamProcessorC    = Void Function(AudioStream, AudioCallback);
typedef AttachAudioStreamProcessorDart = void Function(AudioStream, AudioCallback);
final attachAudioStreamProcessor = rlDyLib.lookupFunction<AttachAudioStreamProcessorC, AttachAudioStreamProcessorDart>('AttachAudioStreamProcessor');

typedef DetachAudioStreamProcessorC    = Void Function(AudioStream, AudioCallback);
typedef DetachAudioStreamProcessorDart = void Function(AudioStream, AudioCallback);
final detachAudioStreamProcessor = rlDyLib.lookupFunction<DetachAudioStreamProcessorC, DetachAudioStreamProcessorDart>('DetachAudioStreamProcessor');

typedef AttachAudioMixedProcessorC    = Void Function(AudioCallback);
typedef AttachAudioMixedProcessorDart = void Function(AudioCallback);
final attachAudioMixedProcessor = rlDyLib.lookupFunction<AttachAudioMixedProcessorC, AttachAudioMixedProcessorDart>('AttachAudioMixedProcessor');

typedef DetachAudioMixedProcessorC    = Void Function(AudioCallback);
typedef DetachAudioMixedProcessorDart = void Function(AudioCallback);
final detachAudioMixedProcessor = rlDyLib.lookupFunction<DetachAudioMixedProcessorC, DetachAudioMixedProcessorDart>('DetachAudioMixedProcessor');
