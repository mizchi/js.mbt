///|
/// Test runInThisContext
test "runInThisContext basic execution" {
  let result = @vm.runInThisContext("1 + 1")
  inspect(result, content="2")
}

///|
/// Test runInThisContext with variable
test "runInThisContext with global variable" {
  let result = @vm.runInThisContext("typeof globalThis")
  inspect(result, content="object")
}

///|
/// Test runInNewContext
test "runInNewContext basic execution" {
  let result = @vm.runInNewContext("1 + 1")
  inspect(result, content="2")
}

///|
/// Test runInNewContext with context object
test "runInNewContext with context" {
  let context = @core.from_entries([("x", @core.any(42))]).cast()
  let result = @vm.runInNewContext("x * 2", contextObject=context)
  inspect(result, content="84")
}

///|
/// Test createContext
test "createContext creates context" {
  let context = @vm.createContext()
  inspect(context |> @core.typeof_, content="object")
}

///|
/// Test createContext with object
test "createContext with initial object" {
  let obj = @core.from_entries([("foo", @core.any("bar"))]).cast()
  let context = @vm.createContext(contextObject=obj)
  inspect(context |> @core.typeof_, content="object")
}

///|
/// Test isContext
test "isContext on regular object" {
  let obj = @core.from_entries([("foo", @core.any("bar"))]).cast()
  let result = @vm.isContext(obj)
  inspect(result, content="false")
}

///|
/// Test isContext on contextified object
test "isContext on contextified object" {
  let context = @vm.createContext()
  let result = @vm.isContext(context)
  inspect(result, content="true")
}

///|
/// Test runInContext
test "runInContext basic execution" {
  let context = @vm.createContext(
    contextObject=@core.from_entries([("x", @core.any(10))]).cast(),
  )
  let result = @vm.runInContext("x * 3", context)
  inspect(result, content="30")
}

///|
/// Test Script class creation
test "Script creation" {
  let script = @vm.Script("1 + 1")
  inspect(script |> @core.any |> @core.typeof_, content="object")
}

///|
/// Test Script::runInThisContext
test "Script runInThisContext" {
  let script = @vm.Script("2 + 3")
  let result = script.runInThisContext()
  inspect(result, content="5")
}

///|
/// Test Script::runInNewContext
test "Script runInNewContext" {
  let script = @vm.Script("a + b")
  let context = @core.from_entries([("a", @core.any(10)), ("b", @core.any(20))]).cast()
  let result = script.runInNewContext(contextObject=context)
  inspect(result, content="30")
}

///|
/// Test Script::runInContext
test "Script runInContext" {
  let script = @vm.Script("x * y")
  let context = @vm.createContext(
    contextObject=@core.from_entries([("x", @core.any(5)), ("y", @core.any(6))]).cast(),
  )
  let result = script.runInContext(context)
  inspect(result, content="30")
}

///|
/// Test Script can be reused
test "Script reuse" {
  let script = @vm.Script("value * 2")
  let ctx1 = @vm.createContext(
    contextObject=@core.from_entries([("value", @core.any(5))]).cast(),
  )
  let ctx2 = @vm.createContext(
    contextObject=@core.from_entries([("value", @core.any(10))]).cast(),
  )
  let result1 = script.runInContext(ctx1)
  let result2 = script.runInContext(ctx2)
  inspect(result1, content="10")
  inspect(result2, content="20")
}

///|
/// Test compileFunction
test "compileFunction basic" {
  let func = @vm.compileFunction("return a + b;", params=["a", "b"])
  inspect(func |> @core.typeof_, content="function")
}

///|
/// Test compileFunction execution
test "compileFunction execution" {
  let func = @vm.compileFunction("return x * 2;", params=["x"])
  let result = func._invoke([5 |> @core.any])
  inspect(result, content="10")
}

///|
/// Test Script sourceMapURL
test "Script sourceMapURL" {
  let script = @vm.Script("1 + 1")
  let url = script.sourceMapURL()
  debug_inspect(url, content="None")
}

///|
/// Test Script cachedDataRejected
test "Script cachedDataRejected" {
  let script = @vm.Script("1 + 1")
  let rejected = script.cachedDataRejected()
  debug_inspect(rejected, content="None")
}
