///|
pub(all) struct Uint8Array {
  buffer : ArrayBuffer
  byteLength : Int32
  byteOffset : Int32
  length : Int32
}

///|
pub fn Uint8Array::as_any(self : Uint8Array) -> @core.Any = "%identity"

///|
pub fn Uint8Array::as_typed_array(self : Uint8Array) -> TypedArray = "%identity"

///|
extern "js" fn ffi_uint8array_from_size(length : Int32) -> @core.Any =
  #| (len) => new Uint8Array(len)

///|
pub fn Uint8Array::from_size(length : Int32) -> Uint8Array {
  @core.identity(ffi_uint8array_from_size(length))
}

///|
extern "js" fn ffi_uint8array_from_array(
  array : FixedArray[Int32],
) -> @core.Any =
  #| (arr) => new Uint8Array(arr)

///|
pub fn Uint8Array::from_array(array : Array[Int32]) -> Uint8Array {
  @core.identity(ffi_uint8array_from_array(FixedArray::from_array(array[:])))
}

///|
extern "js" fn ffi_uint8array_from_buffer(
  buffer : @core.Any,
  byte_offset : Int32,
  length : Int32?,
) -> @core.Any =
  #| (buf, offset, len) => len !== undefined ? new Uint8Array(buf, offset, len) : new Uint8Array(buf, offset)

///|
pub fn Uint8Array::from_array_buffer(
  buffer : ArrayBuffer,
  byte_offset~ : Int32 = 0,
  length? : Int32,
) -> Uint8Array {
  @core.identity(
    ffi_uint8array_from_buffer(
      buffer.to_any() |> @core.identity,
      byte_offset,
      length,
    ),
  )
}

// ///|

///|
pub(all) struct Uint16Array {
  buffer : ArrayBuffer
  byteLength : UInt32
  byteOffset : UInt32
  length : UInt32
}

// ///|

///|
pub fn Uint16Array::as_any(self : Uint16Array) -> @core.Any = "%identity"

///|
pub fn Uint16Array::as_typed_array(self : Uint16Array) -> TypedArray = "%identity"

///|
pub fn Uint16Array::from_array_buffer(
  buffer : ArrayBuffer,
  byte_offset~ : Int32 = 0,
  length? : Int32,
) -> Uint16Array {
  @core.identity(
    ffi_uint16array_from_buffer(
      buffer.to_any() |> @core.identity,
      byte_offset,
      length,
    ),
  )
}

///|
extern "js" fn ffi_uint16array_from_buffer(
  buffer : @core.Any,
  byte_offset : Int32,
  length : Int32?,
) -> @core.Any =
  #| (buf, offset, len) => len !== undefined ? new Uint16Array(buf, offset, len) : new Uint16Array(buf, offset)

// ///|

///|
pub(all) struct Uint32Array {
  buffer : ArrayBuffer
  byteLength : UInt32
  byteOffset : UInt32
  length : UInt32
}

///|
pub extern "js" fn Uint32Array::as_typed_array(
  self : Uint32Array,
) -> TypedArray = "%identity"

// ///|
// pub fn Uint32Array::as_any(self : Uint32Array) -> @core.Any = "%identity"

///|
pub(all) struct Int8Array {
  buffer : ArrayBuffer
  byteLength : UInt32
  byteOffset : UInt32
  length : UInt32
}

///|
pub extern "js" fn Int8Array::as_typed_array(self : Int8Array) -> TypedArray = "%identity"

///|
pub fn Int8Array::as_any(self : Int8Array) -> @core.Any = "%identity"

///|
pub(all) struct Int16Array {
  buffer : ArrayBuffer
  byteLength : Int32
  byteOffset : Int32
  length : Int32
}

///|
pub fn Int16Array::as_typed_array(self : Int16Array) -> TypedArray = "%identity"

///|
pub(all) struct Int32Array {
  buffer : ArrayBuffer
  byteLength : Int32
  byteOffset : Int32
  length : Int32
}

///|
pub fn Int32Array::as_typed_array(self : Int32Array) -> TypedArray = "%identity"

// ///|

///|
pub fn Int32Array::as_any(self : Int32Array) -> @core.Any = "%identity"

///|
pub(all) struct Float32Array {
  buffer : ArrayBuffer
  byteLength : Int32
  byteOffset : Int32
  length : Int32
}

///|
pub fn Float32Array::as_typed_array(self : Float32Array) -> TypedArray = "%identity"

///|
pub fn Float32Array::as_any(self : Float32Array) -> @core.Any = "%identity"

///|
pub(all) struct Float64Array {
  buffer : ArrayBuffer
  byteLength : Int32
  byteOffset : Int32
  length : Int32
}

///|
pub fn Float64Array::as_typed_array(self : Float64Array) -> TypedArray = "%identity"

///|
pub fn Float64Array::as_any(self : Float64Array) -> @core.Any = "%identity"

///|
pub(all) struct BigInt64Array {
  buffer : ArrayBuffer
  byteLength : Int32
  byteOffset : Int32
  length : Int32
}

///|
pub fn BigInt64Array::as_typed_array(self : BigInt64Array) -> TypedArray = "%identity"

///|
pub fn BigInt64Array::as_any(self : BigInt64Array) -> @core.Any = "%identity"

///|
pub(all) struct BigUint64Array {
  buffer : ArrayBuffer
  byteLength : Int32
  byteOffset : Int32
  length : Int32
}

///|
pub fn BigUint64Array::as_typed_array(self : BigUint64Array) -> TypedArray = "%identity"

///|
pub fn BigUint64Array::as_any(self : BigUint64Array) -> @core.Any = "%identity"
