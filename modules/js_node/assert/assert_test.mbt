///|
/// Tests for node:assert module
test "ok with truthy value" {
  @assert.ok(true)
  @assert.ok(true, message="should pass")
}

///|
test "equal checks equality" {
  let obj1 = @core.any(42)
  let obj2 = @core.any(42)
  @assert.equal(obj1, obj2)
}

///|
test "notEqual checks inequality" {
  let obj1 = @core.any(42)
  let obj2 = @core.any(43)
  @assert.notEqual(obj1, obj2)
}

///|
test "deepEqual checks deep equality" {
  let obj1 = @core.new_object()
  obj1["a"] = @core.any(1)
  obj1["b"] = @core.any(2)
  let obj2 = @core.new_object()
  obj2["a"] = @core.any(1)
  obj2["b"] = @core.any(2)
  @assert.deepEqual(obj1, obj2)
}

///|
test "notDeepEqual checks deep inequality" {
  let obj1 = @core.new_object()
  obj1["a"] = @core.any(1)
  obj1["b"] = @core.any(2)
  let obj2 = @core.new_object()
  obj2["a"] = @core.any(1)
  obj2["b"] = @core.any(3)
  @assert.notDeepEqual(obj1, obj2)
}

///|
test "strictEqual checks strict equality" {
  let obj1 = @core.any("hello")
  let obj2 = @core.any("hello")
  @assert.strictEqual(obj1, obj2)
}

///|
test "notStrictEqual checks strict inequality" {
  let obj1 = @core.any(42)
  let obj2 = @core.any("42")
  @assert.notStrictEqual(obj1, obj2)
}

///|
test "throws checks if function throws" {
  @assert.throws(fn() {
    @core.throw_(@core.any("Expected error"))
    ()
  })
}

///|
test "doesNotThrow checks if function does not throw" {
  @assert.doesNotThrow(fn() { () })
}

///|
test "match_ checks regex match" {
  @assert.match_("hello world", "hello", message="should match")
  @assert.match_("test123", "\\d+")
}

///|
test "doesNotMatch checks regex does not match" {
  @assert.doesNotMatch("hello", "\\d+")
}
