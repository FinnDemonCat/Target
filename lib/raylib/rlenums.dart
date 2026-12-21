// dart format off

/// System/Window config flags
///
/// NOTE: Every bit registers one state (use it with bit masks)
///
/// By default all flags are set to 0
enum WinFlags {
  /// Set to try enabling V-Sync on GPU
  VSYNC_HINT(0x00000040),
  /// Set to run program in fullscreen
  FULLSCREEN_MODE(0x00000002),
  /// Set to allow resizable window
  RESIZABLE(0x00000004),
  /// Set to disable window decoration (frame and buttons)
  UNDECORATED(0x00000008),
  /// Set to allow transparent framebuffer
  TRANSPARENT(0x00000010),
  /// Set to try enabling MSAA 4X
  MSAA_4X_HINT(0x00000020),
  /// Set to hide window
  HIDDEN(0x00000080),
  /// Set to allow windows running while minimized
  ALWAYS_RUN(0x00000100),
  /// Set to minimize window (iconify)
  MINIMIZED(0x00000200),
  /// Set to maximize window (expanded to monitor)
  MAXIMIZED(0x00000400),
  /// Set to window non focused
  UNFOCUSED(0x00000800),
  /// Set to window always on top
  TOPMOST(0x00001000),
  /// Set to support HighDPI
  HIGHDPI(0x00002000),
  /// Set to support mouse passthrough only supported when FLAG_WINDOW_UNDECORATED
  MOUSE_PASSTHROUGH(0x00004000),
  /// Set to run program in borderless windowed mode
  BORDERLESS_WINDOWED_MODE(0x00008000),
  /// Set to try enabling interlaced video format (for V3D)
  INTERLACED_HINT(0x00010000);

  final int flag;
  const WinFlags(this.flag);
}

/// Trace log level
/// NOTE: Organized by priority level
enum TraceLogLevel {
  /// Display all logs
  ALL,
  /// Trace logging, intended for internal use only
  TRACE,
  /// Debug logging, used for internal debugging, it should be disabled on release builds
  DEBUG,
  /// Info logging, used for program execution info
  INFO,
  /// Warning logging, used on recoverable failures
  WARNING,
  /// Error logging, used on unrecoverable failures
  ERROR,
  /// Fatal logging, used to abort program: exit(EXIT_FAILURE)
  FATAL,
  /// Disable logging
  NONE,
}

/// Keyboard keys (US keyboard layout)
///
/// NOTE: Use [getKeyPressed] to allow redefining required keys for alternative layouts.
enum Key {
  NULL(0),
  // Alphanumeric keys
  /// Key: '
  APOSTROPHE(39),
  /// Key: ,
  COMMA(44),
  /// Key: -
  MINUS(45),
  /// Key: .
  PERIOD(46),
  /// Key: /
  SLASH(47),
  /// Key: 0
  ZERO(48),
  /// Key: 1
  ONE(49),
  /// Key: 2
  TWO(50),
  /// Key: 3
  THREE(51),
  /// Key: 4
  FOUR(52),
  /// Key: 5
  FIVE(53),
  /// Key: 6
  SIX(54),
  /// Key: 7
  SEVEN(55),
  /// Key: 8
  EIGHT(56),
  /// Key: 9
  NINE(57),
  /// Key: ;
  SEMICOLON(59),
  /// Key: =
  EQUAL(61),
  /// Key: A | a
  A(65),
  /// Key: B | b
  B(66),
  /// Key: C | c
  C(67),
  /// Key: D | d
  D(68),
  /// Key: E | e
  E(69),
  /// Key: F | f
  F(70),
  /// Key: G | g
  G(71),
  /// Key: H | h
  H(72),
  /// Key: I | i
  I(73),
  /// Key: J | j
  J(74),
  /// Key: K | k
  K(75),
  /// Key: L | l
  L(76),
  /// Key: M | m
  M(77),
  /// Key: N | n
  N(78),
  /// Key: O | o
  O(79),
  /// Key: P | p
  P(80),
  /// Key: Q | q
  Q(81),
  /// Key: R | r
  R(82),
  /// Key: S | s
  S(83),
  /// Key: T | t
  T(84),
  /// Key: U | u
  U(85),
  /// Key: V | v
  V(86),
  /// Key: W | w
  W(87),
  /// Key: X | x
  X(88),
  /// Key: Y | y
  Y(89),
  /// Key: Z | z
  Z(90),
  /// Key: [
  LEFT_BRACKET(91),
  /// Key: '\'
  BACKSLASH(92),
  /// Key: ]
  RIGHT_BRACKET(93),
  /// Key: `
  GRAVE(96),

  // Function keys
  /// Key: Space
  SPACE(32),
  /// Key: Esc
  ESCAPE(256),
  /// Key: Enter
  ENTER(257),
  /// Key: Tab
  TAB(258),
  /// Key: Backspace
  BACKSPACE(259),
  /// Key: Ins
  INSERT(260),
  /// Key: Del
  DELETE(261),
  /// Key: Cursor right
  RIGHT(262),
  /// Key: Cursor left
  LEFT(263),
  /// Key: Cursor down
  DOWN(264),
  /// Key: Cursor up
  UP(265),
  /// Key: Page up
  PAGE_UP(266),
  /// Key: Page down
  PAGE_DOWN(267),
  /// Key: Home
  HOME(268),
  /// Key: End
  END(269),
  /// Key: Caps lock
  CAPS_LOCK(280),
  /// Key: Scroll down
  SCROLL_LOCK(281),
  /// Key: Num lock
  NUM_LOCK(282),
  /// Key: Print screen
  PRINT_SCREEN(283),
  /// Key: Pause
  PAUSE(284),
  /// Key: F1
  F1(290),
  /// Key: F2
  F2(291),
  /// Key: F3
  F3(292),
  /// Key: F4
  F4(293),
  /// Key: F5
  F5(294),
  /// Key: F6
  F6(295),
  /// Key: F7
  F7(296),
  /// Key: F8
  F8(297),
  /// Key: F9
  F9(298),
  /// Key: F10
  F10(299),
  /// Key: F11
  F11(300),
  /// Key: F12
  F12(301),
  /// Key: Shift left
  LEFT_SHIFT(340),
  /// Key: Control left
  LEFT_CONTROL(341),
  /// Key: Alt left
  LEFT_ALT(342),
  /// Key: Super left
  LEFT_SUPER(343),
  /// Key: Shift right
  RIGHT_SHIFT(344),
  /// Key: Control right
  RIGHT_CONTROL(345),
  /// Key: Alt right
  RIGHT_ALT(346),
  /// Key: Super right
  RIGHT_SUPER(347),
  /// Key: KB menu
  KB_MENU(348),

  // Keypad keys
  /// Key: Keypad 0
  KP_0(320),
  /// Key: Keypad 1
  KP_1(321),
  /// Key: Keypad 2
  KP_2(322),
  /// Key: Keypad 3
  KP_3(323),
  /// Key: Keypad 4
  KP_4(324),
  /// Key: Keypad 5
  KP_5(325),
  /// Key: Keypad 6
  KP_6(326),
  /// Key: Keypad 7
  KP_7(327),
  /// Key: Keypad 8
  KP_8(328),
  /// Key: Keypad 9
  KP_9(329),
  /// Key: Keypad .
  KP_DECIMAL(330),
  /// Key: Keypad /
  KP_DIVIDE(331),
  /// Key: Keypad *
  KP_MULTIPLY(332),
  /// Key: Keypad -
  KP_SUBTRACT(333),
  /// Key: Keypad +
  KP_ADD(334),
  /// Key: Keypad Enter
  KP_ENTER(335),
  /// Key: Keypad =
  KP_EQUAL(336),

  // Android key buttons
  /// Key: Android back button
  BACK(4),
  /// Key: Android menu button
  MENU(5),
  /// Key: Android volume up button
  VOLUME_UP(24),
  /// Key: Android volume down button
  VOLUME_DOWN(25);

  final int value;
  const Key(this.value);
}

/// Add backwards compatibility support for deprecated names
final int MOUSE_LEFT_BUTTON = MouseButton.LEFT.index;
final int MOUSE_RIGHT_BUTTON = MouseButton.RIGHT.index;
final int MOUSE_MIDDLE_BUTTON = MouseButton.MIDDLE.index;

/// Mouse buttons
enum MouseButton {
  /// Mouse button left
  LEFT,
  /// Mouse button right
  RIGHT,
  /// Mouse button middle (pressed wheel)
  MIDDLE,
  /// Mouse button side (advanced mouse device)
  SIDE,
  /// Mouse button extra (advanced mouse device)
  EXTRA,
  /// Mouse button forward (advanced mouse device)
  FORWARD,
  /// Mouse button back (advanced mouse device)
  BACK,
}

/// Mouse cursor
enum MouseCursor {
  /// Default pointer shape
  DEFAULT,
  /// Arrow shape
  ARROW,
  /// Text writing cursor shape
  IBEAM,
  /// Cross shape
  CROSSHAIR,
  /// Pointing hand cursor
  POINTING_HAND,
  /// Horizontal resize/move arrow shape
  RESIZE_EW,
  /// Vertical resize/move arrow shape
  RESIZE_NS,
  /// Top-left to bottom-right diagonal resize/move arrow shape
  RESIZE_NWSE,
  /// The top-right to bottom-left diagonal resize/move arrow shape
  RESIZE_NESW,
  /// The omnidirectional resize/move cursor shape
  RESIZE_ALL,
  /// The operation-not-allowed shape
  NOT_ALLOWED,
}

/// Gamepad buttons
enum GamepadButton {
  /// Unknown button, just for error checking
  UNKNOWN,
  /// Gamepad left DPAD up button
  LEFT_FACE_UP,
  /// Gamepad left DPAD right button
  LEFT_FACE_RIGHT,
  /// Gamepad left DPAD down button
  LEFT_FACE_DOWN,
  /// Gamepad left DPAD left button
  LEFT_FACE_LEFT,
  /// Gamepad right button up (i.e. PS3: Triangle, Xbox: Y)
  RIGHT_FACE_UP,
  /// Gamepad right button right (i.e. PS3: Circle, Xbox: B)
  RIGHT_FACE_RIGHT,
  /// Gamepad right button down (i.e. PS3: Cross, Xbox: A)
  RIGHT_FACE_DOWN,
  /// Gamepad right button left (i.e. PS3: Square, Xbox: X)
  RIGHT_FACE_LEFT,
  /// Gamepad top/back trigger left (first), it could be a trailing button
  LEFT_TRIGGER_1,
  /// Gamepad top/back trigger left (second), it could be a trailing button
  LEFT_TRIGGER_2,
  /// Gamepad top/back trigger right (first), it could be a trailing button
  RIGHT_TRIGGER_1,
  /// Gamepad top/back trigger right (second), it could be a trailing button
  RIGHT_TRIGGER_2,
  /// Gamepad center buttons, left one (i.e. PS3: Select)
  MIDDLE_LEFT,
  /// Gamepad center buttons, middle one (i.e. PS3: PS, Xbox: XBOX)
  MIDDLE,
  /// Gamepad center buttons, right one (i.e. PS3: Start)
  MIDDLE_RIGHT,
  /// Gamepad joystick pressed button left
  LEFT_THUMB,
  /// Gamepad joystick pressed button right
  RIGHT_THUMB,
}

/// Gamepad axes
enum GamepadAxis {
  /// Gamepad left stick X axis
  LEFT_X,
  /// Gamepad left stick Y axis
  LEFT_Y,
  /// Gamepad right stick X axis
  RIGHT_X,
  /// Gamepad right stick Y axis
  RIGHT_Y,
  /// Gamepad back trigger left, pressure level: [1..-1]
  LEFT_TRIGGER,
  /// Gamepad back trigger right, pressure level: [1..-1]
  RIGHT_TRIGGER,
}

/// Material map index
enum MaterialMapIndex {
  /// Albedo material (same as: MATERIAL_MAP_DIFFUSE)
  ALBEDO,
  /// Metalness material (same as: MATERIAL_MAP_SPECULAR)
  METALNESS,
  /// Normal material
  NORMAL,
  /// Roughness material
  ROUGHNESS,
  /// Ambient occlusion material
  OCCLUSION,
  /// Emission material
  EMISSION,
  /// Heightmap material
  HEIGHT,
  /// Cubemap material (NOTE: Uses GL_TEXTURE_CUBE_MAP)
  CUBEMAP,
  /// Irradiance material (NOTE: Uses GL_TEXTURE_CUBE_MAP)
  IRRADIANCE,
  /// Prefilter material (NOTE: Uses GL_TEXTURE_CUBE_MAP)
  PREFILTER,
  /// Brdf material
  BRDF,
}

final int MATERIAL_MAP_DIFFUSE = MaterialMapIndex.ALBEDO.index;
final int MATERIAL_MAP_SPECULAR = MaterialMapIndex.METALNESS.index;

/// Shader location index
enum ShaderLocationIndex {
  /// Shader location: vertex attribute: position
  VERTEX_POSITION,
  /// Shader location: vertex attribute: texcoord01
  VERTEX_TEXCOORD01,
  /// Shader location: vertex attribute: texcoord02
  VERTEX_TEXCOORD02,
  /// Shader location: vertex attribute: normal
  VERTEX_NORMAL,
  /// Shader location: vertex attribute: tangent
  VERTEX_TANGENT,
  /// Shader location: vertex attribute: color
  VERTEX_COLOR,
  /// Shader location: matrix uniform: model-view-projection
  MATRIX_MVP,
  /// Shader location: matrix uniform: view (camera transform)
  MATRIX_VIEW,
  /// Shader location: matrix uniform: projection
  MATRIX_PROJECTION,
  /// Shader location: matrix uniform: model (transform)
  MATRIX_MODEL,
  /// Shader location: matrix uniform: normal
  MATRIX_NORMAL,
  /// Shader location: vector uniform: view
  VECTOR_VIEW,
  /// Shader location: vector uniform: diffuse color
  COLOR_DIFFUSE,
  /// Shader location: vector uniform: specular color
  COLOR_SPECULAR,
  /// Shader location: vector uniform: ambient color
  COLOR_AMBIENT,
  /// Shader location: sampler2d texture: albedo (same as: SHADER_LOC_MAP_DIFFUSE)
  MAP_ALBEDO,
  /// Shader location: sampler2d texture: metalness (same as: SHADER_LOC_MAP_SPECULAR)
  MAP_METALNESS,
  /// Shader location: sampler2d texture: normal
  MAP_NORMAL,
  /// Shader location: sampler2d texture: roughness
  MAP_ROUGHNESS,
  /// Shader location: sampler2d texture: occlusion
  MAP_OCCLUSION,
  /// Shader location: sampler2d texture: emission
  MAP_EMISSION,
  /// Shader location: sampler2d texture: height
  MAP_HEIGHT,
  /// Shader location: samplerCube texture: cubemap
  MAP_CUBEMAP,
  /// Shader location: samplerCube texture: irradiance
  MAP_IRRADIANCE,
  /// Shader location: samplerCube texture: prefilter
  MAP_PREFILTER,
  /// Shader location: sampler2d texture: brdf
  MAP_BRDF,
  /// Shader location: vertex attribute: boneIds
  VERTEX_BONEIDS,
  /// Shader location: vertex attribute: boneWeights
  VERTEX_BONEWEIGHTS,
  /// Shader location: array of matrices uniform: boneMatrices
  BONE_MATRICES,
  /// Shader location: vertex attribute: instanceTransform
  VERTEX_INSTANCE_TX,
}

final int SHADER_LOC_MAP_DIFFUSE = ShaderLocationIndex.MAP_ALBEDO.index;
final int SHADER_LOC_MAP_SPECULAR = ShaderLocationIndex.MAP_METALNESS.index;

/// Shader uniform data type
enum ShaderUniformDataType {
  /// Shader uniform type: float
  FLOAT,
  /// Shader uniform type: vec2 (2 float)
  VEC2,
  /// Shader uniform type: vec3 (3 float)
  VEC3,
  /// Shader uniform type: vec4 (4 float)
  VEC4,
  /// Shader uniform type: int
  INT,
  /// Shader uniform type: ivec2 (2 int)
  IVEC2,
  /// Shader uniform type: ivec3 (3 int)
  IVEC3,
  /// Shader uniform type: ivec4 (4 int)
  IVEC4,
  /// Shader uniform type: unsigned int
  UINT,
  /// Shader uniform type: uivec2 (2 unsigned int)
  UIVEC2,
  /// Shader uniform type: uivec3 (3 unsigned int)
  UIVEC3,
  /// Shader uniform type: uivec4 (4 unsigned int)
  UIVEC4,
  /// Shader uniform type: sampler2d
  SAMPLER2D,
}

/// Shader attribute data types
enum ShaderAttributeDataType {
  /// Shader attribute type: float
  FLOAT,
  /// Shader attribute type: vec2 (2 float)
  VEC2,
  /// Shader attribute type: vec3 (3 float)
  VEC3,
  /// Shader attribute type: vec4 (4 float)
  VEC4,
}

/// Pixel formats
///
/// NOTE: Support depends on OpenGL version and platform
enum PixelFormat {
  /// 8 bit per pixel (no alpha)
  UNCOMPRESSED_GRAYSCALE,
  /// 8*2 bpp (2 channels)
  UNCOMPRESSED_GRAY_ALPHA,
  /// 16 bpp
  UNCOMPRESSED_R5G6B5,
  /// 24 bpp
  UNCOMPRESSED_R8G8B8,
  /// 16 bpp (1 bit alpha)
  UNCOMPRESSED_R5G5B5A1,
  /// 16 bpp (4 bit alpha)
  UNCOMPRESSED_R4G4B4A4,
  /// 32 bpp
  UNCOMPRESSED_R8G8B8A8,
  /// 32 bpp (1 channel - float)
  UNCOMPRESSED_R32,
  /// 32*3 bpp (3 channels - float)
  UNCOMPRESSED_R32G32B32,
  /// 32*4 bpp (4 channels - float)
  UNCOMPRESSED_R32G32B32A32,
  /// 16 bpp (1 channel - half float)
  UNCOMPRESSED_R16,
  /// 16*3 bpp (3 channels - half float)
  UNCOMPRESSED_R16G16B16,
  /// 16*4 bpp (4 channels - half float)
  UNCOMPRESSED_R16G16B16A16,
  /// 4 bpp (no alpha)
  COMPRESSED_DXT1_RGB,
  /// 4 bpp (1 bit alpha)
  COMPRESSED_DXT1_RGBA,
  /// 8 bpp
  COMPRESSED_DXT3_RGBA,
  /// 8 bpp
  COMPRESSED_DXT5_RGBA,
  /// 4 bpp
  COMPRESSED_ETC1_RGB,
  /// 4 bpp
  COMPRESSED_ETC2_RGB,
  /// 8 bpp
  COMPRESSED_ETC2_EAC_RGBA,
  /// 4 bpp
  COMPRESSED_PVRT_RGB,
  /// 4 bpp
  COMPRESSED_PVRT_RGBA,
  /// 8 bpp
  COMPRESSED_ASTC_4x4_RGBA,
  /// 2 bpp
  COMPRESSED_ASTC_8x8_RGBA,
}

/// Texture parameters: filter mode
///
/// NOTE 1: Filtering considers mipmaps if available in the texture
///
/// NOTE 2: Filter is accordingly set for minification and magnification
enum TextureFilter {
  /// No filter, just pixel approximation
  POINT,
  /// Linear filtering
  BILINEAR,
  /// Trilinear filtering (linear with mipmaps)
  TRILINEAR,
  /// Anisotropic filtering 4x
  ANISOTROPIC_4X,
  /// Anisotropic filtering 8x
  ANISOTROPIC_8X,
  /// Anisotropic filtering 16x
  ANISOTROPIC_16X,
}

/// Texture parameters: wrap mode
enum TextureWrap {
  /// Repeats texture in tiled mode
  REPEAT,
  /// Clamps texture to edge pixel in tiled mode
  CLAMP,
  /// Mirrors and repeats the texture in tiled mode
  MIRROR_REPEAT,
  /// Mirrors and clamps to border the texture in tiled mode
  MIRROR_CLAMP,
}

/// Cubemap layouts
enum CubemapLayout {
  /// Automatically detect layout type
  LAYOUT_AUTO_DETECT,
  /// Layout is defined by a vertical line with faces
  LAYOUT_LINE_VERTICAL,
  /// Layout is defined by a horizontal line with faces
  LAYOUT_LINE_HORIZONTAL,
  /// Layout is defined by a 3x4 cross with cubemap faces
  LAYOUT_CROSS_THREE_BY_FOUR,
  /// Layout is defined by a 4x3 cross with cubemap faces
  LAYOUT_CROSS_FOUR_BY_THREE,
}

/// Font type, defines generation method
enum FontType {
  /// Default font generation, anti-aliased
  DEFAULT,
  /// Bitmap font generation, no anti-aliasing
  BITMAP,
  /// SDF font generation, requires external shader
  SDF,
}

/// Color blending modes (pre-defined)
enum BlendMode {
  /// Blend textures considering alpha (default)
  ALPHA,
  /// Blend textures adding colors
  ADDITIVE,
  /// Blend textures multiplying colors
  MULTIPLIED,
  /// Blend textures adding colors (alternative)
  ADD_COLORS,
  /// Blend textures subtracting colors (alternative)
  SUBTRACT_COLORS,
  /// Blend premultiplied textures considering alpha
  ALPHA_PREMULTIPLY,
  /// Blend textures using custom src/dst factors (use rlSetBlendFactors())
  CUSTOM,
  /// Blend textures using custom rgb/alpha separate src/dst factors (use rlSetBlendFactorsSeparate())
  CUSTOM_SEPARATE,
}

/// Gesture
///
/// NOTE: Provided as bit-wise flags to enable only desired gestures
enum Gesture {
  /// No gesture
  NONE(0),
  /// Tap gesture
  TAP(1),
  /// Double tap gesture
  DOUBLETAP(2),
  /// Hold gesture
  HOLD(4),
  /// Drag gesture
  DRAG(8),
  /// Swipe right gesture
  SWIPE_RIGHT(16),
  /// Swipe left gesture
  SWIPE_LEFT(32),
  /// Swipe up gesture
  SWIPE_UP(64),
  /// Swipe down gesture
  SWIPE_DOWN(128),
  /// Pinch in gesture
  PINCH_IN(256),
  /// Pinch out gesture
  PINCH_OUT(512);

  final int value;
  const Gesture(this.value);
}

/// Camera system modes
enum CameraMode {
  /// Camera custom, controlled by user (UpdateCamera() does nothing)
  CUSTOM,
  /// Camera free mode
  FREE,
  /// Camera orbital, around target, zoom supported
  ORBITAL,
  /// Camera first person
  FIRST_PERSON,
  /// Camera third person
  THIRD_PERSON,
}

/// Camera projection
enum CameraProjection {
  /// Perspective projection
  PERSPECTIVE,
  /// Orthographic projection
  ORTHOGRAPHIC,
}

/// N-patch layout
enum NPatchLayout {
  /// Npatch layout: 3x3 tiles
  NINE_PATCH,
  /// Npatch layout: 1x3 tiles
  THREE_PATCH_VERTICAL,
  /// Npatch layout: 3x1 tiles
  THREE_PATCH_HORIZONTAL,
}