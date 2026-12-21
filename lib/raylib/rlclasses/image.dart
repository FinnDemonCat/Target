part of '../rlclasses.dart';

class Image extends NativeWrapper<rlstructs.Image> implements Finalizable {
	rlstructs.Image get ref => pointer.ref;
	set ref(rlstructs.Image value) => pointer.ref = value;

	Pointer<Void> get data => ref.data;
	int get width => ref.width;
	int get height => ref.height;
	int get mipmaps => ref.mipmaps;
	int get format => ref.format;

	set data(Pointer<Void> value) => ref.data = value;
	set width(int value) => ref.width = value;
	set height(int value) => ref.height = value;
	set mipmaps(int value) => ref.mipmaps = value;
	set format(int value) => ref.format = value;

	// ignore: unused_element_parameter, unused_element
	Image._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	Image._Recieve(rlstructs.Image result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.Image>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	/// Load image from file into CPU memory (RAM)
	factory Image.LoadImage(Pointer<Utf8> fileName) {
		rlstructs.Image result = rlstructs.loadImage(fileName);
	
		Image image = Image._Recieve(result);
		return image;
	}

	// ===================================== Named Constructors ======================================

  /// Load image from RAW file data
	factory Image.LoadRaw(String fileName, int width, int height, PixelFormat format, int headerSize) {
		return using((arena) {
			rlstructs.Image result = rlstructs.loadImageRaw(
				fileName.toNativeUtf8(allocator: arena),
				width,
				height,
				format.index,
				headerSize,
			);

			Image image = Image._Recieve(result);
			return image;
		});
	}

	/// Load image sequence from file (frames appended to image.data)
	({Image image, int frameCount}) LoadAnim(String fileName) {
		return using((arena) {
			final framesPtr = arena.allocate<Int32>(sizeOf<Int32>());

			rlstructs.Image result = rlstructs.loadImageAnim(
				fileName.toNativeUtf8(allocator: arena),
				framesPtr,
			);

			Image image = Image._Recieve(result);
			return (image: image, frameCount: framesPtr.value);
		});
	}

	/// Load image sequence from memory buffer
	({Image image, int frameCount}) LoadAnimFromMemory(String fileType, Uint8List fileData, int dataSize) {
		return using((arena) {
			final fileDataPtr = arena.allocate<Uint8>(sizeOf<Uint8>() * fileData.length);
			fileDataPtr.asTypedList(fileData.length).setAll(0, fileData);

			final framesPtr = arena.allocate<Int32>(sizeOf<Int32>());

			rlstructs.Image result = rlstructs.loadImageAnimFromMemory(
				fileType.toNativeUtf8(allocator: arena),
				fileDataPtr,
				dataSize,
				framesPtr,
			);

			Image image = Image._Recieve(result);
			return (image: image, frameCount: framesPtr.value);
		});
	}

	/// Load image from memory buffer, fileType refers to extension: i.e. '.png'
	factory Image.LoadFromMemory(String fileType, Uint8List fileData, int dataSize) {
		return using((arena) {
			final fileDataPtr = arena.allocate<Uint8>(sizeOf<Uint8>() * fileData.length);
			fileDataPtr.asTypedList(fileData.length).setAll(0, fileData);

			rlstructs.Image result = rlstructs.loadImageFromMemory(
				fileType.toNativeUtf8(allocator: arena),
				fileDataPtr,
				dataSize,
			);

			Image image = Image._Recieve(result);
			return image;
		});
	}

	/// Load image from GPU texture data
	factory Image.LoadFromTexture(Texture texture) {
		rlstructs.Image result = rlstructs.loadImageFromTexture(texture.ref);
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Load image from screen buffer (screenshot)
	factory Image.LoadFromScreen() {
		rlstructs.Image result = rlstructs.loadImageFromScreen();
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Generate image: plain color
	factory Image.GenColor(int width, int height, rlstructs.Color color) {
		rlstructs.Image result = rlstructs.genImageColor(width, height, color);
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Generate image: linear gradient, direction in degrees [0..360], 0=Vertical gradient
	factory Image.GenGradientLinear(int width, int height, int direction, rlstructs.Color start, rlstructs.Color end) {
		rlstructs.Image result = rlstructs.genImageGradientLinear(width, height, direction, start, end);
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Generate image: radial gradient
	factory Image.GenGradientRadial(int width, int height, num density, rlstructs.Color inner, rlstructs.Color outer) {
		rlstructs.Image result = rlstructs.genImageGradientRadial(width, height, density.toDouble(), inner, outer);
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Generate image: square gradient
	factory Image.GenGradientSquare(int width, int height, num density, rlstructs.Color inner, rlstructs.Color outer) {
		rlstructs.Image result = rlstructs.genImageGradientSquare(width, height, density.toDouble(), inner, outer);
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Generate image: checked
	factory Image.GenChecked(int width, int height, int checksX, int checksY, rlstructs.Color col1, rlstructs.Color col2) {
		rlstructs.Image result = rlstructs.genImageChecked(width, height, checksX, checksY, col1, col2);
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Generate image: white noise
	factory Image.GenWhiteNoise(int width, int height, num factor) {
		rlstructs.Image result = rlstructs.genImageWhiteNoise(width, height, factor.toDouble());
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Generate image: perlin noise
	factory Image.GenPerlinNoise(int width, int height, int offsetX, int offsetY, num scale) {
		rlstructs.Image result = rlstructs.genImagePerlinNoise(width, height, offsetX, offsetY, scale.toDouble());
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Generate image: cellular algorithm, bigger tileSize means bigger cells
	factory Image.GenCellular(int width, int height, int tileSize) {
		rlstructs.Image result = rlstructs.genImageCellular(width, height, tileSize);
	
		Image image = Image._Recieve(result);
		return image;
	}

	/// Generate image: grayscale image from text data
	factory Image.GenText(int width, int height, String text) {
    return using((arena) {
      rlstructs.Image result = rlstructs.genImageText(width, height, text.toNativeUtf8(allocator: arena));
    
      Image image = Image._Recieve(result);
      return image;
    });
	}

	/// Create an image duplicate (useful for transformations)
	factory Image.Copy(Image image) {
		rlstructs.Image result = rlstructs.imageCopy(image.ref);
	
		Image image1 = Image._Recieve(result);
		return image1;
	}

	/// Create an image from another image piece
	factory Image.From(Image image, rlstructs.Rectangle rec) {
		rlstructs.Image result = rlstructs.imageFromImage(image.ref, rec);
	
		Image image1 = Image._Recieve(result);
		return image1;
	}

	/// Create an image from a selected channel of another image (GRAYSCALE)
	factory Image.FromChannel(Image image, int selectedChannel) {
		rlstructs.Image result = rlstructs.imageFromChannel(image.ref, selectedChannel);
	
		Image image1 = Image._Recieve(result);
		return image1;
	}

	/// Create an image from text (default font)
	factory Image.Text(String text, int fontSize, rlstructs.Color color) {
    return using((arena) {
      rlstructs.Image result = rlstructs.imageText(text.toNativeUtf8(allocator: arena), fontSize, color);
    
      Image image = Image._Recieve(result);
      return image;
    });
	}

	/// Create an image from text (custom sprite font)
	factory Image.TextEx(Font font, String text, num fontSize, num spacing, rlstructs.Color tint) {
    return using((arena) {
      rlstructs.Image result = rlstructs.imageTextEx(font.ref, text.toNativeUtf8(allocator: arena), fontSize.toDouble(), spacing.toDouble(), tint);
    
      Image image = Image._Recieve(result);
      return image;
    });
	}

	// =========================================== Methods ===========================================

	/// Convert image to POT (power-of-two)
	void ImageToPOT(rlstructs.Color fill) => rlstructs.imageToPOT(pointer, fill);

	/// Convert image data to desired format
	void ImageFormat(PixelFormat newFormat) => rlstructs.imageFormat(pointer, newFormat.index);

	/// Check if an image is valid (data and parameters)
	bool IsImageValid() => rlstructs.isImageValid(ref);

	/// Export image data to file, returns true on success
	bool ExportImage(String fileName) => using((arena) => rlstructs.exportImage(ref, fileName.toNativeUtf8(allocator: arena)));

	/// Export image to memory buffer, memory must be MemFree()
	Uint8List ExportImageToMemory(String fileType) {
    return using((arena) {
      final fileSize = arena.allocate<Int32>(sizeOf<Int32>())..value = 0;
      final fileData = rlstructs.exportImageToMemory(ref, fileType.toNativeUtf8(allocator: arena), fileSize);

      return Uint8List.fromList(fileData.asTypedList(fileSize.value));
    });
  }

	/// Export image as code file defining an array of bytes, returns true on success
	bool ExportImageAsCode(String fileName) => using((arena) => rlstructs.exportImageAsCode(ref, fileName.toNativeUtf8(allocator: arena)));

	/// Crop an image to a defined rectangle
	void ImageCrop(rlstructs.Rectangle crop) => rlstructs.imageCrop(pointer, crop);

	/// Crop image depending on alpha value
	void ImageAlphaCrop(num threshold) => rlstructs.imageAlphaCrop(pointer, threshold.toDouble());

	/// Clear alpha channel to desired color
	void ImageAlphaClear(rlstructs.Color color, num threshold) => rlstructs.imageAlphaClear(pointer, color, threshold.toDouble());

	/// Apply alpha mask to image
	void ImageAlphaMask(Image alphaMask) => rlstructs.imageAlphaMask(pointer, alphaMask.ref);

	/// Premultiply alpha channel
	void ImageAlphaPremultiply() => rlstructs.imageAlphaPremultiply(pointer);

	/// Apply Gaussian blur using a box blur approximation
	void ImageBlurGaussian(int blurSize) => rlstructs.imageBlurGaussian(pointer, blurSize);

	/// Apply custom square convolution kernel to image
	void ImageKernelConvolution(List<double> kernel, int kernelSize) {
    using((arena) {
      final kernelPtr = arena.allocate<Float>(sizeOf<Float>() * kernel.length);
      kernelPtr.asTypedList(kernel.length).setAll(0, kernel);
      rlstructs.imageKernelConvolution(pointer, kernelPtr, kernelSize);
    });
  }

	/// Resize image (Bicubic scaling algorithm)
	void ImageResize(int newWidth, int newHeight) => rlstructs.imageResize(pointer, newWidth, newHeight);

	/// Resize image (Nearest-Neighbor scaling algorithm)
	void ImageResizeNN(int newWidth, int newHeight) => rlstructs.imageResizeNN(pointer, newWidth, newHeight);

	/// Resize canvas and fill with color
	void ImageResizeCanvas(int newWidth, int newHeight, int offsetX, int offsetY, rlstructs.Color fill) => rlstructs.imageResizeCanvas(pointer, newWidth, newHeight, offsetX, offsetY, fill);

	/// Compute all mipmap levels for a provided image
	void ImageMipmaps() => rlstructs.imageMipmaps(pointer);

	/// Dither image data to 16bpp or lower (Floyd-Steinberg dithering)
	void ImageDither(int rBpp, int gBpp, int bBpp, int aBpp) => rlstructs.imageDither(pointer, rBpp, gBpp, bBpp, aBpp);

	/// Flip image vertically
	void ImageFlipVertical() => rlstructs.imageFlipVertical(pointer);

	/// Flip image horizontally
	void ImageFlipHorizontal() => rlstructs.imageFlipHorizontal(pointer);

	/// Rotate image by input angle in degrees (-359 to 359)
	void ImageRotate(int degrees) => rlstructs.imageRotate(pointer, degrees);

	/// Rotate image clockwise 90deg
	void ImageRotateCW() => rlstructs.imageRotateCW(pointer);

	/// Rotate image counter-clockwise 90deg
	void ImageRotateCCW() => rlstructs.imageRotateCCW(pointer);

	/// Modify image color: tint
	void ImageColorTint(rlstructs.Color color) => rlstructs.imageColorTint(pointer, color);

	/// Modify image color: invert
	void ImageColorInvert() => rlstructs.imageColorInvert(pointer);

	/// Modify image color: grayscale
	void ImageColorGrayscale() => rlstructs.imageColorGrayscale(pointer);

	/// Modify image color: contrast (-100 to 100)
	void ImageColorContrast(int contrast) => rlstructs.imageColorContrast(pointer, contrast);

	/// Modify image color: brightness (-255 to 255)
	void ImageColorBrightness(int brightness) => rlstructs.imageColorBrightness(pointer, brightness);

	/// Modify image color: replace color
	void ImageColorReplace(rlstructs.Color color, rlstructs.Color replace) => rlstructs.imageColorReplace(pointer, color, replace);

	/// Load color data from image as a Color array (RGBA - 32bit)
	ColorList LoadImageColors() => ColorList(rlstructs.loadImageColors(ref), width * height);

	/// Load colors palette from image as a Color array (RGBA - 32bit)
	ColorList LoadImagePalette(int maxPaletteSize) {
	return using((arena) {
	  final colorCount = arena.allocate<Int32>(sizeOf<Int32>());

	  final imagePallet = rlstructs.loadImagePalette(ref, maxPaletteSize, colorCount);
	  return ColorList(imagePallet, colorCount.value);
	});
  }

	/// Unload color data loaded with LoadImageColors()
	void UnloadImageColors(ColorList colors) => rlstructs.unloadImageColors(colors.ptr);

	/// Unload colors palette loaded with LoadImagePalette()
	void UnloadImagePalette(ColorList colors) => rlstructs.unloadImagePalette(colors.ptr);

	/// Get image alpha border rectangle
	rlstructs.Rectangle GetImageAlphaBorder(num threshold) => rlstructs.getImageAlphaBorder(ref, threshold.toDouble());

	/// Get image pixel color at (x, y) position
	rlstructs.Color GetImageColor(int x, int y) => rlstructs.getImageColor(ref, x, y);

	/// Clear image background with provided color
	void ImageClearBackground(rlstructs.Color color) => rlstructs.imageClearBackground(pointer, color);

	/// Draw pixel within an image
	void ImageDrawPixel(int posX, int posY, rlstructs.Color color) => rlstructs.imageDrawPixel(pointer, posX, posY, color);

	/// Draw pixel within an image (Vector version)
	void ImageDrawPixelV(rlstructs.Vector2 position, rlstructs.Color color) => rlstructs.imageDrawPixelV(pointer, position, color);

	/// Draw line within an image
	void ImageDrawLine(int startPosX, int startPosY, int endPosX, int endPosY, rlstructs.Color color) => rlstructs.imageDrawLine(pointer, startPosX, startPosY, endPosX, endPosY, color);

	/// Draw line within an image (Vector version)
	void ImageDrawLineV(rlstructs.Vector2 start, rlstructs.Vector2 end, rlstructs.Color color) => rlstructs.imageDrawLineV(pointer, start, end, color);

	/// Draw a line defining thickness within an image
	void ImageDrawLineEx(rlstructs.Vector2 start, rlstructs.Vector2 end, int thick, rlstructs.Color color) => rlstructs.imageDrawLineEx(pointer, start, end, thick, color);

	/// Draw a lines sequence within an image
	void ImageDrawLineStrip(List<rlstructs.Vector2> points, rlstructs.Color color) {
	using((arena) {
	  final pointsPtr = arena.allocate<rlstructs.Vector2>(sizeOf<rlstructs.Vector2>() * points.length);
	  for (int x = 0; x < points.length; x++)
		pointsPtr[x] = points[x];
	  
	  rlstructs.imageDrawLineStrip(pointer, pointsPtr, points.length, color);
	});
  }

	/// Draw triangle within an image
	void ImageDrawTriangle(rlstructs.Vector2 v1, rlstructs.Vector2 v2, rlstructs.Vector2 v3, rlstructs.Color color) => rlstructs.imageDrawTriangle(pointer, v1, v2, v3, color);

	/// Draw triangle with interpolated colors within an image
	void ImageDrawTriangleGradient(rlstructs.Vector2 v1, rlstructs.Vector2 v2, rlstructs.Vector2 v3, rlstructs.Color c1, rlstructs.Color c2, rlstructs.Color c3) => rlstructs.imageDrawTriangleGradient(pointer, v1, v2, v3, c1, c2, c3);

	/// Draw triangle outline within an image
	void ImageDrawTriangleLines(rlstructs.Vector2 v1, rlstructs.Vector2 v2, rlstructs.Vector2 v3, rlstructs.Color color) => rlstructs.imageDrawTriangleLines(pointer, v1, v2, v3, color);

	/// Draw a triangle fan defined by points within an image (first vertex is the center)
	void ImageDrawTriangleFan(List<rlstructs.Vector2> points, rlstructs.Color color) {
		using((arena) {
			final pointsPtr = arena.allocate<rlstructs.Vector2>(sizeOf<rlstructs.Vector2>() * points.length);
			for (int x = 0; x < points.length; x++)
				pointsPtr[x] = points[x];

			rlstructs.imageDrawTriangleFan(pointer, pointsPtr, points.length, color);
		});
	}

	/// Draw a triangle strip defined by points within an image
	void ImageDrawTriangleStrip(List<rlstructs.Vector2> points, rlstructs.Color color) {
		using((arena) {
			final pointsPtr = arena.allocate<rlstructs.Vector2>(sizeOf<rlstructs.Vector2>() * points.length);
			for (int x = 0; x < points.length; x++)
				pointsPtr[x] = points[x];
			
			rlstructs.imageDrawTriangleStrip(pointer, pointsPtr, points.length, color);
		});
	}

	/// Draw rectangle within an image
	void ImageDrawRectangle(int posX, int posY, int width, int height, rlstructs.Color color) => rlstructs.imageDrawRectangle(pointer, posX, posY, width, height, color);

	/// Draw rectangle within an image (Vector version)
	void ImageDrawRectangleV(rlstructs.Vector2 position, rlstructs.Vector2 size, rlstructs.Color color) => rlstructs.imageDrawRectangleV(pointer, position, size, color);

	/// Draw rectangle within an image
	void ImageDrawRectangleRec(rlstructs.Rectangle rec, rlstructs.Color color) => rlstructs.imageDrawRectangleRec(pointer, rec, color);

	/// Draw a color-filled rectangle with pro parameters within and image
	void ImageDrawRectanglePro(rlstructs.Rectangle rec, rlstructs.Vector2 origin, num rotation, rlstructs.Color color) => rlstructs.imageDrawRectanglePro(pointer, rec, origin, rotation.toDouble(), color);

	/// Draw rectangle lines within an image
	void ImageDrawRectangleLines(int posX, int posY, int width, int height, rlstructs.Color color) => rlstructs.imageDrawRectangleLines(pointer, posX, posY, width, height, color);

	/// Draw rectangle lines within an image with line thickness
	void ImageDrawRectangleLinesEx(rlstructs.Rectangle rec, int thick, rlstructs.Color color) => rlstructs.imageDrawRectangleLinesEx(pointer, rec, thick, color);

	/// Draw rectangle with gradient colors within an image, counter-clockwise color order
	void ImageDrawRectangleGradientEx(rlstructs.Rectangle rec, rlstructs.Color col1, rlstructs.Color col2, rlstructs.Color col3, rlstructs.Color col4) => rlstructs.imageDrawRectangleGradientEx(pointer, rec, col1, col2, col3, col4);

	/// Draw a filled circle within an image
	void ImageDrawCircle(int centerX, int centerY, int radius, rlstructs.Color color) => rlstructs.imageDrawCircle(pointer, centerX, centerY, radius, color);

	/// Draw a filled circle within an image (Vector version)
	void ImageDrawCircleV(rlstructs.Vector2 center, int radius, rlstructs.Color color) => rlstructs.imageDrawCircleV(pointer, center, radius, color);

	/// Draw circle outline within an image
	void ImageDrawCircleLines(int centerX, int centerY, int radius, rlstructs.Color color) => rlstructs.imageDrawCircleLines(pointer, centerX, centerY, radius, color);

	/// Draw circle outline within an image (Vector version)
	void ImageDrawCircleLinesV(rlstructs.Vector2 center, int radius, rlstructs.Color color) => rlstructs.imageDrawCircleLinesV(pointer, center, radius, color);

	/// Draw a gradient-filled circle within an image
	void ImageDrawCircleGradient(rlstructs.Vector2 center, num radius, rlstructs.Color inner, rlstructs.Color outer) => rlstructs.imageDrawCircleGradient(pointer, center, radius.toDouble(), inner, outer);

	/// Draw an image within an image
	void ImageDrawImage(Image src, int posX, int posY, rlstructs.Color tint) => rlstructs.imageDrawImage(pointer, src.ref, posX, posY, tint);

	/// Draw an image with scaling and rotation within an image
	void ImageDrawImageEx(Image src, rlstructs.Vector2 position, num rotation, num scale, rlstructs.Color tint) => rlstructs.imageDrawImageEx(pointer, src.ref, position, rotation.toDouble(), scale.toDouble(), tint);

	/// Draw a part of an image defined by a rectangle within an image
	void ImageDrawImageRec(Image src, rlstructs.Rectangle srcRec, rlstructs.Vector2 position, rlstructs.Color tint) => rlstructs.imageDrawImageRec(pointer, src.ref, srcRec, position, tint);

	/// Draw a part of an image defined by a rectangle into destination rectangle, with scaling and rotation, within an image
	void ImageDrawImagePro(Image src, rlstructs.Rectangle srcRec, rlstructs.Rectangle dstRec, rlstructs.Vector2 origin, num rotation, rlstructs.Color tint) => rlstructs.imageDrawImagePro(pointer, src.ref, srcRec, dstRec, origin, rotation.toDouble(), tint);

	/// Draw text (using default font) within an image (destination)
	void ImageDrawText(Pointer<Utf8> text, int posX, int posY, int fontSize, rlstructs.Color color) => rlstructs.imageDrawText(pointer, text, posX, posY, fontSize, color);

	/// Draw text (custom sprite font) within an image (destination)
	void ImageDrawTextEx(rlstructs.Font font, Pointer<Utf8> text, rlstructs.Vector2 position, num fontSize, num spacing, rlstructs.Color tint) => rlstructs.imageDrawTextEx(pointer, font, text, position, fontSize.toDouble(), spacing.toDouble(), tint);

	/// Draw text using Font and pro parameters (rotation)
	void ImageDrawTextPro(rlstructs.Font font, Pointer<Utf8> text, rlstructs.Vector2 position, rlstructs.Vector2 origin, num rotation, num fontSize, num spacing, rlstructs.Color tint) => rlstructs.imageDrawTextPro(pointer, font, text, position, origin, rotation.toDouble(), fontSize.toDouble(), spacing.toDouble(), tint);

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.Image>>((pointer) {
		rlstructs.unloadImage(pointer.ref);
		malloc.free(pointer);
	});

	/// Unload image from CPU memory (RAM)
	@override
	void Free() {
		rlstructs.unloadImage(ref);
    super.Free();
	}
}