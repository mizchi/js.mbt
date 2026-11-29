///|
/// Test EventSource

///|
test "event_source_connecting returns 0" {
  assert_eq(@event.event_source_connecting(), 0)
}

///|
test "event_source_open returns 1" {
  assert_eq(@event.event_source_open(), 1)
}

///|
test "event_source_closed returns 2" {
  assert_eq(@event.event_source_closed(), 2)
}

///|
test "EventSource constructor exists" {
  // Note: Creating EventSource requires a valid SSE endpoint
  // Just verify the type and methods exist at compile time
  let _ : (@event.EventSource) -> Unit = fn(es) { es.close() }
  ()
}

///|
test "get_event_data extracts data from event" {
  let event : @core.Any = @core.from_entries([("data", @core.any("test data"))]).cast()
  assert_eq(@event.get_event_data(event), "test data")
}

///|
test "get_last_event_id extracts lastEventId from event" {
  let event : @core.Any = @core.from_entries([("lastEventId", @core.any("123"))]).cast()
  assert_eq(@event.get_last_event_id(event), "123")
}

///|
test "get_event_origin extracts origin from event" {
  let event : @core.Any = @core.from_entries([
    ("origin", @core.any("https://example.com")),
  ]).cast()
  assert_eq(@event.get_event_origin(event), "https://example.com")
}
