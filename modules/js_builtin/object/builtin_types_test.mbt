// Tests for frequently used JavaScript builtin types
// Organized in the same order as builtins_types.mbt

///| Object tests

///|
test "Object creation and basic operations" {
  let obj = @core.new_object()
  obj._set("name", "Alice" |> @core.any)
  obj._set("age", 30 |> @core.any)
  assert_eq(@core.identity(obj._get("name")), "Alice")
  assert_eq(@core.identity(obj._get("age")), 30)
  let obj_typed : @object.Object = @core.identity(obj)
  assert_true(obj_typed.hasOwnProperty("name"))
  assert_false(obj_typed.hasOwnProperty("nonexistent"))
}

///|
test "Object::create" {
  let obj = @object.Object::create(@core.new_object())
  assert_true(@core.is_object(obj))
}

///|
test "Object::keys, values, entries" {
  let obj = @core.new_object()
  obj._set("name", "Alice" |> @core.any)
  obj._set("age", 30 |> @core.any)
  obj._set("city", "Tokyo" |> @core.any)

  // Test keys
  let keys = @object.Object::keys(obj)
  assert_eq(keys.length(), 3)
  assert_true(keys.contains("name"))
  assert_true(keys.contains("age"))
  assert_true(keys.contains("city"))

  // Test values
  let obj2 = @core.new_object()
  obj2._set("a", 1 |> @core.any)
  obj2._set("b", 2 |> @core.any)
  obj2._set("c", 3 |> @core.any)
  let values = @object.Object::values(obj2)
  assert_eq(values.length(), 3)
  let sum : Int32 = @core.identity(values[0]) +
    @core.identity(values[1]) +
    @core.identity(values[2])
  assert_eq(sum, 6)

  // Test entries
  let entries = @object.Object::entries(obj)
  assert_eq(entries.length(), 3)
  let mut found_name = false
  let mut found_age = false
  for entry in entries {
    let (key, value) = entry
    if key == "name" {
      assert_eq(@core.identity(value), "Alice")
      found_name = true
    } else if key == "age" {
      assert_eq(@core.identity(value), 30)
      found_age = true
    }
  }
  assert_true(found_name)
  assert_true(found_age)
}

///|
test "Object::assign" {
  let target = @core.new_object()
  target._set("a", 1 |> @core.any)
  target._set("b", 2 |> @core.any)
  let source = @core.new_object()
  source._set("b", 3 |> @core.any)
  source._set("c", 4 |> @core.any)
  let result = @object.Object::assign(target, source)
  assert_eq(@core.identity(result._get("a")), 1)
  assert_eq(@core.identity(result._get("b")), 3)
  assert_eq(@core.identity(result._get("c")), 4)
}

///|
test "Object::is_ comparison" {
  let obj1 = @core.new_object()
  let obj2 = @core.new_object()
  assert_true(@object.Object::is_(obj1, obj1))
  assert_false(@object.Object::is_(obj1, obj2))

  // Primitive values
  assert_true(@object.Object::is_(42 |> @core.any, 42 |> @core.any))
  assert_false(@object.Object::is_(42 |> @core.any, 43 |> @core.any))
  assert_true(@object.Object::is_("hello" |> @core.any, "hello" |> @core.any))
  assert_false(@object.Object::is_("hello" |> @core.any, "world" |> @core.any))
}

///|
test "Object freeze, seal, preventExtensions" {
  // Test freeze
  let frozen = @core.new_object()
  frozen._set("a", 1 |> @core.any)
  assert_false(@object.Object::isFrozen(frozen))
  @object.Object::freeze(frozen) |> ignore
  assert_true(@object.Object::isFrozen(frozen))
  assert_false(@object.Object::isExtensible_static(frozen))
  assert_eq(@core.identity(frozen._get("a")), 1)

  // Test seal
  let sealed_obj = @core.new_object()
  sealed_obj._set("b", 2 |> @core.any)
  assert_false(@object.Object::isSealed(sealed_obj))
  @object.Object::seal(sealed_obj) |> ignore
  assert_true(@object.Object::isSealed(sealed_obj))
  assert_false(@object.Object::isExtensible_static(sealed_obj))
  assert_eq(@core.identity(sealed_obj._get("b")), 2)

  // Test preventExtensions
  let non_ext = @core.new_object()
  non_ext._set("c", 3 |> @core.any)
  assert_true(@object.Object::isExtensible_static(non_ext))
  @object.Object::preventExtensions(non_ext) |> ignore
  assert_false(@object.Object::isExtensible_static(non_ext))
  assert_eq(@core.identity(non_ext._get("c")), 3)

  // Compare all three
  assert_true(@object.Object::isFrozen(frozen))
  assert_true(@object.Object::isSealed(frozen))
  assert_false(@object.Object::isFrozen(sealed_obj))
  assert_true(@object.Object::isSealed(sealed_obj))
  assert_false(@object.Object::isFrozen(non_ext))
  assert_false(@object.Object::isSealed(non_ext))
}

///|
test "Object::propertyIsEnumerable" {
  let obj = @core.new_object()
  obj._set("enumerable", "value" |> @core.any)
  let obj_typed : @object.Object = @core.identity(obj)
  assert_true(obj_typed.propertyIsEnumerable("enumerable"))
  assert_false(obj_typed.propertyIsEnumerable("nonexistent"))
}

///|
test "Object::isPrototypeOf" {
  let parent = @core.new_object()
  let parent_typed : @object.Object = @core.identity(parent)
  let child = @object.Object::create(parent)
  assert_true(parent_typed.isPrototypeOf(child))
  let child_obj : @object.Object = @core.identity(child)
  assert_false(child_obj.isPrototypeOf(parent))
}

///|
test "Object::isExtensible instance method" {
  let obj = @core.new_object()
  obj._set("prop", "value" |> @core.any)
  let obj_typed : @object.Object = @core.identity(obj)
  assert_true(obj_typed.isExtensible())
  @object.Object::preventExtensions(obj) |> ignore
  assert_false(obj_typed.isExtensible())
}

///|
test "Object with empty strings" {
  let obj = @core.new_object()
  obj._set("empty", "" |> @core.any)
  assert_eq(@core.identity(obj._get("empty")), "")
  let obj_typed : @object.Object = @core.identity(obj)
  assert_true(obj_typed.hasOwnProperty("empty"))
}

///| Array tests

///|
test "JsArray creation and type checking" {
  let arr = @core.new_array()
  assert_true(@core.is_array(arr))
  assert_true(@core.is_object(arr))

  // FixedArray uses the native JavaScript array representation.
  assert_true(@core.is_array(([1] : FixedArray[Int32]) |> @core.any))
}

///| Type conversion and casting tests

///|
test "Primitive type casting" {
  let int_val = @core.any(42)
  let int_result : Int32 = @core.identity(int_val)
  assert_eq(int_result, 42)
  let double_val = @core.any(3.14)
  let double_result : Double = @core.identity(double_val)
  assert_eq(double_result, 3.14)
  let str_val = @core.any("hello")
  let str_result : String = @core.identity(str_val)
  assert_eq(str_result, "hello")
  let bool_val = @core.any(true)
  let bool_result : Bool = @core.identity(bool_val)
  assert_eq(bool_result, true)
}

///|
test "identity_option" {
  // Some cases
  let some_str : String? = @core.any("hello") |> @core.identity_option()
  assert_eq(some_str, Some("hello"))
  let some_int : Int32? = @core.any(42) |> @core.identity_option()
  assert_eq(some_int, Some(42))

  // None cases
  let none_str : String? = @core.undefined() |> @core.identity_option()
  assert_eq(none_str, None)
  let none_int : Int32? = @core.null() |> @core.identity_option()
  assert_eq(none_int, None)
}

///|
test "identity_option with Show types" {
  let num_val = @core.any(42)
  let num_opt : Int32? = @core.identity_option(num_val)
  assert_eq(num_opt, Some(42))
  let str_val = @core.any("hello")
  let str_opt : String? = @core.identity_option(str_val)
  assert_eq(str_opt, Some("hello"))

  // Test with null - should not cause infinite loop
  let null_val = @core.null()
  let null_opt : String? = @core.identity_option(null_val)
  assert_eq(null_opt, None)

  // Test with undefined - should not cause infinite loop
  let undef_val = @global.undefined()
  let undef_opt : String? = @core.identity_option(undef_val)
  assert_eq(undef_opt, None)
}

///|
test "Conditional property setting with Option" {
  let obj = @core.new_object()

  // Set with Some value
  match Some("value1") {
    Some(v) => obj._set("key1", v |> @core.any)
    None => ()
  }
  assert_eq(@core.identity(obj._get("key1")), "value1")

  // Set with None should not add property
  let v : Int32? = None
  match v {
    Some(val) => obj._set("key2", val |> @core.any)
    None => ()
  }
  assert_true(@core.is_undefined(obj._get("key2")))

  // Set with undefined value - check before setting
  match Some(@core.undefined()) {
    Some(val) if !@core.is_undefined(val) => obj._set("key3", val |> @core.any)
    _ => ()
  }
  assert_true(@core.is_undefined(obj._get("key3")))
}

///| instanceof_ tests

///|
test "instanceof_" {
  let arr = @core.any(([1, 2, 3] : FixedArray[Int32]))
  let array_class = @global.global_this()._get("Array")
  assert_true(@core.instanceof_(arr, array_class))
  let obj = @core.new_object()
  let object_class = @global.global_this()._get("Object")
  assert_true(@core.instanceof_(obj, object_class))
}

///| Object.defineProperty tests

///|
test "Object::defineProperty with value" {
  let obj = @core.new_object()
  @object.Object::defineProperty(
    obj,
    "name",
    value="Alice" |> @core.any,
    writable=true,
  )
  |> ignore
  assert_eq(@core.identity(obj._get("name")), "Alice")
  // Should be writable
  obj._set("name", "Bob" |> @core.any)
  assert_eq(@core.identity(obj._get("name")), "Bob")
}

///|
test "Object::defineProperty with non-writable" {
  let obj = @core.new_object()
  @object.Object::defineProperty(
    obj,
    "id",
    value=123 |> @core.any,
    writable=false,
    configurable=true,
  )
  |> ignore
  assert_eq(@core.identity(obj._get("id")), 123)
  // Attempting to write won't work in strict mode, but in non-strict mode it's silently ignored
  obj._set("id", 456 |> @core.any)
  // Value should still be 123 (write ignored)
  assert_eq(@core.identity(obj._get("id")), 123)
}

///|
test "Object::defineProperty with getter/setter" {
  let obj = @core.new_object()
  let storage : Ref[Int32] = { val: 0, }
  @object.Object::defineProperty(
    obj,
    "value",
    get=fn() { storage.val |> @core.any },
    set=fn(v) { storage.val = @core.identity(v) },
    enumerable=true,
    configurable=true,
  )
  |> ignore
  // Test getter
  assert_eq(@core.identity(obj._get("value")), 0)
  // Test setter
  obj._set("value", 42 |> @core.any)
  assert_eq(@core.identity(obj._get("value")), 42)
  assert_eq(storage.val, 42)
}

///|
test "Object::getOwnPropertyDescriptor" {
  let obj = @core.new_object()
  obj._set("name", "Alice" |> @core.any)
  let desc = @object.Object::getOwnPropertyDescriptor(obj, "name")
  assert_true(desc is Some(_))
  guard! desc is Some(d)
  assert_eq(@core.identity(d.value.unwrap()), "Alice")
  assert_eq(d.writable, Some(true))
  assert_eq(d.enumerable, Some(true))
  assert_eq(d.configurable, Some(true))
}

///|
test "Object::getOwnPropertyDescriptor returns None for non-existent" {
  let obj = @core.new_object()
  let desc = @object.Object::getOwnPropertyDescriptor(obj, "nonexistent")
  assert_true(desc is None)
}

///|
test "Object::getOwnPropertyNames" {
  let obj = @core.new_object()
  obj._set("a", 1 |> @core.any)
  obj._set("b", 2 |> @core.any)
  @object.Object::defineProperty(
    obj,
    "c",
    value=3 |> @core.any,
    enumerable=false,
  )
  |> ignore
  let names = @object.Object::getOwnPropertyNames(obj)
  // Should include non-enumerable property "c"
  assert_true(names.contains("a"))
  assert_true(names.contains("b"))
  assert_true(names.contains("c"))
}

///|
test "Object::getOwnPropertySymbols" {
  let obj = @core.new_object()
  let sym = @symbol.symbol("mySymbol") |> @core.identity
  obj._set(sym, "symbol value" |> @core.any)
  let symbols = @object.Object::getOwnPropertySymbols(obj)
  assert_eq(symbols.length(), 1)
}

///|
test "Object::defineProperties" {
  let obj = @core.new_object()
  let props = @core.new_object()
  let x_desc = @core.new_object()
  x_desc._set("value", 10 |> @core.any)
  x_desc._set("writable", true |> @core.any)
  props._set("x", x_desc |> @core.any)
  let y_desc = @core.new_object()
  y_desc._set("value", 20 |> @core.any)
  y_desc._set("writable", true |> @core.any)
  props._set("y", y_desc |> @core.any)
  @object.Object::defineProperties(obj, props) |> ignore
  assert_eq(@core.identity(obj._get("x")), 10)
  assert_eq(@core.identity(obj._get("y")), 20)
}

///| Object.groupBy tests

///|
test "Object::groupBy basic" {
  let items : Array[@core.Any] = [1, 2, 3, 4, 5].map(fn(x) { x |> @core.any })
  let result = @object.Object::groupBy(items, fn(item, _index) {
    let n : Int32 = item |> @core.identity
    if n % 2 == 0 {
      "even"
    } else {
      "odd"
    }
  })
  let odd : FixedArray[Int32] = result._get("odd").cast()
  let even : FixedArray[Int32] = result._get("even").cast()
  assert_eq(Array::from_fixed_array(odd), [1, 3, 5])
  assert_eq(Array::from_fixed_array(even), [2, 4])
}

///|
test "Object::groupBy with objects" {
  let inventory = @core.new_object()
  inventory._set("name", "apple" |> @core.any)
  inventory._set("type", "fruit" |> @core.any)
  let inventory2 = @core.new_object()
  inventory2._set("name", "beef" |> @core.any)
  inventory2._set("type", "meat" |> @core.any)
  let inventory3 = @core.new_object()
  inventory3._set("name", "banana" |> @core.any)
  inventory3._set("type", "fruit" |> @core.any)
  let items = [inventory, inventory2, inventory3]
  let result = @object.Object::groupBy(items, fn(item, _index) {
    item._get("type") |> @core.identity
  })
  let fruits : FixedArray[@core.Any] = result._get("fruit").cast()
  let meats : FixedArray[@core.Any] = result._get("meat").cast()
  assert_eq(fruits.length(), 2)
  assert_eq(meats.length(), 1)
}
