// dart format off
part of '../rlclasses.dart';

class GlyphInfo extends NativeWrapper<rlstructs.GlyphInfo> implements Finalizable {
	rlstructs.GlyphInfo get ref => pointer.ref;
	set ref(rlstructs.GlyphInfo value) => pointer.ref = value;

	int get value => ref.value;
	int get offsetX => ref.offsetX;
	int get offsetY => ref.offsetY;
	int get advanceX => ref.advanceX;
	Image get image => Image._Recieve(ref.image, IsOwner: false);

	set value(int value) => ref.value = value;
	set offsetX(int value) => ref.offsetX = value;
	set offsetY(int value) => ref.offsetY = value;
	set advanceX(int value) => ref.advanceX = value;
	set image(Image value) => ref.image = value.ref;

	// ignore: unused_element_parameter, unused_element
	GlyphInfo._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, (pointer, length), detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	GlyphInfo._Recieve(rlstructs.GlyphInfo result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.GlyphInfo>()) {
		ref = result;
		_finalizer.attach(this, (pointer, length), detach: this);
	}

	/// Load font data for further use
	factory GlyphInfo.LoadFontDataLoadFontData(Uint8List fileData, fontSize, List<int> codepoint, int type) {
    return using((arena) {
      final fileDataPtr = arena.allocate<Uint8>(sizeOf<Uint8>() * fileData.length);
      fileDataPtr.asTypedList(fileData.length).setAll(0, fileData);

      final codepointsPtr = arena.allocate<Int32>(sizeOf<Int32>() * codepoint.length);
      codepointsPtr.asTypedList(codepoint.length).setAll(0, codepoint);

      final glyphCount = arena.allocate<Int32>(sizeOf<Int32>())..value = 0;
      final fontData = rlstructs.loadFontData(fileDataPtr, fileData.length, fontSize, codepointsPtr, codepoint.length, type, glyphCount);

      return GlyphInfo._Encapsulate(fontData, length: glyphCount.value);
    });
  }

	// ===================================== Named Constructors ======================================

	/// Get glyph font info data for a codepoint (unicode character), fallback to '?' if not found
	factory GlyphInfo.GetInfo(rlstructs.Font font, int codepoint) {
		rlstructs.GlyphInfo result = rlstructs.getGlyphInfo(font, codepoint);
	
		GlyphInfo glyphInfo = GlyphInfo._Recieve(result);
		return glyphInfo;
	}

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<(Pointer<rlstructs.GlyphInfo>, int)>((glyphinfo) {
		rlstructs.unloadFontData(glyphinfo.$1, glyphinfo.$2);
		// malloc.free(glyphinfo.$1);
	});

	/// Unload font chars info data (RAM)
	@override
	void Free() {
		rlstructs.unloadFontData(pointer, length);
		super.Free();
	}
}