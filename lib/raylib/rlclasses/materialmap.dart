// dart format off
part of '../rlclasses.dart';

class MaterialMap extends NativeWrapper<rlstructs.MaterialMap> implements Finalizable {
	rlstructs.MaterialMap get ref => pointer.ref;
	set ref(rlstructs.MaterialMap value) => pointer.ref = value;

	Texture get texture => Texture._Recieve(ref.texture);
	rlstructs.Color get color => ref.color;
	double get value => ref.value;

	set texture(Texture value) => ref.texture = value.ref;
	set color(rlstructs.Color value) => ref.color = value;
	set value(num value) => ref.value = value.toDouble();

	// ignore: unused_element_parameter, unused_element
	MaterialMap._Encapsulate(super.pointer,{ super.IsOwner, super.length }): super.fromAddress() {
		if (IsOwner)
			_finalizer.attach(this, pointer, detach: this);
	}

	// ignore: unused_element_parameter, unused_element
	MaterialMap._Recieve(rlstructs.MaterialMap result,{ super.IsOwner, super.length }): super(sizeOf<rlstructs.MaterialMap>()) {
		ref = result;
		_finalizer.attach(this, pointer, detach: this);
	}

	// ========================================== Finalizer ==========================================

	static final _finalizer = Finalizer<Pointer<rlstructs.MaterialMap>>((pointer) {
		malloc.free(pointer);
	});
}