// dart format off
part of '../rlstructs.dart';

// Font, font texture and GlyphInfo array data
final class Font extends Struct {
	@Int32() external int baseSize;
	@Int32() external int glyphCount;
	@Int32() external int glyphPadding;
	external Texture2D texture;
}

typedef LoadFontC    = Font Function(Pointer<Utf8>);
typedef LoadFontDart = Font Function(Pointer<Utf8>);
final loadFont = rlDyLib.lookupFunction<LoadFontC, LoadFontDart>('LoadFont');

typedef UnloadFontC    = Void Function(Font);
typedef UnloadFontDart = void Function(Font);
final unloadFont = rlDyLib.lookupFunction<UnloadFontC, UnloadFontDart>('UnloadFont');

typedef GetFontDefaultC    = Font Function();
typedef GetFontDefaultDart = Font Function();
final getFontDefault = rlDyLib.lookupFunction<GetFontDefaultC, GetFontDefaultDart>('GetFontDefault');

typedef LoadFontExC    = Font Function(Pointer<Utf8>, Int32, Pointer<Int32>, Int32);
typedef LoadFontExDart = Font Function(Pointer<Utf8>, int, Pointer<Int32>, int);
final loadFontEx = rlDyLib.lookupFunction<LoadFontExC, LoadFontExDart>('LoadFontEx');

typedef LoadFontFromImageC    = Font Function(Image, Color, Int32);
typedef LoadFontFromImageDart = Font Function(Image, Color, int);
final loadFontFromImage = rlDyLib.lookupFunction<LoadFontFromImageC, LoadFontFromImageDart>('LoadFontFromImage');

typedef LoadFontFromMemoryC    = Font Function(Pointer<Utf8>, Pointer<Uint8>, Int32, Int32, Pointer<Int32>, Int32);
typedef LoadFontFromMemoryDart = Font Function(Pointer<Utf8>, Pointer<Uint8>, int, int, Pointer<Int32>, int);
final loadFontFromMemory = rlDyLib.lookupFunction<LoadFontFromMemoryC, LoadFontFromMemoryDart>('LoadFontFromMemory');

typedef IsFontValidC    = Bool Function(Font);
typedef IsFontValidDart = bool Function(Font);
final isFontValid = rlDyLib.lookupFunction<IsFontValidC, IsFontValidDart>('IsFontValid');

typedef GenImageFontAtlasC    = Image Function(Pointer<GlyphInfo>, Pointer<Rectangle>, Int32, Int32, Int32, Int32);
typedef GenImageFontAtlasDart = Image Function(Pointer<GlyphInfo>, Pointer<Rectangle>, int, int, int, int);
final genImageFontAtlas = rlDyLib.lookupFunction<GenImageFontAtlasC, GenImageFontAtlasDart>('GenImageFontAtlas');

typedef ExportFontAsCodeC    = Bool Function(Font, Pointer<Utf8>);
typedef ExportFontAsCodeDart = bool Function(Font, Pointer<Utf8>);
final exportFontAsCode = rlDyLib.lookupFunction<ExportFontAsCodeC, ExportFontAsCodeDart>('ExportFontAsCode');
