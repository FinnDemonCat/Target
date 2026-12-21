// dart format off
part of '../rlclasses.dart';


class AudioStream extends NativeWrapper<rlstructs.AudioStream> implements Finalizable {
	rlstructs.AudioStream get ref => pointer.ref;
	set ref(rlstructs.AudioStream value) => pointer.ref = value;

	/// Pointer to internal data used by the audio system
	Pointer<rlstructs.rAudioBuffer> get buffer => ref.buffer;
	/// Pointer to internal data processor, useful for audio effects
	Pointer<rlstructs.rAudioProcessor> get processor => ref.processor;
	/// Frequency (samples per second)
	int get sampleRate => ref.sampleRate;
	/// Bit depth (bits per sample): 8, 16, 32 (24 not supported)
	int get sampleSize => ref.sampleSize;
	/// Number of channels (1-mono, 2-stereo, ...)
	int get channels => ref.channels;

	set buffer(Pointer<rlstructs.rAudioBuffer> value) => ref.buffer = value;
	set processor(Pointer<rlstructs.rAudioProcessor> value) => ref.processor = value;
	set sampleRate(int value) => ref.sampleRate = value;
	set sampleSize(int value) => ref.sampleSize = value;
	set channels(int value) => ref.channels = value;

	// ignore: unused_element_parameter, unused_element
	AudioStream._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	AudioStream._Recieve(rlstructs.AudioStream result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.AudioStream>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load audio stream (to stream raw audio pcm data)
	factory AudioStream.LoadAudioStream(int sampleRate, int sampleSize, int channels) {
		rlstructs.AudioStream result = rlstructs.loadAudioStream(sampleRate, sampleSize, channels);
	
		AudioStream audioStream = AudioStream._Recieve(result);
		return audioStream;
	}

	// =========================================== Methods ===========================================

	/// Check if an audio stream is valid (buffers initialized)
	bool IsValid() => rlstructs.isAudioStreamValid(ref);

	/// Update audio stream buffers with data
	void Update(Pointer<Void> data, int frameCount) => rlstructs.updateAudioStream(ref, data, frameCount);

	/// Check if any audio stream buffers requires refill
	bool IsProcessed() => rlstructs.isAudioStreamProcessed(ref);

	/// Play audio stream
	void Play() => rlstructs.playAudioStream(ref);

	/// Pause audio stream
	void Pause() => rlstructs.pauseAudioStream(ref);

	/// Resume audio stream
	void Resume() => rlstructs.resumeAudioStream(ref);

	/// Check if audio stream is playing
	bool IsPlaying() => rlstructs.isAudioStreamPlaying(ref);

	/// Stop audio stream
	void Stop() => rlstructs.stopAudioStream(ref);

	/// Set volume for audio stream (1.0 is max level)
	void SetVolume(double volume) => rlstructs.setAudioStreamVolume(ref, volume);

	/// Set pitch for audio stream (1.0 is base level)
	void SetPitch(double pitch) => rlstructs.setAudioStreamPitch(ref, pitch);

	/// Set pan for audio stream (-1.0 left, 0.0 center, 1.0 right)
	void SetPan(double pan) => rlstructs.setAudioStreamPan(ref, pan);

	/// Default size for new audio streams
	void SetBufferSizeDefault(int size) => rlstructs.setAudioStreamBufferSizeDefault(size);

  NativeCallable<Void Function(Pointer<Void>, Uint32)>? _audioCallbackC;

	/// Audio thread callback to request new data
  /// 
  /// DEV NOTE 📜: it was defined a self [NativeCallable<Void Function(Pointer<Void>, Uint32)>] variable to
  /// 
  /// store the [NativeCallable], call [Free()] to close the [NativeCallable]
	void SetCallback(void Function(Pointer<Void> bufferData, int frames) callback) {
    _audioCallbackC = NativeCallable<rlstructs.AudioCallbackC>.listener(callback);

    rlstructs.setAudioStreamCallback(ref, _audioCallbackC!.nativeFunction);
  }

  NativeCallable<Void Function(Pointer<Void>, Uint32)>? _processorC;

  /// Attach audio stream processor to stream, receives frames x 2 samples as 'float' (stereo)
	void AttachProcessor(void Function(Pointer<Void> bufferData, int frames) processor) {
    _processorC = NativeCallable<rlstructs.AudioCallbackC>.listener(processor);

    rlstructs.attachAudioStreamProcessor(ref, _processorC!.nativeFunction);
  }

	/// Detach audio stream processor from stream
  /// 
  /// DEV NOTE 📜: Obfuscated parameter since it's saved in the class instance
	void DetachProcessor() {
    rlstructs.detachAudioStreamProcessor(ref, _audioCallbackC!.nativeFunction);
    _processorC?.close();
  }

  NativeCallable<Void Function(Pointer<Void>, Uint32)>? _mixedProcessorC;

	/// Attach audio stream processor to the entire audio pipeline, receives frames x 2 samples as 'float' (stereo)
	void AttachAudioMixedProcessor(void Function(Pointer<Void> bufferData, int frames) mixedProcessor) {
    _mixedProcessorC = NativeCallable<rlstructs.AudioCallbackC>.listener(mixedProcessor);

    rlstructs.attachAudioMixedProcessor(_mixedProcessorC!.nativeFunction);
  }

	/// Detach audio stream processor from the entire audio pipeline
  /// 
  /// DEV NOTE 📜: Obfuscated parameter since it's saved in the class instance
	void DetachAudioMixedProcessor() {
    rlstructs.detachAudioMixedProcessor(_mixedProcessorC!.nativeFunction);
    _mixedProcessorC?.close();
  }


	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.AudioStream>>((pointer) {
		rlstructs.unloadAudioStream(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload audio stream and free memory
	@override
	void Free() {
    _audioCallbackC?.close();
		rlstructs.unloadAudioStream(ref);
		super.Free();
	}
}