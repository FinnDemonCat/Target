// dart format off
part of '../rlstructs.dart';

final class Shader extends Struct {
	@Uint32() external int id;
	external Pointer<Int32> locs;
}

typedef LoadShaderC    = Shader Function(Pointer<Utf8>, Pointer<Utf8>);
typedef LoadShaderDart = Shader Function(Pointer<Utf8>, Pointer<Utf8>);
final loadShader = rlDyLib.lookupFunction<LoadShaderC, LoadShaderDart>('LoadShader');

typedef UnloadShaderC    = Void Function(Shader);
typedef UnloadShaderDart = void Function(Shader);
final unloadShader = rlDyLib.lookupFunction<UnloadShaderC, UnloadShaderDart>('UnloadShader');

typedef LoadShaderFromMemoryC    = Shader Function(Pointer<Utf8>, Pointer<Utf8>);
typedef LoadShaderFromMemoryDart = Shader Function(Pointer<Utf8>, Pointer<Utf8>);
final loadShaderFromMemory = rlDyLib.lookupFunction<LoadShaderFromMemoryC, LoadShaderFromMemoryDart>('LoadShaderFromMemory');

typedef IsShaderValidC    = Bool Function(Shader);
typedef IsShaderValidDart = bool Function(Shader);
final isShaderValid = rlDyLib.lookupFunction<IsShaderValidC, IsShaderValidDart>('IsShaderValid');

typedef GetShaderLocationC    = Int32 Function(Shader, Pointer<Utf8>);
typedef GetShaderLocationDart = int Function(Shader, Pointer<Utf8>);
final getShaderLocation = rlDyLib.lookupFunction<GetShaderLocationC, GetShaderLocationDart>('GetShaderLocation');

typedef GetShaderLocationAttribC    = Int32 Function(Shader, Pointer<Utf8>);
typedef GetShaderLocationAttribDart = int Function(Shader, Pointer<Utf8>);
final getShaderLocationAttrib = rlDyLib.lookupFunction<GetShaderLocationAttribC, GetShaderLocationAttribDart>('GetShaderLocationAttrib');

typedef SetShaderValueC    = Void Function(Shader, Int32, Pointer<Void>, Int32);
typedef SetShaderValueDart = void Function(Shader, int, Pointer<Void>, int);
final setShaderValue = rlDyLib.lookupFunction<SetShaderValueC, SetShaderValueDart>('SetShaderValue');

typedef SetShaderValueVC    = Void Function(Shader, Int32, Pointer<Void>, Int32, Int32);
typedef SetShaderValueVDart = void Function(Shader, int, Pointer<Void>, int, int);
final setShaderValueV = rlDyLib.lookupFunction<SetShaderValueVC, SetShaderValueVDart>('SetShaderValueV');

typedef SetShaderValueMatrixC    = Void Function(Shader, Int32, Matrix);
typedef SetShaderValueMatrixDart = void Function(Shader, int, Matrix);
final setShaderValueMatrix = rlDyLib.lookupFunction<SetShaderValueMatrixC, SetShaderValueMatrixDart>('SetShaderValueMatrix');

typedef SetShaderValueTextureC    = Void Function(Shader, Int32, Texture2D);
typedef SetShaderValueTextureDart = void Function(Shader, int, Texture2D);
final setShaderValueTexture = rlDyLib.lookupFunction<SetShaderValueTextureC, SetShaderValueTextureDart>('SetShaderValueTexture');
