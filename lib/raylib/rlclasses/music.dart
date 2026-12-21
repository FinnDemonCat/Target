// dart format off
part of '../rlclasses.dart';


class Music extends NativeWrapper<rlstructs.Music> implements Finalizable {
	rlstructs.Music get ref => pointer.ref;
	set ref(rlstructs.Music value) => pointer.ref = value;

	/// Audio stream
	rlstructs.AudioStream get stream => ref.stream;
	/// Total number of frames (considering channels)
	int get frameCount => ref.frameCount;
	/// Music looping enable
	bool get looping => ref.looping;
	/// Type of music context (audio filetype)
	int get ctxType => ref.ctxType;
	/// Audio context data, depends on type
	Pointer<Void> get ctxData => ref.ctxData;

	set stream(AudioStream value) => ref.stream = value.ref;
	set frameCount(int value) => ref.frameCount = value;
	set looping(bool value) => ref.looping = value;
	set ctxType(int value) => ref.ctxType = value;
	set ctxData(Pointer<Void> value) => ref.ctxData = value;

	// ignore: unused_element_parameter, unused_element
	Music._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Music._Recieve(rlstructs.Music result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.Music>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load music stream from file
	factory Music(String fileName) {
    return using((arena) {
      rlstructs.Music result = rlstructs.loadMusicStream(fileName.toNativeUtf8(allocator: arena));
    
      Music music = Music._Recieve(result);
      return music;
    });
	}

	// ===================================== Named Constructors ======================================

	/// Load music stream from data
	factory Music.LoadStreamFromMemory(String fileType, Uint8List data) {
    return using((arena) {
      final dataPtr = arena.allocate<Uint8>(sizeOf<Uint8>() * data.length);
      for (int x = 0; x < data.length; x++)
        dataPtr[x] = data[x];

      rlstructs.Music result = rlstructs.loadMusicStreamFromMemory(fileType.toNativeUtf8(allocator: arena), dataPtr, data.length);
    
      Music music = Music._Recieve(result);
      return music;
    });
	}

	// =========================================== Methods ===========================================

	/// Check if music stream is valid (context and buffers initialized)
	bool IsValid() => rlstructs.isMusicValid(ref);

	/// Start music playing
	void PlayStream() => rlstructs.playMusicStream(ref);

	/// Check if music is playing
	bool IsStreamPlaying() => rlstructs.isMusicStreamPlaying(ref);

	/// Update buffers for music streaming
	void UpdateStream() => rlstructs.updateMusicStream(ref);

	/// Stop music playing
	void StopStream() => rlstructs.stopMusicStream(ref);

	/// Pause music playing
	void PauseStream() => rlstructs.pauseMusicStream(ref);

	/// Resume playing paused music
	void ResumeStream() => rlstructs.resumeMusicStream(ref);

	/// Seek music to a position (in seconds)
	void SeekStream(double position) => rlstructs.seekMusicStream(ref, position);

	/// Set volume for music (1.0 is max level)
	void SetVolume(double volume) => rlstructs.setMusicVolume(ref, volume);

	/// Set pitch for music (1.0 is base level)
	void SetPitch(double pitch) => rlstructs.setMusicPitch(ref, pitch);

	/// Set pan for music (-1.0 left, 0.0 center, 1.0 right)
	void SetPan(double pan) => rlstructs.setMusicPan(ref, pan);

	/// Get music time length (in seconds)
	double GetTimeLength() => rlstructs.getMusicTimeLength(ref);

	/// Get current music time played (in seconds)
	double GetTimePlayed() => rlstructs.getMusicTimePlayed(ref);

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.Music>>((pointer) {
		rlstructs.unloadMusicStream(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload music stream
	@override
	void Free() {
		rlstructs.unloadMusicStream(ref);
		super.Free();
	}
}