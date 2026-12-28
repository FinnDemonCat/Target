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

typedef GetGlyphInfoC    = GlyphInfo Function(Font, Int32);
typedef GetGlyphInfoDart = GlyphInfo Function(Font, int);
final getGlyphInfo = rlDyLib.lookupFunction<GetGlyphInfoC, GetGlyphInfoDart>('GetGlyphInfo');

typedef SetTextLineSpacingC    = Void Function(Int32);
typedef SetTextLineSpacingDart = void Function(int);
final setTextLineSpacing = rlDyLib.lookupFunction<SetTextLineSpacingC, SetTextLineSpacingDart>('SetTextLineSpacing');

typedef MeasureTextC    = Int32 Function(Pointer<Utf8>, Int32);
typedef MeasureTextDart = int Function(Pointer<Utf8>, int);
final measureText = rlDyLib.lookupFunction<MeasureTextC, MeasureTextDart>('MeasureText');

typedef MeasureTextExC    = Vector2 Function(Font, Pointer<Utf8>, Float, Float);
typedef MeasureTextExDart = Vector2 Function(Font, Pointer<Utf8>, double, double);
final measureTextEx = rlDyLib.lookupFunction<MeasureTextExC, MeasureTextExDart>('MeasureTextEx');

typedef MeasureTextCodepointsC    = Vector2 Function(Font, Pointer<Int32>, Int32, Float, Float);
typedef MeasureTextCodepointsDart = Vector2 Function(Font, Pointer<Int32>, int, double, double);
final measureTextCodepoints = rlDyLib.lookupFunction<MeasureTextCodepointsC, MeasureTextCodepointsDart>('MeasureTextCodepoints');

typedef GetGlyphIndexC    = Int32 Function(Font, Int32);
typedef GetGlyphIndexDart = int Function(Font, int);
final getGlyphIndex = rlDyLib.lookupFunction<GetGlyphIndexC, GetGlyphIndexDart>('GetGlyphIndex');

typedef GetGlyphAtlasRecC    = Rectangle Function(Font, Int32);
typedef GetGlyphAtlasRecDart = Rectangle Function(Font, int);
final getGlyphAtlasRec = rlDyLib.lookupFunction<GetGlyphAtlasRecC, GetGlyphAtlasRecDart>('GetGlyphAtlasRec');

typedef DrawFPSC    = Void Function(Int32, Int32);
typedef DrawFPSDart = void Function(int, int);
final drawFPS = rlDyLib.lookupFunction<DrawFPSC, DrawFPSDart>('DrawFPS');

typedef DrawTextC    = Void Function(Pointer<Utf8>, Int32, Int32, Int32, Color);
typedef DrawTextDart = void Function(Pointer<Utf8>, int, int, int, Color);
final drawText = rlDyLib.lookupFunction<DrawTextC, DrawTextDart>('DrawText');

typedef DrawTextExC    = Void Function(Font, Pointer<Utf8>, Vector2, Float, Float, Color);
typedef DrawTextExDart = void Function(Font, Pointer<Utf8>, Vector2, double, double, Color);
final drawTextEx = rlDyLib.lookupFunction<DrawTextExC, DrawTextExDart>('DrawTextEx');

typedef DrawTextProC    = Void Function(Font, Pointer<Utf8>, Vector2, Vector2, Float, Float, Float, Color);
typedef DrawTextProDart = void Function(Font, Pointer<Utf8>, Vector2, Vector2, double, double, double, Color);
final drawTextPro = rlDyLib.lookupFunction<DrawTextProC, DrawTextProDart>('DrawTextPro');

typedef DrawTextCodepointC    = Void Function(Font, Int32, Vector2, Float, Color);
typedef DrawTextCodepointDart = void Function(Font, int, Vector2, double, Color);
final drawTextCodepoint = rlDyLib.lookupFunction<DrawTextCodepointC, DrawTextCodepointDart>('DrawTextCodepoint');

typedef DrawTextCodepointsC    = Void Function(Font, Pointer<Int32>, Int32, Vector2, Float, Float, Color);
typedef DrawTextCodepointsDart = void Function(Font, Pointer<Int32>, int, Vector2, double, double, Color);
final drawTextCodepoints = rlDyLib.lookupFunction<DrawTextCodepointsC, DrawTextCodepointsDart>('DrawTextCodepoints');

