// dart format off
part of '../rlclasses.dart';


class Sound extends NativeWrapper<rlstructs.Sound> implements Finalizable {
	rlstructs.Sound get ref => pointer.ref;
	set ref(rlstructs.Sound value) => pointer.ref = value;

	/// Audio stream
	AudioStream get stream => AudioStream._Recieve(ref.stream, IsOwner: false);
	/// Total number of frames (considering channels)
	int get frameCount => ref.frameCount;

	set stream(AudioStream value) => ref.stream = value.ref;
	set frameCount(int value) => ref.frameCount = value;

	// ignore: unused_element_parameter, unused_element
	Sound._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Sound._Recieve(rlstructs.Sound result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.Sound>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load sound from file
	factory Sound(Pointer<Utf8> fileName) {
		rlstructs.Sound result = rlstructs.loadSound(fileName);
	
		Sound sound = Sound._Recieve(result);
		return sound;
	}

	// ===================================== Named Constructors ======================================

	/// Load sound from wave data
	factory Sound.LoadFromWave(rlstructs.Wave wave) {
		rlstructs.Sound result = rlstructs.loadSoundFromWave(wave);
	
		Sound sound = Sound._Recieve(result);
		return sound;
	}

	/// Load sound alias, new sound that shares the same sample data as the source sound, does not own the sound data
	factory Sound.LoadAlias(rlstructs.Sound source) {
		rlstructs.Sound result = rlstructs.loadSoundAlias(source);
	
		Sound sound = Sound._Recieve(result);
		return sound;
	}

	// =========================================== Methods ===========================================

	/// Check if sound is valid (data loaded and buffers initialized)
	bool IsValid() => rlstructs.isSoundValid(ref);

	/// Update sound buffer with new data (default data format: 32 bit float, stereo)
	void Update(Pointer<Void> data, int frameCount) => rlstructs.updateSound(ref, data, frameCount);

	/// Unload sound alias (does not deallocate sample data)
	void UnloadAlias() => rlstructs.unloadSoundAlias(ref);

	/// Play a sound
	void Play() => rlstructs.playSound(ref);

	/// Stop playing a sound
	void Stop() => rlstructs.stopSound(ref);

	/// Pause a sound
	void Pause() => rlstructs.pauseSound(ref);

	/// Resume a paused sound
	void Resume() => rlstructs.resumeSound(ref);

	/// Check if sound is currently playing
	bool IsPlaying() => rlstructs.isSoundPlaying(ref);

	/// Set volume for a sound (1.0 is max level)
	void SetVolume(double volume) => rlstructs.setSoundVolume(ref, volume.toDouble());

	/// Set pitch for a sound (1.0 is base level)
	void SetPitch(double pitch) => rlstructs.setSoundPitch(ref, pitch.toDouble());

	/// Set pan for a sound (-1.0 left, 0.0 center, 1.0 right)
	void SetPan(double pan) => rlstructs.setSoundPan(ref, pan.toDouble());

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.Sound>>((pointer) {
		rlstructs.unloadSound(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload sound
	@override
	void Free() {
		rlstructs.unloadSound(ref);
		super.Free();
	}
}