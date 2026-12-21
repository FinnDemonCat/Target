// dart format off
part of '../rlstructs.dart';

// RenderTexture, fbo for texture rendering
final class RenderTexture extends Struct {
	@Uint32() external int id;
	external Texture texture;
	external Texture depth;
}

typedef RenderTexture2D = RenderTexture;

typedef LoadRenderTextureC    = RenderTexture2D Function(Int32, Int32);
typedef LoadRenderTextureDart = RenderTexture2D Function(int, int);
final loadRenderTexture = rlDyLib.lookupFunction<LoadRenderTextureC, LoadRenderTextureDart>('LoadRenderTexture');

typedef UnloadRenderTextureC    = Void Function(RenderTexture2D);
typedef UnloadRenderTextureDart = void Function(RenderTexture2D);
final unloadRenderTexture = rlDyLib.lookupFunction<UnloadRenderTextureC, UnloadRenderTextureDart>('UnloadRenderTexture');

typedef LoadRenderTextureExC    = RenderTexture2D Function(Int32, Int32, Int32);
typedef LoadRenderTextureExDart = RenderTexture2D Function(int, int, int);
final loadRenderTextureEx = rlDyLib.lookupFunction<LoadRenderTextureExC, LoadRenderTextureExDart>('LoadRenderTextureEx');

typedef IsRenderTextureValidC    = Bool Function(RenderTexture2D);
typedef IsRenderTextureValidDart = bool Function(RenderTexture2D);
final isRenderTextureValid = rlDyLib.lookupFunction<IsRenderTextureValidC, IsRenderTextureValidDart>('IsRenderTextureValid');

