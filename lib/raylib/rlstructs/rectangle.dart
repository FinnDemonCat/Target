// dart format off
part of '../rlstructs.dart';

/// Rectangle, 4 components
final class Rectangle extends Struct {
	@Float() external double x;
	@Float() external double y;
	@Float() external double width;
	@Float() external double height;

	factory Rectangle(num x, num y, num width, num height) {
		return Struct.create<Rectangle>()
			..x = x.toDouble()
			..y = y.toDouble()
			..width = width.toDouble()
			..height = height.toDouble();
	}
}