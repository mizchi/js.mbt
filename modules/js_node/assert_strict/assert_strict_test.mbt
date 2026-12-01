///|
test "ok - truthy value" {
  @assert_strict.ok(true)
  @assert_strict.ok(true, message="should be true")
}

///|
test "equal - strict equality" {
  @assert_strict.equal(@core.any(1), @core.any(1))
  @assert_strict.equal(@core.any("hello"), @core.any("hello"))
  @assert_strict.equal(@core.any(true), @core.any(true))
}

///|
test "notEqual - strict inequality" {
  @assert_strict.notEqual(@core.any(1), @core.any(2))
  @assert_strict.notEqual(@core.any("hello"), @core.any("world"))
  @assert_strict.notEqual(@core.any(1), @core.any("1")) // strict mode: 1 !== "1"
}

///|
test "deepEqual - deep strict equality" {
  let obj1 = @core.new_object()
  obj1["a"] = @core.any(1)
  obj1["b"] = @core.any(2)
  let obj2 = @core.new_object()
  obj2["a"] = @core.any(1)
  obj2["b"] = @core.any(2)
  @assert_strict.deepEqual(obj1, obj2)
}

///|
test "strictEqual - same as equal in strict mode" {
  @assert_strict.strictEqual(@core.any(42), @core.any(42))
  @assert_strict.strictEqual(@core.any("test"), @core.any("test"))
}

///|
test "deepStrictEqual - recursive strict equality" {
  let arr1 = [1, 2, 3]
  let arr2 = [1, 2, 3]
  @assert_strict.deepStrictEqual(@core.any(arr1), @core.any(arr2))
}

///|
test "throws - function throws error" {
  @assert_strict.throws(fn() { abort("error") })
}

///|
test "doesNotThrow - function does not throw" {
  @assert_strict.doesNotThrow(fn() { let _ = 1 + 1 })
}

///|
test "match - regex match" {
  @assert_strict.match_("hello world", "world")
  @assert_strict.match_("test123", "\\d+")
}

///|
test "doesNotMatch - regex does not match" {
  @assert_strict.doesNotMatch("hello", "\\d+")
  @assert_strict.doesNotMatch("abc", "xyz")
}

///|
test "ifError - null and undefined pass" {
  @assert_strict.ifError(@core.null())
  @assert_strict.ifError(@core.undefined())
}
