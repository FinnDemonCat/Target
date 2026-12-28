// dart format off
part of '../rlstructs.dart';

/// NPatchInfo, n-patch layout info
final class NPatchInfo extends Struct {
	external Rectangle source;
	@Int32() external int left;
	@Int32() external int top;
	@Int32() external int right;
	@Int32() external int bottom;
	@Int32() external int layout;

	factory NPatchInfo(Rectangle source, int left, int top, int right, int bottom, [NPatchLayout layout = .NINE_PATCH]) {
		return Struct.create<NPatchInfo>()
			..source = source
			..left = left
			..top = top
			..right = right
			..bottom = bottom
			..layout = layout.index;
	}
}