///|
/// Base type that consolidates common operations for TypedArray.
/// Downcast from concrete TypedArray types using as_typed_array() to use.
#external
pub type TypedArray

///|
pub fn TypedArray::as_any(self : TypedArray) -> @core.Any = "%identity"

///|
/// Common methods
pub fn TypedArray::length(self : TypedArray) -> Int32 {
  self.as_any()._get("length").cast()
}

///|
pub fn TypedArray::byteLength(self : TypedArray) -> Int32 {
  self.as_any()._get("byteLength").cast()
}

///|
pub fn TypedArray::byteOffset(self : TypedArray) -> Int32 {
  self.as_any()._get("byteOffset").cast()
}

///|
pub fn TypedArray::slice(
  self : TypedArray,
  start~ : Int32 = 0,
  end? : Int32,
) -> TypedArray {
  match end {
    Some(e) =>
      self.as_any()._call("slice", [@core.any(start), @core.any(e)]).cast()
    None => self.as_any()._call("slice", [@core.any(start)]).cast()
  }
}

///|
pub fn TypedArray::subarray(
  self : TypedArray,
  begin~ : Int32 = 0,
  end? : Int32,
) -> TypedArray {
  match end {
    Some(e) =>
      self.as_any()._call("subarray", [@core.any(begin), @core.any(e)]).cast()
    None => self.as_any()._call("subarray", [@core.any(begin)]).cast()
  }
}

///|
pub fn TypedArray::indexOf(
  self : Self,
  search_element : Int32,
  from_index~ : Int32 = 0,
) -> Int32 {
  self
  .as_any()
  ._call("indexOf", [@core.any(search_element), @core.any(from_index)])
  .cast()
}

///|
pub fn TypedArray::lastIndexOf(
  self : Self,
  search_element : Int32,
  from_index~ : Int32 = 0,
) -> Int32 {
  self
  .as_any()
  ._call("lastIndexOf", [@core.any(search_element), @core.any(from_index)])
  .cast()
}

///|
pub fn TypedArray::copyWithin(
  self : TypedArray,
  target : Int32,
  start : Int32,
  end? : Int32,
) -> TypedArray {
  match end {
    Some(e) =>
      self
      .as_any()
      ._call("copyWithin", [@core.any(target), @core.any(start), @core.any(e)])
      .cast()
    None =>
      self
      .as_any()
      ._call("copyWithin", [@core.any(target), @core.any(start)])
      .cast()
  }
}

///|
pub fn TypedArray::reverse(self : TypedArray) -> TypedArray {
  self.as_any()._call("reverse", []).cast()
}

///|
pub fn TypedArray::sort(self : TypedArray) -> TypedArray {
  self.as_any()._call("sort", []).cast()
}

///|
pub fn TypedArray::join(self : TypedArray, separator~ : String = ",") -> String {
  self.as_any()._call("join", [@core.any(separator)]).cast()
}

///|
pub fn TypedArray::toString(self : TypedArray) -> String {
  self.as_any()._call("toString", []).cast()
}

///|
#alias("_[_]=_")
pub extern "js" fn TypedArray::set_at(
  self : Self,
  index : Int32,
  value : Int32,
) -> Unit =
  #| (arr, i, v) => arr[i] = v

///|
#alias("_[_]")
pub extern "js" fn TypedArray::get_at(self : Self, index : Int32) -> Int32 =
  #| (arr, i) => arr[i]

///|
pub fn TypedArray::set(
  self : Self,
  array : Array[Int32],
  offset~ : Int32 = 0,
) -> Unit {
  let arr = @core.any(FixedArray::from_array(array[:]))
  let self_any : @core.Any = self.as_any() |> @core.any
  self_any._call("set", [arr, @core.any(offset)]) |> ignore
}

///|
pub fn TypedArray::fill(
  self : Self,
  value : Int32,
  start~ : Int32 = 0,
  end? : Int32,
) -> Self {
  match end {
    Some(e) =>
      self
      .as_any()
      ._call("fill", [@core.any(value), @core.any(start), @core.any(e)])
      .cast()
    None =>
      self.as_any()._call("fill", [@core.any(value), @core.any(start)]).cast()
  }
}

///|
pub fn TypedArray::includes(
  self : Self,
  search_element : Int32,
  from_index~ : Int32 = 0,
) -> Bool {
  self
  .as_any()
  ._call("includes", [@core.any(search_element), @core.any(from_index)])
  .cast()
}
