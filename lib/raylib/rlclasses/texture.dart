// dart format off
part of '../rlclasses.dart';

typedef TextureCubemap = Texture;

class Texture extends NativeWrapper<rlstructs.Texture> implements Finalizable {
	rlstructs.Texture get ref => pointer.ref;
	set ref(rlstructs.Texture value) => pointer.ref = value;

	int get id => ref.id;
	int get width => ref.width;
	int get height => ref.height;
	int get mipmaps => ref.mipmaps;
	int get format => ref.format;

	set id(int value) => ref.id = value;
	set width(int value) => ref.width = value;
	set height(int value) => ref.height = value;
	set mipmaps(int value) => ref.mipmaps = value;
	set format(int value) => ref.format = value;

	// ignore: unused_element_parameter, unused_element
	Texture._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Texture._Recieve(rlstructs.Texture result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.Texture>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load texture from file into GPU memory (VRAM)
	factory Texture.LoadTexture(Pointer<Utf8> fileName) {
		rlstructs.Texture result = rlstructs.loadTexture(fileName);
	
		Texture texture = Texture._Recieve(result);
		return texture;
	}

	// ===================================== Named Constructors ======================================

	/// Load texture from image data
	factory Texture.LoadTextureFromImage(rlstructs.Image image) {
		rlstructs.Texture result = rlstructs.loadTextureFromImage(image);
	
		Texture texture = Texture._Recieve(result);
		return texture;
	}

  	/// Load cubemap from image, multiple image cubemap layouts supported
	TextureCubemap LoadCubemap(rlstructs.Image image, int layout) {
		rlstructs.Texture result = rlstructs.loadTextureCubemap(image, layout);
	
		TextureCubemap textureCubemap = Texture._Recieve(result);
		return textureCubemap;
	}

	// =========================================== Methods ===========================================

	/// Check if texture is valid (loaded in GPU)
	bool IsTextureValid(rlstructs.Texture2D texture) => rlstructs.isTextureValid(texture);

	/// Update GPU texture with new data (pixels should be able to fill texture)
	void UpdateTexture(rlstructs.Texture2D texture, Pointer<Void> pixels) => rlstructs.updateTexture(texture, pixels);

	/// Update GPU texture rectangle with new data (pixels and rec should fit in texture)
	void UpdateTextureRec(rlstructs.Texture2D texture, rlstructs.Rectangle rec, Pointer<Void> pixels) => rlstructs.updateTextureRec(texture, rec, pixels);

	/// Generate GPU mipmaps for a texture
	void GenTextureMipmaps(Texture texture) => rlstructs.genTextureMipmaps(texture.pointer);

	/// Set texture scaling filter mode
	void SetTextureFilter(rlstructs.Texture2D texture, int filter) => rlstructs.setTextureFilter(texture, filter);

	/// Set texture wrapping mode
	void SetTextureWrap(rlstructs.Texture2D texture, int wrap) => rlstructs.setTextureWrap(texture, wrap);

	/// Draw a Texture2D
	void DrawTexture(rlstructs.Texture2D texture, int posX, int posY, rlstructs.Color tint) => rlstructs.drawTexture(texture, posX, posY, tint);

	/// Draw a Texture2D with position defined as Vector2
	void DrawTextureV(rlstructs.Texture2D texture, rlstructs.Vector2 position, rlstructs.Color tint) => rlstructs.drawTextureV(texture, position, tint);

	/// Draw a Texture2D with rotation and scale
	void DrawTextureEx(rlstructs.Texture2D texture, rlstructs.Vector2 position, double rotation, double scale, rlstructs.Color tint) => rlstructs.drawTextureEx(texture, position, rotation.toDouble(), scale.toDouble(), tint);

	/// Draw a part of a texture defined by a rectangle
	void DrawTextureRec(rlstructs.Texture2D texture, rlstructs.Rectangle rec, rlstructs.Vector2 position, rlstructs.Color tint) => rlstructs.drawTextureRec(texture, rec, position, tint);

	/// Draw a part of a texture defined by a source rectangle to destination rectangle, with scaling and rotation
	void DrawTexturePro(rlstructs.Texture2D texture, rlstructs.Rectangle srcrec, rlstructs.Rectangle dstrec, rlstructs.Vector2 origin, double rotation, rlstructs.Color tint) => rlstructs.drawTexturePro(texture, srcrec, dstrec, origin, rotation.toDouble(), tint);

	/// Draw a texture (or part of it) that stretches or shrinks nicely
	void DrawTextureNPatch(rlstructs.Texture2D texture, rlstructs.NPatchInfo nPatchInfo, rlstructs.Rectangle dstrec, rlstructs.Vector2 origin, double rotation, rlstructs.Color tint) => rlstructs.drawTextureNPatch(texture, nPatchInfo, dstrec, origin, rotation.toDouble(), tint);

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.Texture>>((pointer) {
		rlstructs.unloadTexture(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload texture from GPU memory (VRAM)
	@override
	void Free() {
		rlstructs.unloadTexture(ref);
    super.Free();
	}
}