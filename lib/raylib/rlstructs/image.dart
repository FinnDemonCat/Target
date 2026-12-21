// dart format off
part of '../rlstructs.dart';

// Image, pixel data stored in CPU memory (RAM)
final class Image extends Struct {
	external Pointer<Void> data;
	@Int32() external int width;
	@Int32() external int height;
	@Int32() external int mipmaps;
	@Int32() external int format;
}

typedef LoadImageC    = Image Function(Pointer<Utf8>);
typedef LoadImageDart = Image Function(Pointer<Utf8>);
final loadImage = rlDyLib.lookupFunction<LoadImageC, LoadImageDart>('LoadImage');

typedef UnloadImageC    = Void Function(Image);
typedef UnloadImageDart = void Function(Image);
final unloadImage = rlDyLib.lookupFunction<UnloadImageC, UnloadImageDart>('UnloadImage');

typedef LoadImageRawC    = Image Function(Pointer<Utf8>, Int32, Int32, Int32, Int32);
typedef LoadImageRawDart = Image Function(Pointer<Utf8>, int, int, int, int);
final loadImageRaw = rlDyLib.lookupFunction<LoadImageRawC, LoadImageRawDart>('LoadImageRaw');

typedef LoadImageAnimC    = Image Function(Pointer<Utf8>, Pointer<Int32>);
typedef LoadImageAnimDart = Image Function(Pointer<Utf8>, Pointer<Int32>);
final loadImageAnim = rlDyLib.lookupFunction<LoadImageAnimC, LoadImageAnimDart>('LoadImageAnim');

typedef LoadImageAnimFromMemoryC    = Image Function(Pointer<Utf8>, Pointer<Uint8>, Int32, Pointer<Int32>);
typedef LoadImageAnimFromMemoryDart = Image Function(Pointer<Utf8>, Pointer<Uint8>, int, Pointer<Int32>);
final loadImageAnimFromMemory = rlDyLib.lookupFunction<LoadImageAnimFromMemoryC, LoadImageAnimFromMemoryDart>('LoadImageAnimFromMemory');

typedef LoadImageFromMemoryC    = Image Function(Pointer<Utf8>, Pointer<Uint8>, Int32);
typedef LoadImageFromMemoryDart = Image Function(Pointer<Utf8>, Pointer<Uint8>, int);
final loadImageFromMemory = rlDyLib.lookupFunction<LoadImageFromMemoryC, LoadImageFromMemoryDart>('LoadImageFromMemory');

typedef LoadImageFromTextureC    = Image Function(Texture2D);
typedef LoadImageFromTextureDart = Image Function(Texture2D);
final loadImageFromTexture = rlDyLib.lookupFunction<LoadImageFromTextureC, LoadImageFromTextureDart>('LoadImageFromTexture');

typedef LoadImageFromScreenC    = Image Function();
typedef LoadImageFromScreenDart = Image Function();
final loadImageFromScreen = rlDyLib.lookupFunction<LoadImageFromScreenC, LoadImageFromScreenDart>('LoadImageFromScreen');

typedef IsImageValidC    = Bool Function(Image);
typedef IsImageValidDart = bool Function(Image);
final isImageValid = rlDyLib.lookupFunction<IsImageValidC, IsImageValidDart>('IsImageValid');

typedef ExportImageC    = Bool Function(Image, Pointer<Utf8>);
typedef ExportImageDart = bool Function(Image, Pointer<Utf8>);
final exportImage = rlDyLib.lookupFunction<ExportImageC, ExportImageDart>('ExportImage');

typedef ExportImageToMemoryC    = Pointer<Uint8> Function(Image, Pointer<Utf8>, Pointer<Int32>);
typedef ExportImageToMemoryDart = Pointer<Uint8> Function(Image, Pointer<Utf8>, Pointer<Int32>);
final exportImageToMemory = rlDyLib.lookupFunction<ExportImageToMemoryC, ExportImageToMemoryDart>('ExportImageToMemory');

typedef ExportImageAsCodeC    = Bool Function(Image, Pointer<Utf8>);
typedef ExportImageAsCodeDart = bool Function(Image, Pointer<Utf8>);
final exportImageAsCode = rlDyLib.lookupFunction<ExportImageAsCodeC, ExportImageAsCodeDart>('ExportImageAsCode');

typedef GenImageColorC    = Image Function(Int32, Int32, Color);
typedef GenImageColorDart = Image Function(int, int, Color);
final genImageColor = rlDyLib.lookupFunction<GenImageColorC, GenImageColorDart>('GenImageColor');

typedef GenImageGradientLinearC    = Image Function(Int32, Int32, Int32, Color, Color);
typedef GenImageGradientLinearDart = Image Function(int, int, int, Color, Color);
final genImageGradientLinear = rlDyLib.lookupFunction<GenImageGradientLinearC, GenImageGradientLinearDart>('GenImageGradientLinear');

typedef GenImageGradientRadialC    = Image Function(Int32, Int32, Float, Color, Color);
typedef GenImageGradientRadialDart = Image Function(int, int, double, Color, Color);
final genImageGradientRadial = rlDyLib.lookupFunction<GenImageGradientRadialC, GenImageGradientRadialDart>('GenImageGradientRadial');

typedef GenImageGradientSquareC    = Image Function(Int32, Int32, Float, Color, Color);
typedef GenImageGradientSquareDart = Image Function(int, int, double, Color, Color);
final genImageGradientSquare = rlDyLib.lookupFunction<GenImageGradientSquareC, GenImageGradientSquareDart>('GenImageGradientSquare');

typedef GenImageCheckedC    = Image Function(Int32, Int32, Int32, Int32, Color, Color);
typedef GenImageCheckedDart = Image Function(int, int, int, int, Color, Color);
final genImageChecked = rlDyLib.lookupFunction<GenImageCheckedC, GenImageCheckedDart>('GenImageChecked');

typedef GenImageWhiteNoiseC    = Image Function(Int32, Int32, Float);
typedef GenImageWhiteNoiseDart = Image Function(int, int, double);
final genImageWhiteNoise = rlDyLib.lookupFunction<GenImageWhiteNoiseC, GenImageWhiteNoiseDart>('GenImageWhiteNoise');

typedef GenImagePerlinNoiseC    = Image Function(Int32, Int32, Int32, Int32, Float);
typedef GenImagePerlinNoiseDart = Image Function(int, int, int, int, double);
final genImagePerlinNoise = rlDyLib.lookupFunction<GenImagePerlinNoiseC, GenImagePerlinNoiseDart>('GenImagePerlinNoise');

typedef GenImageCellularC    = Image Function(Int32, Int32, Int32);
typedef GenImageCellularDart = Image Function(int, int, int);
final genImageCellular = rlDyLib.lookupFunction<GenImageCellularC, GenImageCellularDart>('GenImageCellular');

typedef GenImageTextC    = Image Function(Int32, Int32, Pointer<Utf8>);
typedef GenImageTextDart = Image Function(int, int, Pointer<Utf8>);
final genImageText = rlDyLib.lookupFunction<GenImageTextC, GenImageTextDart>('GenImageText');

typedef ImageCopyC    = Image Function(Image);
typedef ImageCopyDart = Image Function(Image);
final imageCopy = rlDyLib.lookupFunction<ImageCopyC, ImageCopyDart>('ImageCopy');

typedef ImageFromImageC    = Image Function(Image, Rectangle);
typedef ImageFromImageDart = Image Function(Image, Rectangle);
final imageFromImage = rlDyLib.lookupFunction<ImageFromImageC, ImageFromImageDart>('ImageFromImage');

typedef ImageFromChannelC    = Image Function(Image, Int32);
typedef ImageFromChannelDart = Image Function(Image, int);
final imageFromChannel = rlDyLib.lookupFunction<ImageFromChannelC, ImageFromChannelDart>('ImageFromChannel');

typedef ImageTextC    = Image Function(Pointer<Utf8>, Int32, Color);
typedef ImageTextDart = Image Function(Pointer<Utf8>, int, Color);
final imageText = rlDyLib.lookupFunction<ImageTextC, ImageTextDart>('ImageText');

typedef ImageTextExC    = Image Function(Font, Pointer<Utf8>, Float, Float, Color);
typedef ImageTextExDart = Image Function(Font, Pointer<Utf8>, double, double, Color);
final imageTextEx = rlDyLib.lookupFunction<ImageTextExC, ImageTextExDart>('ImageTextEx');

typedef ImageFormatC    = Void Function(Pointer<Image>, Int32);
typedef ImageFormatDart = void Function(Pointer<Image>, int);
final imageFormat = rlDyLib.lookupFunction<ImageFormatC, ImageFormatDart>('ImageFormat');

typedef ImageToPOTC    = Void Function(Pointer<Image>, Color);
typedef ImageToPOTDart = void Function(Pointer<Image>, Color);
final imageToPOT = rlDyLib.lookupFunction<ImageToPOTC, ImageToPOTDart>('ImageToPOT');

typedef ImageCropC    = Void Function(Pointer<Image>, Rectangle);
typedef ImageCropDart = void Function(Pointer<Image>, Rectangle);
final imageCrop = rlDyLib.lookupFunction<ImageCropC, ImageCropDart>('ImageCrop');

typedef ImageAlphaCropC    = Void Function(Pointer<Image>, Float);
typedef ImageAlphaCropDart = void Function(Pointer<Image>, double);
final imageAlphaCrop = rlDyLib.lookupFunction<ImageAlphaCropC, ImageAlphaCropDart>('ImageAlphaCrop');

typedef ImageAlphaClearC    = Void Function(Pointer<Image>, Color, Float);
typedef ImageAlphaClearDart = void Function(Pointer<Image>, Color, double);
final imageAlphaClear = rlDyLib.lookupFunction<ImageAlphaClearC, ImageAlphaClearDart>('ImageAlphaClear');

typedef ImageAlphaMaskC    = Void Function(Pointer<Image>, Image);
typedef ImageAlphaMaskDart = void Function(Pointer<Image>, Image);
final imageAlphaMask = rlDyLib.lookupFunction<ImageAlphaMaskC, ImageAlphaMaskDart>('ImageAlphaMask');

typedef ImageAlphaPremultiplyC    = Void Function(Pointer<Image>);
typedef ImageAlphaPremultiplyDart = void Function(Pointer<Image>);
final imageAlphaPremultiply = rlDyLib.lookupFunction<ImageAlphaPremultiplyC, ImageAlphaPremultiplyDart>('ImageAlphaPremultiply');

typedef ImageBlurGaussianC    = Void Function(Pointer<Image>, Int32);
typedef ImageBlurGaussianDart = void Function(Pointer<Image>, int);
final imageBlurGaussian = rlDyLib.lookupFunction<ImageBlurGaussianC, ImageBlurGaussianDart>('ImageBlurGaussian');

typedef ImageKernelConvolutionC    = Void Function(Pointer<Image>, Pointer<Float>, Int32);
typedef ImageKernelConvolutionDart = void Function(Pointer<Image>, Pointer<Float>, int);
final imageKernelConvolution = rlDyLib.lookupFunction<ImageKernelConvolutionC, ImageKernelConvolutionDart>('ImageKernelConvolution');

typedef ImageResizeC    = Void Function(Pointer<Image>, Int32, Int32);
typedef ImageResizeDart = void Function(Pointer<Image>, int, int);
final imageResize = rlDyLib.lookupFunction<ImageResizeC, ImageResizeDart>('ImageResize');

typedef ImageResizeNNC    = Void Function(Pointer<Image>, Int32, Int32);
typedef ImageResizeNNDart = void Function(Pointer<Image>, int, int);
final imageResizeNN = rlDyLib.lookupFunction<ImageResizeNNC, ImageResizeNNDart>('ImageResizeNN');

typedef ImageResizeCanvasC    = Void Function(Pointer<Image>, Int32, Int32, Int32, Int32, Color);
typedef ImageResizeCanvasDart = void Function(Pointer<Image>, int, int, int, int, Color);
final imageResizeCanvas = rlDyLib.lookupFunction<ImageResizeCanvasC, ImageResizeCanvasDart>('ImageResizeCanvas');

typedef ImageMipmapsC    = Void Function(Pointer<Image>);
typedef ImageMipmapsDart = void Function(Pointer<Image>);
final imageMipmaps = rlDyLib.lookupFunction<ImageMipmapsC, ImageMipmapsDart>('ImageMipmaps');

typedef ImageDitherC    = Void Function(Pointer<Image>, Int32, Int32, Int32, Int32);
typedef ImageDitherDart = void Function(Pointer<Image>, int, int, int, int);
final imageDither = rlDyLib.lookupFunction<ImageDitherC, ImageDitherDart>('ImageDither');

typedef ImageFlipVerticalC    = Void Function(Pointer<Image>);
typedef ImageFlipVerticalDart = void Function(Pointer<Image>);
final imageFlipVertical = rlDyLib.lookupFunction<ImageFlipVerticalC, ImageFlipVerticalDart>('ImageFlipVertical');

typedef ImageFlipHorizontalC    = Void Function(Pointer<Image>);
typedef ImageFlipHorizontalDart = void Function(Pointer<Image>);
final imageFlipHorizontal = rlDyLib.lookupFunction<ImageFlipHorizontalC, ImageFlipHorizontalDart>('ImageFlipHorizontal');

typedef ImageRotateC    = Void Function(Pointer<Image>, Int32);
typedef ImageRotateDart = void Function(Pointer<Image>, int);
final imageRotate = rlDyLib.lookupFunction<ImageRotateC, ImageRotateDart>('ImageRotate');

typedef ImageRotateCWC    = Void Function(Pointer<Image>);
typedef ImageRotateCWDart = void Function(Pointer<Image>);
final imageRotateCW = rlDyLib.lookupFunction<ImageRotateCWC, ImageRotateCWDart>('ImageRotateCW');

typedef ImageRotateCCWC    = Void Function(Pointer<Image>);
typedef ImageRotateCCWDart = void Function(Pointer<Image>);
final imageRotateCCW = rlDyLib.lookupFunction<ImageRotateCCWC, ImageRotateCCWDart>('ImageRotateCCW');

typedef ImageColorTintC    = Void Function(Pointer<Image>, Color);
typedef ImageColorTintDart = void Function(Pointer<Image>, Color);
final imageColorTint = rlDyLib.lookupFunction<ImageColorTintC, ImageColorTintDart>('ImageColorTint');

typedef ImageColorInvertC    = Void Function(Pointer<Image>);
typedef ImageColorInvertDart = void Function(Pointer<Image>);
final imageColorInvert = rlDyLib.lookupFunction<ImageColorInvertC, ImageColorInvertDart>('ImageColorInvert');

typedef ImageColorGrayscaleC    = Void Function(Pointer<Image>);
typedef ImageColorGrayscaleDart = void Function(Pointer<Image>);
final imageColorGrayscale = rlDyLib.lookupFunction<ImageColorGrayscaleC, ImageColorGrayscaleDart>('ImageColorGrayscale');

typedef ImageColorContrastC    = Void Function(Pointer<Image>, Int32);
typedef ImageColorContrastDart = void Function(Pointer<Image>, int);
final imageColorContrast = rlDyLib.lookupFunction<ImageColorContrastC, ImageColorContrastDart>('ImageColorContrast');

typedef ImageColorBrightnessC    = Void Function(Pointer<Image>, Int32);
typedef ImageColorBrightnessDart = void Function(Pointer<Image>, int);
final imageColorBrightness = rlDyLib.lookupFunction<ImageColorBrightnessC, ImageColorBrightnessDart>('ImageColorBrightness');

typedef ImageColorReplaceC    = Void Function(Pointer<Image>, Color, Color);
typedef ImageColorReplaceDart = void Function(Pointer<Image>, Color, Color);
final imageColorReplace = rlDyLib.lookupFunction<ImageColorReplaceC, ImageColorReplaceDart>('ImageColorReplace');

typedef LoadImageColorsC    = Pointer<Color> Function(Image);
typedef LoadImageColorsDart = Pointer<Color> Function(Image);
final loadImageColors = rlDyLib.lookupFunction<LoadImageColorsC, LoadImageColorsDart>('LoadImageColors');

typedef LoadImagePaletteC    = Pointer<Color> Function(Image, Int32, Pointer<Int32>);
typedef LoadImagePaletteDart = Pointer<Color> Function(Image, int, Pointer<Int32>);
final loadImagePalette = rlDyLib.lookupFunction<LoadImagePaletteC, LoadImagePaletteDart>('LoadImagePalette');

typedef UnloadImageColorsC    = Void Function(Pointer<Color>);
typedef UnloadImageColorsDart = void Function(Pointer<Color>);
final unloadImageColors = rlDyLib.lookupFunction<UnloadImageColorsC, UnloadImageColorsDart>('UnloadImageColors');

typedef UnloadImagePaletteC    = Void Function(Pointer<Color>);
typedef UnloadImagePaletteDart = void Function(Pointer<Color>);
final unloadImagePalette = rlDyLib.lookupFunction<UnloadImagePaletteC, UnloadImagePaletteDart>('UnloadImagePalette');

typedef GetImageAlphaBorderC    = Rectangle Function(Image, Float);
typedef GetImageAlphaBorderDart = Rectangle Function(Image, double);
final getImageAlphaBorder = rlDyLib.lookupFunction<GetImageAlphaBorderC, GetImageAlphaBorderDart>('GetImageAlphaBorder');

typedef GetImageColorC    = Color Function(Image, Int32, Int32);
typedef GetImageColorDart = Color Function(Image, int, int);
final getImageColor = rlDyLib.lookupFunction<GetImageColorC, GetImageColorDart>('GetImageColor');

typedef ImageClearBackgroundC    = Void Function(Pointer<Image>, Color);
typedef ImageClearBackgroundDart = void Function(Pointer<Image>, Color);
final imageClearBackground = rlDyLib.lookupFunction<ImageClearBackgroundC, ImageClearBackgroundDart>('ImageClearBackground');

typedef ImageDrawPixelC    = Void Function(Pointer<Image>, Int32, Int32, Color);
typedef ImageDrawPixelDart = void Function(Pointer<Image>, int, int, Color);
final imageDrawPixel = rlDyLib.lookupFunction<ImageDrawPixelC, ImageDrawPixelDart>('ImageDrawPixel');

typedef ImageDrawPixelVC    = Void Function(Pointer<Image>, Vector2, Color);
typedef ImageDrawPixelVDart = void Function(Pointer<Image>, Vector2, Color);
final imageDrawPixelV = rlDyLib.lookupFunction<ImageDrawPixelVC, ImageDrawPixelVDart>('ImageDrawPixelV');

typedef ImageDrawLineC    = Void Function(Pointer<Image>, Int32, Int32, Int32, Int32, Color);
typedef ImageDrawLineDart = void Function(Pointer<Image>, int, int, int, int, Color);
final imageDrawLine = rlDyLib.lookupFunction<ImageDrawLineC, ImageDrawLineDart>('ImageDrawLine');

typedef ImageDrawLineVC    = Void Function(Pointer<Image>, Vector2, Vector2, Color);
typedef ImageDrawLineVDart = void Function(Pointer<Image>, Vector2, Vector2, Color);
final imageDrawLineV = rlDyLib.lookupFunction<ImageDrawLineVC, ImageDrawLineVDart>('ImageDrawLineV');

typedef ImageDrawLineExC    = Void Function(Pointer<Image>, Vector2, Vector2, Int32, Color);
typedef ImageDrawLineExDart = void Function(Pointer<Image>, Vector2, Vector2, int, Color);
final imageDrawLineEx = rlDyLib.lookupFunction<ImageDrawLineExC, ImageDrawLineExDart>('ImageDrawLineEx');

typedef ImageDrawLineStripC    = Void Function(Pointer<Image>, Pointer<Vector2>, Int32, Color);
typedef ImageDrawLineStripDart = void Function(Pointer<Image>, Pointer<Vector2>, int, Color);
final imageDrawLineStrip = rlDyLib.lookupFunction<ImageDrawLineStripC, ImageDrawLineStripDart>('ImageDrawLineStrip');

typedef ImageDrawTriangleC    = Void Function(Pointer<Image>, Vector2, Vector2, Vector2, Color);
typedef ImageDrawTriangleDart = void Function(Pointer<Image>, Vector2, Vector2, Vector2, Color);
final imageDrawTriangle = rlDyLib.lookupFunction<ImageDrawTriangleC, ImageDrawTriangleDart>('ImageDrawTriangle');

typedef ImageDrawTriangleGradientC    = Void Function(Pointer<Image>, Vector2, Vector2, Vector2, Color, Color, Color);
typedef ImageDrawTriangleGradientDart = void Function(Pointer<Image>, Vector2, Vector2, Vector2, Color, Color, Color);
final imageDrawTriangleGradient = rlDyLib.lookupFunction<ImageDrawTriangleGradientC, ImageDrawTriangleGradientDart>('ImageDrawTriangleGradient');

typedef ImageDrawTriangleLinesC    = Void Function(Pointer<Image>, Vector2, Vector2, Vector2, Color);
typedef ImageDrawTriangleLinesDart = void Function(Pointer<Image>, Vector2, Vector2, Vector2, Color);
final imageDrawTriangleLines = rlDyLib.lookupFunction<ImageDrawTriangleLinesC, ImageDrawTriangleLinesDart>('ImageDrawTriangleLines');

typedef ImageDrawTriangleFanC    = Void Function(Pointer<Image>, Pointer<Vector2>, Int32, Color);
typedef ImageDrawTriangleFanDart = void Function(Pointer<Image>, Pointer<Vector2>, int, Color);
final imageDrawTriangleFan = rlDyLib.lookupFunction<ImageDrawTriangleFanC, ImageDrawTriangleFanDart>('ImageDrawTriangleFan');

typedef ImageDrawTriangleStripC    = Void Function(Pointer<Image>, Pointer<Vector2>, Int32, Color);
typedef ImageDrawTriangleStripDart = void Function(Pointer<Image>, Pointer<Vector2>, int, Color);
final imageDrawTriangleStrip = rlDyLib.lookupFunction<ImageDrawTriangleStripC, ImageDrawTriangleStripDart>('ImageDrawTriangleStrip');

typedef ImageDrawRectangleC    = Void Function(Pointer<Image>, Int32, Int32, Int32, Int32, Color);
typedef ImageDrawRectangleDart = void Function(Pointer<Image>, int, int, int, int, Color);
final imageDrawRectangle = rlDyLib.lookupFunction<ImageDrawRectangleC, ImageDrawRectangleDart>('ImageDrawRectangle');

typedef ImageDrawRectangleVC    = Void Function(Pointer<Image>, Vector2, Vector2, Color);
typedef ImageDrawRectangleVDart = void Function(Pointer<Image>, Vector2, Vector2, Color);
final imageDrawRectangleV = rlDyLib.lookupFunction<ImageDrawRectangleVC, ImageDrawRectangleVDart>('ImageDrawRectangleV');

typedef ImageDrawRectangleRecC    = Void Function(Pointer<Image>, Rectangle, Color);
typedef ImageDrawRectangleRecDart = void Function(Pointer<Image>, Rectangle, Color);
final imageDrawRectangleRec = rlDyLib.lookupFunction<ImageDrawRectangleRecC, ImageDrawRectangleRecDart>('ImageDrawRectangleRec');

typedef ImageDrawRectangleProC    = Void Function(Pointer<Image>, Rectangle, Vector2, Float, Color);
typedef ImageDrawRectangleProDart = void Function(Pointer<Image>, Rectangle, Vector2, double, Color);
final imageDrawRectanglePro = rlDyLib.lookupFunction<ImageDrawRectangleProC, ImageDrawRectangleProDart>('ImageDrawRectanglePro');

typedef ImageDrawRectangleLinesC    = Void Function(Pointer<Image>, Int32, Int32, Int32, Int32, Color);
typedef ImageDrawRectangleLinesDart = void Function(Pointer<Image>, int, int, int, int, Color);
final imageDrawRectangleLines = rlDyLib.lookupFunction<ImageDrawRectangleLinesC, ImageDrawRectangleLinesDart>('ImageDrawRectangleLines');

typedef ImageDrawRectangleLinesExC    = Void Function(Pointer<Image>, Rectangle, Int32, Color);
typedef ImageDrawRectangleLinesExDart = void Function(Pointer<Image>, Rectangle, int, Color);
final imageDrawRectangleLinesEx = rlDyLib.lookupFunction<ImageDrawRectangleLinesExC, ImageDrawRectangleLinesExDart>('ImageDrawRectangleLinesEx');

typedef ImageDrawRectangleGradientExC    = Void Function(Pointer<Image>, Rectangle, Color, Color, Color, Color);
typedef ImageDrawRectangleGradientExDart = void Function(Pointer<Image>, Rectangle, Color, Color, Color, Color);
final imageDrawRectangleGradientEx = rlDyLib.lookupFunction<ImageDrawRectangleGradientExC, ImageDrawRectangleGradientExDart>('ImageDrawRectangleGradientEx');

typedef ImageDrawCircleC    = Void Function(Pointer<Image>, Int32, Int32, Int32, Color);
typedef ImageDrawCircleDart = void Function(Pointer<Image>, int, int, int, Color);
final imageDrawCircle = rlDyLib.lookupFunction<ImageDrawCircleC, ImageDrawCircleDart>('ImageDrawCircle');

typedef ImageDrawCircleVC    = Void Function(Pointer<Image>, Vector2, Int32, Color);
typedef ImageDrawCircleVDart = void Function(Pointer<Image>, Vector2, int, Color);
final imageDrawCircleV = rlDyLib.lookupFunction<ImageDrawCircleVC, ImageDrawCircleVDart>('ImageDrawCircleV');

typedef ImageDrawCircleLinesC    = Void Function(Pointer<Image>, Int32, Int32, Int32, Color);
typedef ImageDrawCircleLinesDart = void Function(Pointer<Image>, int, int, int, Color);
final imageDrawCircleLines = rlDyLib.lookupFunction<ImageDrawCircleLinesC, ImageDrawCircleLinesDart>('ImageDrawCircleLines');

typedef ImageDrawCircleLinesVC    = Void Function(Pointer<Image>, Vector2, Int32, Color);
typedef ImageDrawCircleLinesVDart = void Function(Pointer<Image>, Vector2, int, Color);
final imageDrawCircleLinesV = rlDyLib.lookupFunction<ImageDrawCircleLinesVC, ImageDrawCircleLinesVDart>('ImageDrawCircleLinesV');

typedef ImageDrawCircleGradientC    = Void Function(Pointer<Image>, Vector2, Float, Color, Color);
typedef ImageDrawCircleGradientDart = void Function(Pointer<Image>, Vector2, double, Color, Color);
final imageDrawCircleGradient = rlDyLib.lookupFunction<ImageDrawCircleGradientC, ImageDrawCircleGradientDart>('ImageDrawCircleGradient');

typedef ImageDrawImageC    = Void Function(Pointer<Image>, Image, Int32, Int32, Color);
typedef ImageDrawImageDart = void Function(Pointer<Image>, Image, int, int, Color);
final imageDrawImage = rlDyLib.lookupFunction<ImageDrawImageC, ImageDrawImageDart>('ImageDrawImage');

typedef ImageDrawImageExC    = Void Function(Pointer<Image>, Image, Vector2, Float, Float, Color);
typedef ImageDrawImageExDart = void Function(Pointer<Image>, Image, Vector2, double, double, Color);
final imageDrawImageEx = rlDyLib.lookupFunction<ImageDrawImageExC, ImageDrawImageExDart>('ImageDrawImageEx');

typedef ImageDrawImageRecC    = Void Function(Pointer<Image>, Image, Rectangle, Vector2, Color);
typedef ImageDrawImageRecDart = void Function(Pointer<Image>, Image, Rectangle, Vector2, Color);
final imageDrawImageRec = rlDyLib.lookupFunction<ImageDrawImageRecC, ImageDrawImageRecDart>('ImageDrawImageRec');

typedef ImageDrawImageProC    = Void Function(Pointer<Image>, Image, Rectangle, Rectangle, Vector2, Float, Color);
typedef ImageDrawImageProDart = void Function(Pointer<Image>, Image, Rectangle, Rectangle, Vector2, double, Color);
final imageDrawImagePro = rlDyLib.lookupFunction<ImageDrawImageProC, ImageDrawImageProDart>('ImageDrawImagePro');

typedef ImageDrawTextC    = Void Function(Pointer<Image>, Pointer<Utf8>, Int32, Int32, Int32, Color);
typedef ImageDrawTextDart = void Function(Pointer<Image>, Pointer<Utf8>, int, int, int, Color);
final imageDrawText = rlDyLib.lookupFunction<ImageDrawTextC, ImageDrawTextDart>('ImageDrawText');

typedef ImageDrawTextExC    = Void Function(Pointer<Image>, Font, Pointer<Utf8>, Vector2, Float, Float, Color);
typedef ImageDrawTextExDart = void Function(Pointer<Image>, Font, Pointer<Utf8>, Vector2, double, double, Color);
final imageDrawTextEx = rlDyLib.lookupFunction<ImageDrawTextExC, ImageDrawTextExDart>('ImageDrawTextEx');

typedef ImageDrawTextProC    = Void Function(Pointer<Image>, Font, Pointer<Utf8>, Vector2, Vector2, Float, Float, Float, Color);
typedef ImageDrawTextProDart = void Function(Pointer<Image>, Font, Pointer<Utf8>, Vector2, Vector2, double, double, double, Color);
final imageDrawTextPro = rlDyLib.lookupFunction<ImageDrawTextProC, ImageDrawTextProDart>('ImageDrawTextPro');
