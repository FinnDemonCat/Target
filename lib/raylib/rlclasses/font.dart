// dart format off
part of '../rlclasses.dart';

class Font extends NativeWrapper<rlstructs.Font> implements Finalizable {
	rlstructs.Font get ref => pointer.ref;
	set ref(rlstructs.Font value) => pointer.ref = value;

	int get baseSize => ref.baseSize;
	int get glyphCount => ref.glyphCount;
	int get glyphPadding => ref.glyphPadding;
	Texture get texture => Texture._Recieve(ref.texture, IsOwner: false);

	set baseSize(int value) => ref.baseSize = value;
	set glyphCount(int value) => ref.glyphCount = value;
	set glyphPadding(int value) => ref.glyphPadding = value;
	set texture(Texture value) => ref.texture = value.ref;

	// ignore: unused_element_parameter, unused_element
	Font._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Font._Recieve(rlstructs.Font result): super(sizeOf<rlstructs.Font>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load font from file into GPU memory (VRAM)
	factory Font.LoadFont(String fileName) {
    return using(((arena) {
      rlstructs.Font result = rlstructs.loadFont(fileName.toNativeUtf8(allocator: arena));
    
      Font font = Font._Recieve(result);
      return font;
    }));
	}

	// ===================================== Named Constructors ======================================

	/// Get the default Font
	factory Font.Default() {
		rlstructs.Font result = rlstructs.getFontDefault();
	
		Font font = Font._Recieve(result);
		return font;
	}

	/// Load font from file with defined codepoints and generation size, use NULL for codepoints and 0 for codepointCount to load the default character set, font size is provided in pixels height
	factory Font.LoadEx(String fileName, int fontSize, List<int> codepoints) {
    return using((arena) {
      final codepointsPtr = arena.allocate<Int32>(sizeOf<Int32>() * codepoints.length);
      codepointsPtr.asTypedList(codepoints.length).setAll(0, codepoints);

      rlstructs.Font result = rlstructs.loadFontEx(fileName.toNativeUtf8(allocator: arena), fontSize, codepointsPtr, codepoints.length);
    
      Font font = Font._Recieve(result);
      return font;
    });
	}

	/// Load font from Image (XNA style)
	factory Font.LoadFromImage(Image image, rlstructs.Color key, int firstChar) {
		rlstructs.Font result = rlstructs.loadFontFromImage(image.ref, key, firstChar);
	
		Font font = Font._Recieve(result);
		return font;
	}

	/// Load font from memory buffer, fileType refers to extension: i.e. '.ttf'
	factory Font.LoadFromMemory(String fileType, Uint8List fileData, int fontSize, List<int> codepoints) {
    return using((arena) {
      final fileDataPtr = arena.allocate<Uint8>(sizeOf<Uint8>() * fileData.length);
      fileDataPtr.asTypedList(fileData.length).setAll(0, fileData);

      final codepointsPtr = arena.allocate<Int32>(sizeOf<Int32>() * codepoints.length);
      codepointsPtr.asTypedList(codepoints.length).setAll(0, codepoints);

      rlstructs.Font result = rlstructs.loadFontFromMemory(fileType.toNativeUtf8(allocator: arena), fileDataPtr, fileData.length, fontSize, codepointsPtr, codepoints.length);
    
      Font font = Font._Recieve(result);
      return font;
    });
	}

	// =========================================== Methods ===========================================

	/// Check if font is valid (font data loaded, WARNING: GPU texture not checked)
	bool IsFontValid() => rlstructs.isFontValid(ref);

	/// Generate image font atlas using chars info
	static Image GenImageFontAtlas(GlyphInfo glyphs, List<rlstructs.Rectangle> glyphRecs, int fontSize, int padding, int packMethod) {
    return using((arena) {
      final glyphRecsPtr = arena.allocate<rlstructs.Rectangle>(sizeOf<rlstructs.Rectangle>() * glyphRecs.length);
      for (int x = 0; x < glyphRecs.length; x++)
        glyphRecsPtr[x] = glyphRecs[x];

      return Image._Recieve(rlstructs.genImageFontAtlas(glyphs.pointer, glyphRecsPtr, glyphRecs.length, fontSize, padding, packMethod), IsOwner: false);
    });
  }

	/// Export font as code file, returns true on success
	bool ExportFontAsCode(Pointer<Utf8> fileName) => rlstructs.exportFontAsCode(ref, fileName);

  	/// Set vertical line spacing when drawing with line-breaks
	void SetTextLineSpacing(int spacing) => rlstructs.setTextLineSpacing(spacing);

	/// Measure string width for default font
	static int MeasureText(String text, int fontSize) => using((arena) => rlstructs.measureText(text.toNativeUtf8(allocator: arena), fontSize));

	/// Measure string size for Font
	rlstructs.Vector2 MeasureTextEx(String text, num fontSize, num spacing) => using((arena) => rlstructs.measureTextEx(ref, text.toNativeUtf8(allocator: arena), fontSize.toDouble(), spacing.toDouble()));

	/// Measure string size for an existing array of codepoints for Font
	rlstructs.Vector2 MeasureTextCodepoints(List<int> codepoints, num fontSize, num spacing) {
    return using((arena) {
      final codepointsPtr = arena.allocate<Int32>(sizeOf<Int32>() * codepoints.length);
      codepointsPtr.asTypedList(codepoints.length).setAll(0, codepoints);

      return rlstructs.measureTextCodepoints(ref, codepointsPtr, codepoints.length, fontSize.toDouble(), spacing.toDouble());
    });
  }

	/// Get glyph index position in font for a codepoint (unicode character), fallback to '?' if not found
	int GetGlyphIndex(int codepoint) => rlstructs.getGlyphIndex(ref, codepoint);

	/// Get glyph font info data for a codepoint (unicode character), fallback to '?' if not found
	GlyphInfo GetGlyphInfo(int codepoint) {
		rlstructs.GlyphInfo result = rlstructs.getGlyphInfo(ref, codepoint);
	
		GlyphInfo glyphInfo = GlyphInfo._Recieve(result);
		return glyphInfo;
	}

	/// Get glyph rectangle in font atlas for a codepoint (unicode character), fallback to '?' if not found
	rlstructs.Rectangle GetGlyphAtlasRec(int codepoint) => rlstructs.getGlyphAtlasRec(ref, codepoint);

	/// Draw current FPS
	void DrawFPS(int posX, int posY) => rlstructs.drawFPS(posX, posY);

	/// Draw text (using default font)
	void DrawText(String text, int posX, int posY, int fontSize, [rlstructs.Color? color]) => using((arena) => rlstructs.drawText(text.toNativeUtf8(allocator: arena), posX, posY, fontSize, color ?? rlstructs.Color.WHITE()));

	/// Draw text using font and additional parameters
	void DrawTextEx(String text, rlstructs.Vector2 position, num fontSize, num spacing, [rlstructs.Color? tint]) => using(((arena) => rlstructs.drawTextEx(ref, text.toNativeUtf8(allocator: arena), position, fontSize.toDouble(), spacing.toDouble(), rlstructs.Color.WHITE())));

	/// Draw text using Font and pro parameters (rotation)
	void DrawTextPro(String text, rlstructs.Vector2 position, rlstructs.Vector2 origin, num rotation, num fontSize, num spacing, [rlstructs.Color? tint]) => using(((arena) => rlstructs.drawTextPro(ref, text.toNativeUtf8(allocator: arena), position, origin, rotation.toDouble(), fontSize.toDouble(), spacing.toDouble(), rlstructs.Color.WHITE())));

	/// Draw one character (codepoint)
	void DrawTextCodepoint(int codepoint, rlstructs.Vector2 position, num fontSize, [rlstructs.Color? tint]) => rlstructs.drawTextCodepoint(ref, codepoint, position, fontSize.toDouble(), rlstructs.Color.WHITE());

	/// Draw multiple characters (codepoint)
	void DrawTextCodepoints(Pointer<Int32> codepoints, int codepointCount, rlstructs.Vector2 position, num fontSize, num spacing, [rlstructs.Color? tint]) => rlstructs.drawTextCodepoints(ref, codepoints, codepointCount, position, fontSize.toDouble(), spacing.toDouble(), rlstructs.Color.WHITE());

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.Font>>((pointer) {
		rlstructs.unloadFont(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload font from GPU memory (VRAM)
	@override
	void Free() {
		rlstructs.unloadFont(ref);
		super.Free();
	}
}
