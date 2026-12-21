// dart format off
part of '../rlclasses.dart';

class Shader extends NativeWrapper<rlstructs.Shader> implements Finalizable {
	rlstructs.Shader get ref => pointer.ref;
	set ref(rlstructs.Shader value) => pointer.ref = value;

	int get id => ref.id;
	Pointer<Int32> get locs => ref.locs;

	set id(int value) => ref.id = value;
	set locs(Pointer<Int32> value) => ref.locs = value;

	// ignore: unused_element_parameter, unused_element
	Shader._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Shader._Recieve(rlstructs.Shader result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.Shader>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

  // dart format on

  /// Load shader from files and bind default locations
  factory Shader.LoadShader(String? vsFileName, String? fsFileName) {
    return using((arena) {
      Pointer<Utf8> cvsFileName = (vsFileName != null)
          ? vsFileName.toNativeUtf8()
          : nullptr;
      Pointer<Utf8> cfsFileName = (fsFileName != null)
          ? fsFileName.toNativeUtf8()
          : nullptr;

      rlstructs.Shader result = rlstructs.loadShader(cvsFileName, cfsFileName);

      Shader shader = Shader._Recieve(result);
      return shader;
    });
  }

  // ===================================== Named Constructors ======================================

  /// Load shader from code strings and bind default locations
  factory Shader.LoadFromMemory(String vsCode, String fsCode) {
    return using((arena) {
      rlstructs.Shader result = rlstructs.loadShaderFromMemory(
        vsCode.toNativeUtf8(allocator: arena),
        fsCode.toNativeUtf8(allocator: arena),
      );

      Shader shader = Shader._Recieve(result);
      return shader;
    });
  }

  // =========================================== Methods ===========================================

  /// Check if shader is valid (loaded on GPU)
  bool IsShaderValid() => rlstructs.isShaderValid(ref);

  /// Get shader uniform location
  int GetShaderLocation(String uniformName) => using(
    (arena) => rlstructs.getShaderLocation(
      ref,
      uniformName.toNativeUtf8(allocator: arena),
    ),
  );

  /// Get shader attribute location
  int GetShaderLocationAttrib(String attribName) => using(
    (arena) => rlstructs.getShaderLocationAttrib(
      ref,
      attribName.toNativeUtf8(allocator: arena),
    ),
  );

  /// Set shader uniform value
  void SetValue(int locIndex, Object value, ShaderUniformDataType type) {
    if (value is int) {
      var tempPtr = malloc.allocate<Int32>(sizeOf<Int32>());
      tempPtr.value = value;
      rlstructs.setShaderValue(ref, locIndex, tempPtr.cast<Void>(), type.index);
    } else if (value is double) {
      var tempPtr = malloc.allocate<Float>(sizeOf<Float>());
      tempPtr.value = value;
      rlstructs.setShaderValue(ref, locIndex, tempPtr.cast<Void>(), type.index);
    } else if (value is rlstructs.Vector2) {
      using((arena) {
        final pointer = arena.allocate<rlstructs.Vector2>(
          sizeOf<rlstructs.Vector2>(),
        )..ref = value;

        rlstructs.setShaderValue(ref, locIndex, pointer.cast(), type.index);
      });
    } else if (value is rlstructs.Vector3) {
      using((arena) {
        final pointer = arena.allocate<rlstructs.Vector3>(
          sizeOf<rlstructs.Vector3>(),
        )..ref = value;

        rlstructs.setShaderValue(ref, locIndex, pointer.cast(), type.index);
      });
    } else if (value is rlstructs.Vector4) {
      using((arena) {
        final pointer = arena.allocate<rlstructs.Vector4>(
          sizeOf<rlstructs.Vector4>(),
        )..ref = value;

        rlstructs.setShaderValue(ref, locIndex, pointer.cast(), type.index);
      });
    } else
      return;
  }

  /// Set shader uniform value vector
  void SetShaderValueV(int locIndex, Object value, ShaderUniformDataType uniformType, int count) {
    if (value case rlstructs.Vector2 vector2) {
      using((arena) {
        final pointer = arena.allocate<rlstructs.Vector2>(
          sizeOf<rlstructs.Vector2>(),
        )..ref = vector2;
        rlstructs.setShaderValueV(ref, locIndex, pointer.cast(), uniformType.index, count);
      });
    } else if (value case rlstructs.Vector3 vector3) {
      using((arena) {
        final pointer = arena.allocate<rlstructs.Vector3>(
          sizeOf<rlstructs.Vector3>(),
        )..ref = vector3;
        rlstructs.setShaderValueV(ref, locIndex, pointer.cast(), uniformType.index, count);
      });
    } else if (value case rlstructs.Vector4 vector4) {
      using((arena) {
        final pointer = arena.allocate<rlstructs.Vector4>(
          sizeOf<rlstructs.Vector4>(),
        )..ref = vector4;
        rlstructs.setShaderValueV(ref, locIndex, pointer.cast(), uniformType.index, count);
      });
    }
  }

  /// Set shader uniform value (matrix 4x4)
  void SetShaderValueMatrix(int locIndex, rlstructs.Matrix mat) =>
      rlstructs.setShaderValueMatrix(ref, locIndex, mat);

  /// Set shader uniform value and bind the texture (sampler2d)
  void SetShaderValueTexture(int locIndex, Texture texture) =>
      rlstructs.setShaderValueTexture(ref, locIndex, texture.ref);

  // ========================================== Finalizer ==========================================

  static final _finalizer = Finalizer<Pointer<rlstructs.Shader>>((pointer) {
    rlstructs.unloadShader(pointer.ref);
    malloc.free(pointer);
  });

  /// Unload shader from GPU memory (VRAM)
  @override
  void Free() {
    rlstructs.unloadShader(ref);
    super.Free();
  }
}
