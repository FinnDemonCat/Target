// dart format off
part of '../rlstructs.dart';

typedef LoadFontDataC    = Pointer<GlyphInfo> Function(Pointer<Uint8>, Int32, Int32, Pointer<Int32>, Int32, Int32, Pointer<Int32>);
typedef LoadFontDataDart = Pointer<GlyphInfo> Function(Pointer<Uint8>, int, int, Pointer<Int32>, int, int, Pointer<Int32>);
final loadFontData = rlDyLib.lookupFunction<LoadFontDataC, LoadFontDataDart>('LoadFontData');

typedef UnloadFontDataC    = Void Function(Pointer<GlyphInfo>, Int32);
typedef UnloadFontDataDart = void Function(Pointer<GlyphInfo>, int);
final unloadFontData = rlDyLib.lookupFunction<UnloadFontDataC, UnloadFontDataDart>('UnloadFontData');

// ======================================== Contained Class ========================================

/// GlyphInfo, font characters glyphs info
final class GlyphInfo extends Struct {
	@Int32() external int value;
	@Int32() external int offsetX;
	@Int32() external int offsetY;
	@Int32() external int advanceX;
	external Image image;
}