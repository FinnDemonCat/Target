// dart format off
part of '../rlclasses.dart';


class Wave extends NativeWrapper<rlstructs.Wave> implements Finalizable {
	rlstructs.Wave get ref => pointer.ref;
	set ref(rlstructs.Wave value) => pointer.ref = value;

	/// Total number of frames (considering channels)
	int get frameCount => ref.frameCount;
	/// Frequency (samples per second)
	int get sampleRate => ref.sampleRate;
	/// Bit depth (bits per sample): 8, 16, 32 (24 not supported)
	int get sampleSize => ref.sampleSize;
	/// Number of channels (1-mono, 2-stereo, ...)
	int get channels => ref.channels;
	/// Buffer data pointer
	Pointer<Void> get data => ref.data;

	set frameCount(int value) => ref.frameCount = value;
	set sampleRate(int value) => ref.sampleRate = value;
	set sampleSize(int value) => ref.sampleSize = value;
	set channels(int value) => ref.channels = value;
	set data(Pointer<Void> value) => ref.data = value;

	// ignore: unused_element_parameter, unused_element
	Wave._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Wave._Recieve(rlstructs.Wave result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.Wave>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load wave data from file
	factory Wave(Pointer<Utf8> fileName) {
		rlstructs.Wave result = rlstructs.loadWave(fileName);
	
		Wave wave = Wave._Recieve(result);
		return wave;
	}

	// ===================================== Named Constructors ======================================

	/// Load wave from memory buffer, fileType refers to extension: i.e. '.wav'
	factory Wave.LoadFromMemory(String fileType, Uint8List fileData) {
    return using(((arena) {
      final fileDataPtr = arena.allocate<Uint8>(sizeOf<Uint8>() * fileData.length);
      fileDataPtr.asTypedList(fileData.length).setAll(0, fileData);

      rlstructs.Wave result = rlstructs.loadWaveFromMemory(fileType.toNativeUtf8(allocator: arena), fileDataPtr, fileData.length);
    
      Wave wave = Wave._Recieve(result);
      return wave;
    }));
	}

	// =========================================== Methods ===========================================

	/// Load samples data from wave as a 32bit float data array
	Pointer<Float> LoadSamples() => rlstructs.loadWaveSamples(ref);

	/// Unload samples data loaded with LoadWaveSamples()
	void UnloadSamples(Pointer<Float> samples) => rlstructs.unloadWaveSamples(samples);

	/// Check if wave data is valid (data loaded and parameters)
	bool IsValid() => rlstructs.isWaveValid(ref);

	/// Export wave data to file, returns true on success
	bool Export(String fileName) => using((arena) => rlstructs.exportWave(ref, fileName.toNativeUtf8(allocator: arena)));

	/// Export wave sample data to code (.h), returns true on success
	bool ExportAsCode(String fileName) => using((arena) => rlstructs.exportWaveAsCode(ref, fileName.toNativeUtf8(allocator: arena)));

	/// Copy a wave to a new wave
	Wave Copy() => Wave._Recieve(rlstructs.waveCopy(ref));

	/// Crop a wave to defined frames range
	void Crop(int initFrame, int finalFrame) => rlstructs.waveCrop(pointer, initFrame, finalFrame);

	/// Convert wave data to desired format
	void Format(int sampleRate, int sampleSize, int channels) => rlstructs.waveFormat(pointer, sampleRate, sampleSize, channels);

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.Wave>>((pointer) {
		rlstructs.unloadWave(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload wave data
	@override
	void Free() {
		rlstructs.unloadWave(ref);
		super.Free();
	}
}