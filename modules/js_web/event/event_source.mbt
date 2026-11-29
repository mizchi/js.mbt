///| EventSource API
/// https://developer.mozilla.org/ja/docs/Web/API/EventSource
///
/// Interface for receiving Server-Sent Events (SSE)

///|
pub(all) struct EventSource {
  url : String
  readyState : Int32
  withCredentials : Bool
}

///|
pub fn EventSource::as_any(self : EventSource) -> @core.Any = "%identity"

///|
/// Cast to EventTarget for event handling
pub fn EventSource::as_event_target(self : EventSource) -> EventTarget = "%identity"

///|
/// EventSource ready state: CONNECTING
pub fn event_source_connecting() -> Int32 {
  0
}

///|
/// EventSource ready state: OPEN
pub fn event_source_open() -> Int32 {
  1
}

///|
/// EventSource ready state: CLOSED
pub fn event_source_closed() -> Int32 {
  2
}

///|
/// Create a new EventSource
/// JS: new EventSource(url, options?)
pub extern "js" fn EventSource::EventSource(
  url : String,
  withCredentials? : Bool,
) -> EventSource =
  #|(url, withCredentials) => {
  #|  if (withCredentials !== undefined) {
  #|    return new EventSource(url, { withCredentials });
  #|  }
  #|  return new EventSource(url);
  #|}

///|
/// Close the connection
/// JS: eventSource.close()
pub extern "js" fn EventSource::close(self : Self) -> Unit =
  #| (self) => self.close()

///|
/// Set onopen event handler
/// JS: eventSource.onopen = handler
pub fn EventSource::set_onopen(
  self : Self,
  handler : (@core.Any) -> Unit,
) -> Unit {
  self.as_any()["onopen"] = @core.any(@core.from_fn1(handler))
}

///|
/// Set onmessage event handler
/// JS: eventSource.onmessage = handler
pub fn EventSource::set_onmessage(
  self : Self,
  handler : (@core.Any) -> Unit,
) -> Unit {
  self.as_any()["onmessage"] = @core.any(@core.from_fn1(handler))
}

///|
/// Set onerror event handler
/// JS: eventSource.onerror = handler
pub fn EventSource::set_onerror(
  self : Self,
  handler : (@core.Any) -> Unit,
) -> Unit {
  self.as_any()["onerror"] = @core.any(@core.from_fn1(handler))
}

///|
/// MessageEvent helper to get data
/// JS: event.data
pub fn get_event_data(event : @core.Any) -> String {
  let e : @core.Any = event |> @core.any
  e["data"].cast()
}

///|
/// MessageEvent helper to get lastEventId
/// JS: event.lastEventId
pub fn get_last_event_id(event : @core.Any) -> String {
  let e : @core.Any = event |> @core.any
  e["lastEventId"].cast()
}

///|
/// MessageEvent helper to get origin
/// JS: event.origin
pub fn get_event_origin(event : @core.Any) -> String {
  let e : @core.Any = event |> @core.any
  e["origin"].cast()
}
