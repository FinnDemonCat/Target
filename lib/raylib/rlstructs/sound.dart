// dart format off
part of '../rlstructs.dart';

// Sound
final class Sound extends Struct {
	external AudioStream stream;       // Audio stream
	@Uint32() external int frameCount; // Total number of frames (considering channels)
}

typedef LoadSoundC    = Sound Function(Pointer<Utf8>);
typedef LoadSoundDart = Sound Function(Pointer<Utf8>);
final loadSound = rlDyLib.lookupFunction<LoadSoundC, LoadSoundDart>('LoadSound');

typedef UnloadSoundC    = Void Function(Sound);
typedef UnloadSoundDart = void Function(Sound);
final unloadSound = rlDyLib.lookupFunction<UnloadSoundC, UnloadSoundDart>('UnloadSound');

typedef LoadSoundFromWaveC    = Sound Function(Wave);
typedef LoadSoundFromWaveDart = Sound Function(Wave);
final loadSoundFromWave = rlDyLib.lookupFunction<LoadSoundFromWaveC, LoadSoundFromWaveDart>('LoadSoundFromWave');

typedef LoadSoundAliasC    = Sound Function(Sound);
typedef LoadSoundAliasDart = Sound Function(Sound);
final loadSoundAlias = rlDyLib.lookupFunction<LoadSoundAliasC, LoadSoundAliasDart>('LoadSoundAlias');

typedef IsSoundValidC    = Bool Function(Sound);
typedef IsSoundValidDart = bool Function(Sound);
final isSoundValid = rlDyLib.lookupFunction<IsSoundValidC, IsSoundValidDart>('IsSoundValid');

typedef UpdateSoundC    = Void Function(Sound, Pointer<Void>, Int32);
typedef UpdateSoundDart = void Function(Sound, Pointer<Void>, int);
final updateSound = rlDyLib.lookupFunction<UpdateSoundC, UpdateSoundDart>('UpdateSound');

typedef UnloadSoundAliasC    = Void Function(Sound);
typedef UnloadSoundAliasDart = void Function(Sound);
final unloadSoundAlias = rlDyLib.lookupFunction<UnloadSoundAliasC, UnloadSoundAliasDart>('UnloadSoundAlias');

typedef PlaySoundC    = Void Function(Sound);
typedef PlaySoundDart = void Function(Sound);
final playSound = rlDyLib.lookupFunction<PlaySoundC, PlaySoundDart>('PlaySound');

typedef StopSoundC    = Void Function(Sound);
typedef StopSoundDart = void Function(Sound);
final stopSound = rlDyLib.lookupFunction<StopSoundC, StopSoundDart>('StopSound');

typedef PauseSoundC    = Void Function(Sound);
typedef PauseSoundDart = void Function(Sound);
final pauseSound = rlDyLib.lookupFunction<PauseSoundC, PauseSoundDart>('PauseSound');

typedef ResumeSoundC    = Void Function(Sound);
typedef ResumeSoundDart = void Function(Sound);
final resumeSound = rlDyLib.lookupFunction<ResumeSoundC, ResumeSoundDart>('ResumeSound');

typedef IsSoundPlayingC    = Bool Function(Sound);
typedef IsSoundPlayingDart = bool Function(Sound);
final isSoundPlaying = rlDyLib.lookupFunction<IsSoundPlayingC, IsSoundPlayingDart>('IsSoundPlaying');

typedef SetSoundVolumeC    = Void Function(Sound, Float);
typedef SetSoundVolumeDart = void Function(Sound, double);
final setSoundVolume = rlDyLib.lookupFunction<SetSoundVolumeC, SetSoundVolumeDart>('SetSoundVolume');

typedef SetSoundPitchC    = Void Function(Sound, Float);
typedef SetSoundPitchDart = void Function(Sound, double);
final setSoundPitch = rlDyLib.lookupFunction<SetSoundPitchC, SetSoundPitchDart>('SetSoundPitch');

typedef SetSoundPanC    = Void Function(Sound, Float);
typedef SetSoundPanDart = void Function(Sound, double);
final setSoundPan = rlDyLib.lookupFunction<SetSoundPanC, SetSoundPanDart>('SetSoundPan');
