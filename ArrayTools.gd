@tool
class_name ArrayTools extends Node

static func Cleanup(array: Array, clean: bool = false) -> Array:
	var out := Array([], TYPE_OBJECT, array.get_typed_class_name(), array.get_typed_script())
	for val: Variant in array:
		if clean and !val: continue
		if !out.has(val):
			out.append(val)
	return out
