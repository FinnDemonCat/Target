// dart format off
part of '../rlstructs.dart';

/// Rectangle, 4 components
final class Rectangle extends Struct {
	@Float() external double x;
	@Float() external double y;
	@Float() external double width;
	@Float() external double height;

	factory Rectangle([num x = 0.0, num y = 0.0, num width = 0.0, num height = 0.0]) {
		return Struct.create<Rectangle>()
			..x = x.toDouble()
			..y = y.toDouble()
			..width = width.toDouble()
			..height = height.toDouble();
	}

  void Set({
    num? x,
    num? y,
    num? width,
    num? height
  }) {
    if (x != null) this.x = x.toDouble();
    if (y != null) this.y = y.toDouble();
    if (width != null) this.width = width.toDouble();
    if (height != null) this.height = height.toDouble();
  }
}