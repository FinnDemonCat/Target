// dart format off
part of '../rlstructs.dart';

// Texture, tex data stored in GPU memory (VRAM)
final class Texture extends Struct {
	@Uint32() external int id;
	@Int32() external int width;
	@Int32() external int height;
	@Int32() external int mipmaps;
	@Int32() external int format;
}

typedef Texture2D = Texture;
typedef TextureCubemap = Texture;

typedef LoadTextureC    = Texture2D Function(Pointer<Utf8>);
typedef LoadTextureDart = Texture2D Function(Pointer<Utf8>);
final loadTexture = rlDyLib.lookupFunction<LoadTextureC, LoadTextureDart>('LoadTexture');

typedef UnloadTextureC    = Void Function(Texture2D);
typedef UnloadTextureDart = void Function(Texture2D);
final unloadTexture = rlDyLib.lookupFunction<UnloadTextureC, UnloadTextureDart>('UnloadTexture');

typedef LoadTextureFromImageC    = Texture2D Function(Image);
typedef LoadTextureFromImageDart = Texture2D Function(Image);
final loadTextureFromImage = rlDyLib.lookupFunction<LoadTextureFromImageC, LoadTextureFromImageDart>('LoadTextureFromImage');

typedef LoadTextureCubemapC    = TextureCubemap Function(Image, Int32);
typedef LoadTextureCubemapDart = TextureCubemap Function(Image, int);
final loadTextureCubemap = rlDyLib.lookupFunction<LoadTextureCubemapC, LoadTextureCubemapDart>('LoadTextureCubemap');

typedef IsTextureValidC    = Bool Function(Texture2D);
typedef IsTextureValidDart = bool Function(Texture2D);
final isTextureValid = rlDyLib.lookupFunction<IsTextureValidC, IsTextureValidDart>('IsTextureValid');

typedef UpdateTextureC    = Void Function(Texture2D, Pointer<Void>);
typedef UpdateTextureDart = void Function(Texture2D, Pointer<Void>);
final updateTexture = rlDyLib.lookupFunction<UpdateTextureC, UpdateTextureDart>('UpdateTexture');

typedef UpdateTextureRecC    = Void Function(Texture2D, Rectangle, Pointer<Void>);
typedef UpdateTextureRecDart = void Function(Texture2D, Rectangle, Pointer<Void>);
final updateTextureRec = rlDyLib.lookupFunction<UpdateTextureRecC, UpdateTextureRecDart>('UpdateTextureRec');

typedef GenTextureMipmapsC    = Void Function(Pointer<Texture2D>);
typedef GenTextureMipmapsDart = void Function(Pointer<Texture2D>);
final genTextureMipmaps = rlDyLib.lookupFunction<GenTextureMipmapsC, GenTextureMipmapsDart>('GenTextureMipmaps');

typedef SetTextureFilterC    = Void Function(Texture2D, Int32);
typedef SetTextureFilterDart = void Function(Texture2D, int);
final setTextureFilter = rlDyLib.lookupFunction<SetTextureFilterC, SetTextureFilterDart>('SetTextureFilter');

typedef SetTextureWrapC    = Void Function(Texture2D, Int32);
typedef SetTextureWrapDart = void Function(Texture2D, int);
final setTextureWrap = rlDyLib.lookupFunction<SetTextureWrapC, SetTextureWrapDart>('SetTextureWrap');

typedef DrawTextureC    = Void Function(Texture2D, Int32, Int32, Color);
typedef DrawTextureDart = void Function(Texture2D, int, int, Color);
final drawTexture = rlDyLib.lookupFunction<DrawTextureC, DrawTextureDart>('DrawTexture');

typedef DrawTextureVC    = Void Function(Texture2D, Vector2, Color);
typedef DrawTextureVDart = void Function(Texture2D, Vector2, Color);
final drawTextureV = rlDyLib.lookupFunction<DrawTextureVC, DrawTextureVDart>('DrawTextureV');

typedef DrawTextureExC    = Void Function(Texture2D, Vector2, Float, Float, Color);
typedef DrawTextureExDart = void Function(Texture2D, Vector2, double, double, Color);
final drawTextureEx = rlDyLib.lookupFunction<DrawTextureExC, DrawTextureExDart>('DrawTextureEx');

typedef DrawTextureRecC    = Void Function(Texture2D, Rectangle, Vector2, Color);
typedef DrawTextureRecDart = void Function(Texture2D, Rectangle, Vector2, Color);
final drawTextureRec = rlDyLib.lookupFunction<DrawTextureRecC, DrawTextureRecDart>('DrawTextureRec');

typedef DrawTextureProC    = Void Function(Texture2D, Rectangle, Rectangle, Vector2, Float, Color);
typedef DrawTextureProDart = void Function(Texture2D, Rectangle, Rectangle, Vector2, double, Color);
final drawTexturePro = rlDyLib.lookupFunction<DrawTextureProC, DrawTextureProDart>('DrawTexturePro');

typedef DrawTextureNPatchC    = Void Function(Texture2D, NPatchInfo, Rectangle, Vector2, Float, Color);
typedef DrawTextureNPatchDart = void Function(Texture2D, NPatchInfo, Rectangle, Vector2, double, Color);
final drawTextureNPatch = rlDyLib.lookupFunction<DrawTextureNPatchC, DrawTextureNPatchDart>('DrawTextureNPatch');

typedef SetShapesTextureC    = Void Function(Texture2D, Rectangle);
typedef SetShapesTextureDart = void Function(Texture2D, Rectangle);
final setShapesTexture = rlDyLib.lookupFunction<SetShapesTextureC, SetShapesTextureDart>('SetShapesTexture');

typedef GetShapesTextureC    = Texture2D Function();
typedef GetShapesTextureDart = Texture2D Function();
final getShapesTexture = rlDyLib.lookupFunction<GetShapesTextureC, GetShapesTextureDart>('GetShapesTexture');

typedef GetShapesTextureRectangleC    = Rectangle Function();
typedef GetShapesTextureRectangleDart = Rectangle Function();
final getShapesTextureRectangle = rlDyLib.lookupFunction<GetShapesTextureRectangleC, GetShapesTextureRectangleDart>('GetShapesTextureRectangle');
