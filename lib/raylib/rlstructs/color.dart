// dart format off
// ignore_for_file: unused_element

part of '../rlstructs.dart';

typedef GetColorC    = Color Function(Uint32);
typedef GetColorDart = Color Function(int);
final getColor = rlDyLib.lookupFunction<GetColorC, GetColorDart>('GetColor');

typedef FadeC    = Color Function(Color, Float);
typedef FadeDart = Color Function(Color, double);
final fade = rlDyLib.lookupFunction<FadeC, FadeDart>('Fade');

typedef ColorFromNormalizedC    = Color Function(Vector4);
typedef ColorFromNormalizedDart = Color Function(Vector4);
final colorFromNormalized = rlDyLib.lookupFunction<ColorFromNormalizedC, ColorFromNormalizedDart>('ColorFromNormalized');

typedef ColorFromHSVC    = Color Function(Float, Float, Float);
typedef ColorFromHSVDart = Color Function(double, double, double);
final colorFromHSV = rlDyLib.lookupFunction<ColorFromHSVC, ColorFromHSVDart>('ColorFromHSV');

typedef ColorTintC    = Color Function(Color, Color);
typedef ColorTintDart = Color Function(Color, Color);
final colorTint = rlDyLib.lookupFunction<ColorTintC, ColorTintDart>('ColorTint');

typedef ColorBrightnessC    = Color Function(Color, Float);
typedef ColorBrightnessDart = Color Function(Color, double);
final colorBrightness = rlDyLib.lookupFunction<ColorBrightnessC, ColorBrightnessDart>('ColorBrightness');

typedef ColorContrastC    = Color Function(Color, Float);
typedef ColorContrastDart = Color Function(Color, double);
final colorContrast = rlDyLib.lookupFunction<ColorContrastC, ColorContrastDart>('ColorContrast');

typedef ColorAlphaC    = Color Function(Color, Float);
typedef ColorAlphaDart = Color Function(Color, double);
final colorAlpha = rlDyLib.lookupFunction<ColorAlphaC, ColorAlphaDart>('ColorAlpha');

typedef ColorAlphaBlendC    = Color Function(Color, Color, Color);
typedef ColorAlphaBlendDart = Color Function(Color, Color, Color);
final colorAlphaBlend = rlDyLib.lookupFunction<ColorAlphaBlendC, ColorAlphaBlendDart>('ColorAlphaBlend');

typedef ColorLerpC    = Color Function(Color, Color, Float);
typedef ColorLerpDart = Color Function(Color, Color, double);
final colorLerp = rlDyLib.lookupFunction<ColorLerpC, ColorLerpDart>('ColorLerp');

typedef GetPixelColorC    = Color Function(Pointer<Void>, Int32);
typedef GetPixelColorDart = Color Function(Pointer<Void>, int);
final getPixelColor = rlDyLib.lookupFunction<GetPixelColorC, GetPixelColorDart>('GetPixelColor');

typedef ColorIsEqualC    = Bool Function(Color, Color);
typedef ColorIsEqualDart = bool Function(Color, Color);
final colorIsEqual = rlDyLib.lookupFunction<ColorIsEqualC, ColorIsEqualDart>('ColorIsEqual');

typedef ColorToIntC    = Int32 Function(Color);
typedef ColorToIntDart = int Function(Color);
final colorToInt = rlDyLib.lookupFunction<ColorToIntC, ColorToIntDart>('ColorToInt');

typedef ColorNormalizeC    = Vector4 Function(Color);
typedef ColorNormalizeDart = Vector4 Function(Color);
final colorNormalize = rlDyLib.lookupFunction<ColorNormalizeC, ColorNormalizeDart>('ColorNormalize');

typedef ColorToHSVC    = Vector3 Function(Color);
typedef ColorToHSVDart = Vector3 Function(Color);
final colorToHSV = rlDyLib.lookupFunction<ColorToHSVC, ColorToHSVDart>('ColorToHSV');

typedef SetPixelColorC    = Void Function(Pointer<Void>, Color, Int32);
typedef SetPixelColorDart = void Function(Pointer<Void>, Color, int);
final setPixelColor = rlDyLib.lookupFunction<SetPixelColorC, SetPixelColorDart>('SetPixelColor');

typedef GetPixelDataSizeC    = Int32 Function(Int32, Int32, Int32);
typedef GetPixelDataSizeDart = int Function(int, int, int);
final getPixelDataSize = rlDyLib.lookupFunction<GetPixelDataSizeC, GetPixelDataSizeDart>('GetPixelDataSize');

// ======================================== Contained Class ========================================

/// Color, 4 components, R8G8B8A8 (32bit)
final class Color extends Struct {
	@Uint8() external int r;
	@Uint8() external int g;
	@Uint8() external int b;
	@Uint8() external int a;

  factory Color([int r = 0, int g = 0, int b = 0, int a = 255]) {
    return Struct.create<Color>()
      ..r = r
      ..g = g
      ..b = b
      ..a = a;
  }

	// ===================================== Named Constructors ======================================

	/// Get Color structure from hexadecimal value
	factory Color.FromHex(int hexValue) => getColor(hexValue);

	/// Get color with alpha applied, alpha goes from 0.0f to 1.0f
	factory Color.Fade(Color color, num alpha) => fade(color, alpha.toDouble());

	/// Get Color from normalized values [0..1]
	factory Color.FromNormalized(Vector4 normalized) => colorFromNormalized(normalized);

	/// Get a Color from HSV values, hue [0..360], saturation/value [0..1]
	factory Color.FromHSV(num hue, num saturation, num value) => colorFromHSV(hue.toDouble(), saturation.toDouble(), value.toDouble());

	/// Get color multiplied with another color
	factory Color.Tint(Color color, Color tint) => colorTint(color, tint);

	/// Get color with brightness correction, brightness factor goes from -1.0f to 1.0f
	factory Color.Brightness(Color color, num factor) => colorBrightness(color, factor.toDouble());

	/// Get color with contrast correction, contrast values between -1.0f and 1.0f
	factory Color.Contrast(Color color, num contrast) => colorContrast(color, contrast.toDouble());

	/// Get color with alpha applied, alpha goes from 0.0f to 1.0f
	factory Color.Alpha(Color color, num alpha) => colorAlpha(color, alpha.toDouble());

	/// Get src alpha-blended into dst color with tint
	factory Color.AlphaBlend(Color dst, Color src, Color tint) => colorAlphaBlend(dst, src, tint);

	/// Get color lerp interpolation between two colors, factor [0.0f..1.0f]
	factory Color.Lerp(Color color1, Color color2, num factor) => colorLerp(color1, color2, factor.toDouble());

	/// Get Color from a source pixel pointer of certain format
	factory Color.GetPixel(Pointer<Void> srcPtr, int format) => getPixelColor(srcPtr, format);

  factory Color.LIGHTGRAY()  => Color(200, 200, 200);
  factory Color.GRAY()       => Color(130, 130, 130);
  factory Color.DARKGRAY()   => Color( 80,  80,  80);
  factory Color.YELLOW()     => Color( 53, 249,   0);
  factory Color.GOLD()       => Color(255, 203,   0);
  factory Color.ORANGE()     => Color(255, 161,   0);
  factory Color.PINK()       => Color(255, 109, 194);
  factory Color.RED()        => Color(230,  41,  55);
  factory Color.MAROON()     => Color(190,  33,  55);
  factory Color.GREEN()      => Color(  0, 228,  48);
  factory Color.LIME()       => Color(  0, 158,  47);
  factory Color.DARKGREEN()  => Color(  0, 117,  44);
  factory Color.SKYBLUE()    => Color(102, 191, 255);
  factory Color.BLUE()       => Color(  0, 121, 241);
  factory Color.DARKBLUE()   => Color(  0,  82, 172);
  factory Color.VIOLET()     => Color(135,  60, 190);
  factory Color.DARKPURPLE() => Color(112,  31, 126);
  factory Color.BEIGE()      => Color(211, 176, 131);
  factory Color.BROWN()      => Color(127, 106,  79);
  factory Color.DARKBROWN()  => Color( 76,  63,  47);
  factory Color.WHITE()      => Color(255, 255, 255);
  factory Color.BLACK()      => Color(  0,   0,   0);
  factory Color.BLANK()      => Color(  0,   0,   0,   0); // Transparent
  factory Color.RAYWHITE()   => Color(245, 245, 245);

	// =========================================== Methods ===========================================

	/// Check if two colors are equal
	bool ColorIsEqual(Color col2) => colorIsEqual(this, col2);

	/// Get hexadecimal value for a Color (0xRRGGBBAA)
	int ColorToInt() => colorToInt(this);

	/// Get Color normalized as float [0..1]
	Vector4 ColorNormalize() => colorNormalize(this);

	/// Get HSV values for a Color, hue [0..360], saturation/value [0..1]
	Vector3 ColorToHSV() => colorToHSV(this);

	/// Set color formatted into destination pixel pointer
	void SetPixelColor(Pointer<Void> dstPtr, Color color, int format) => setPixelColor(dstPtr, color, format);

	/// Get pixel data size in bytes for certain format
	int GetPixelDataSize(int width, int height, int format) => getPixelDataSize(width, height, format);
}

