///|
/// Test process.nextTick

///|
test "nextTick works without error" {
  @process.nextTick(fn() { () })
}
