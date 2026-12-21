// dart format off
part of '../rlstructs.dart';

// Music, audio stream, anything longer than ~10 seconds should be streamed
final class Music extends Struct {
	external AudioStream stream;       // Audio stream
	@Uint32() external int frameCount; // Total number of frames (considering channels)
  
	@Bool() external bool looping;     // Music looping enable
	@Int32() external int ctxType;     // Type of music context (audio filetype)
	external Pointer<Void> ctxData;    // Audio context data, depends on type
}

typedef LoadMusicStreamC    = Music Function(Pointer<Utf8>);
typedef LoadMusicStreamDart = Music Function(Pointer<Utf8>);
final loadMusicStream = rlDyLib.lookupFunction<LoadMusicStreamC, LoadMusicStreamDart>('LoadMusicStream');

typedef UnloadMusicStreamC    = Void Function(Music);
typedef UnloadMusicStreamDart = void Function(Music);
final unloadMusicStream = rlDyLib.lookupFunction<UnloadMusicStreamC, UnloadMusicStreamDart>('UnloadMusicStream');

typedef LoadMusicStreamFromMemoryC    = Music Function(Pointer<Utf8>, Pointer<Uint8>, Int32);
typedef LoadMusicStreamFromMemoryDart = Music Function(Pointer<Utf8>, Pointer<Uint8>, int);
final loadMusicStreamFromMemory = rlDyLib.lookupFunction<LoadMusicStreamFromMemoryC, LoadMusicStreamFromMemoryDart>('LoadMusicStreamFromMemory');

typedef IsMusicValidC    = Bool Function(Music);
typedef IsMusicValidDart = bool Function(Music);
final isMusicValid = rlDyLib.lookupFunction<IsMusicValidC, IsMusicValidDart>('IsMusicValid');

typedef PlayMusicStreamC    = Void Function(Music);
typedef PlayMusicStreamDart = void Function(Music);
final playMusicStream = rlDyLib.lookupFunction<PlayMusicStreamC, PlayMusicStreamDart>('PlayMusicStream');

typedef IsMusicStreamPlayingC    = Bool Function(Music);
typedef IsMusicStreamPlayingDart = bool Function(Music);
final isMusicStreamPlaying = rlDyLib.lookupFunction<IsMusicStreamPlayingC, IsMusicStreamPlayingDart>('IsMusicStreamPlaying');

typedef UpdateMusicStreamC    = Void Function(Music);
typedef UpdateMusicStreamDart = void Function(Music);
final updateMusicStream = rlDyLib.lookupFunction<UpdateMusicStreamC, UpdateMusicStreamDart>('UpdateMusicStream');

typedef StopMusicStreamC    = Void Function(Music);
typedef StopMusicStreamDart = void Function(Music);
final stopMusicStream = rlDyLib.lookupFunction<StopMusicStreamC, StopMusicStreamDart>('StopMusicStream');

typedef PauseMusicStreamC    = Void Function(Music);
typedef PauseMusicStreamDart = void Function(Music);
final pauseMusicStream = rlDyLib.lookupFunction<PauseMusicStreamC, PauseMusicStreamDart>('PauseMusicStream');

typedef ResumeMusicStreamC    = Void Function(Music);
typedef ResumeMusicStreamDart = void Function(Music);
final resumeMusicStream = rlDyLib.lookupFunction<ResumeMusicStreamC, ResumeMusicStreamDart>('ResumeMusicStream');

typedef SeekMusicStreamC    = Void Function(Music, Float);
typedef SeekMusicStreamDart = void Function(Music, double);
final seekMusicStream = rlDyLib.lookupFunction<SeekMusicStreamC, SeekMusicStreamDart>('SeekMusicStream');

typedef SetMusicVolumeC    = Void Function(Music, Float);
typedef SetMusicVolumeDart = void Function(Music, double);
final setMusicVolume = rlDyLib.lookupFunction<SetMusicVolumeC, SetMusicVolumeDart>('SetMusicVolume');

typedef SetMusicPitchC    = Void Function(Music, Float);
typedef SetMusicPitchDart = void Function(Music, double);
final setMusicPitch = rlDyLib.lookupFunction<SetMusicPitchC, SetMusicPitchDart>('SetMusicPitch');

typedef SetMusicPanC    = Void Function(Music, Float);
typedef SetMusicPanDart = void Function(Music, double);
final setMusicPan = rlDyLib.lookupFunction<SetMusicPanC, SetMusicPanDart>('SetMusicPan');

typedef GetMusicTimeLengthC    = Float Function(Music);
typedef GetMusicTimeLengthDart = double Function(Music);
final getMusicTimeLength = rlDyLib.lookupFunction<GetMusicTimeLengthC, GetMusicTimeLengthDart>('GetMusicTimeLength');

typedef GetMusicTimePlayedC    = Float Function(Music);
typedef GetMusicTimePlayedDart = double Function(Music);
final getMusicTimePlayed = rlDyLib.lookupFunction<GetMusicTimePlayedC, GetMusicTimePlayedDart>('GetMusicTimePlayed');
