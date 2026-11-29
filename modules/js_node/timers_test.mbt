///|
/// Test setImmediate

///|
test "setImmediate returns Immediate object" {
  let immediate = @js_node.setImmediate(fn() { () })
  // Just verify it returns without error
  immediate.as_any() |> ignore
}

///|
test "clearImmediate works without error" {
  let immediate = @js_node.setImmediate(fn() { () })
  @js_node.clearImmediate(immediate)
}
