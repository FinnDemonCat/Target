// dart format off
part of '../rlclasses.dart';

typedef RenderTexture2D = RenderTexture;

class RenderTexture extends NativeWrapper<rlstructs.RenderTexture> implements Finalizable {
	rlstructs.RenderTexture get ref => pointer.ref;
	set ref(rlstructs.RenderTexture value) => pointer.ref = value;

	int get id => ref.id;
	Texture get texture => Texture._Recieve(ref.texture, IsOwner: false);
	Texture get depth => Texture._Recieve(ref.depth, IsOwner: false);

	set id(int value) => ref.id = value;
	set texture(Texture value) => ref.texture = value.ref;
	set depth(Texture value) => ref.depth = value.ref;

  int get width => ref.texture.width;
  int get height => ref.texture.height;

	// ignore: unused_element_parameter, unused_element
	RenderTexture._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	RenderTexture._Recieve(rlstructs.RenderTexture result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.RenderTexture>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load texture for rendering (framebuffer)
	factory RenderTexture(int width, int height) {
		rlstructs.RenderTexture2D result = rlstructs.loadRenderTexture(width, height);
	
		RenderTexture2D renderTexture2D = RenderTexture2D._Recieve(result);
		return renderTexture2D;
	}

	// ===================================== Named Constructors ======================================

	/// Load texture for rendering (framebuffer), with specific format
	factory RenderTexture.LoadEx(int width, int height, int format) {
		rlstructs.RenderTexture2D result = rlstructs.loadRenderTextureEx(width, height, format);
	
		RenderTexture2D renderTexture2D = RenderTexture2D._Recieve(result);
		return renderTexture2D;
	}

	// =========================================== Methods ===========================================

	/// Check if render texture is valid (loaded in GPU)
	bool IsRenderTextureValid(rlstructs.RenderTexture2D target) => rlstructs.isRenderTextureValid(target);

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.RenderTexture>>((pointer) {
		rlstructs.unloadRenderTexture(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload render texture from GPU memory (VRAM)
	@override
	void Free() {
		rlstructs.unloadRenderTexture(ref);
    super.Free();
	}
}
