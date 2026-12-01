///| WebSocket API
/// https://developer.mozilla.org/ja/docs/Web/API/WebSocket
///
/// Provides bidirectional communication with server using WebSocket protocol

///|
pub(all) struct WebSocket {
  url : String
  readyState : Int32
  bufferedAmount : Int32
  extensions : String
  protocol : String
  mut binaryType : String
}

///|
pub fn WebSocket::as_any(self : WebSocket) -> @core.Any = "%identity"

///|
/// Cast to EventTarget for event handling
pub fn WebSocket::as_event_target(self : WebSocket) -> @event.EventTarget = "%identity"

///|
/// WebSocket ready states
#derive(Eq)
pub enum WebSocketReadyState {
  Connecting
  Open
  Closing
  Closed
}

///|
pub impl Show for WebSocketReadyState with fn output(self, logger) {
  logger.write_string(
    match self {
      Connecting => "Connecting"
      Open => "Open"
      Closing => "Closing"
      Closed => "Closed"
    },
  )
}

///|
/// Convert WebSocketReadyState to Int
pub fn WebSocketReadyState::to_int(self : WebSocketReadyState) -> Int32 {
  match self {
    Connecting => 0
    Open => 1
    Closing => 2
    Closed => 3
  }
}

///|
/// Create WebSocketReadyState from Int
pub fn WebSocketReadyState::from_int(value : Int32) -> WebSocketReadyState? {
  match value {
    0 => Some(Connecting)
    1 => Some(Open)
    2 => Some(Closing)
    3 => Some(Closed)
    _ => None
  }
}

///|
/// Create a new WebSocket
/// JS: new WebSocket(url, protocols?)
pub extern "js" fn WebSocket::WebSocket(
  url : String,
  protocols? : FixedArray[String],
) -> WebSocket =
  #|(url, protocols) => {
  #|  if (protocols !== undefined) {
  #|    return new WebSocket(url, protocols);
  #|  }
  #|  return new WebSocket(url);
  #|}

///|
/// Close the connection
/// JS: webSocket.close(code?, reason?)
pub fn WebSocket::close(self : Self, code? : Int32, reason? : String) -> Unit {
  match (code, reason) {
    (Some(c), Some(r)) =>
      self.as_any()._call("close", [@core.any(c), @core.any(r)]) |> ignore
    (Some(c), None) => self.as_any()._call("close", [@core.any(c)]) |> ignore
    (None, _) => self.as_any()._call("close", []) |> ignore
  }
}

///|
/// Send data
/// JS: webSocket.send(data)
pub extern "js" fn WebSocket::send_string(self : Self, data : String) -> Unit =
  #| (self, data) => self.send(data)

///|
/// Send binary data
/// JS: webSocket.send(data)
///
/// Takes a `Uint8Array` rather than a Node `Buffer` so this package stays
/// environment independent. A Node `Buffer` *is* a `Uint8Array`, so pass one
/// with `buffer.as_any().cast()`.
pub extern "js" fn WebSocket::send_uint8array(
  self : Self,
  data : @arraybuffer.Uint8Array,
) -> Unit =
  #| (self, data) => self.send(data)

///|
/// Send ArrayBuffer
/// JS: webSocket.send(data)
pub extern "js" fn WebSocket::send_arraybuffer(
  self : Self,
  data : @arraybuffer.ArrayBuffer,
) -> Unit =
  #| (self, data) => self.send(data)

///|
/// Send Blob
/// JS: webSocket.send(data)
pub extern "js" fn WebSocket::send_blob(self : Self, data : @blob.Blob) -> Unit =
  #| (self, data) => self.send(data)

///|
/// Set onopen event handler
/// JS: webSocket.onopen = handler
pub fn WebSocket::set_onopen(
  self : Self,
  handler : (@core.Any) -> Unit,
) -> Unit {
  self.as_any()["onopen"] = @core.any(@core.from_fn1(handler))
}

///|
/// Set onmessage event handler
/// JS: webSocket.onmessage = handler
pub fn WebSocket::set_onmessage(
  self : Self,
  handler : (@core.Any) -> Unit,
) -> Unit {
  self.as_any()["onmessage"] = @core.any(@core.from_fn1(handler))
}

///|
/// Set onerror event handler
/// JS: webSocket.onerror = handler
pub fn WebSocket::set_onerror(
  self : Self,
  handler : (@core.Any) -> Unit,
) -> Unit {
  self.as_any()["onerror"] = @core.any(@core.from_fn1(handler))
}

///|
/// Set onclose event handler
/// JS: webSocket.onclose = handler
pub fn WebSocket::set_onclose(
  self : Self,
  handler : (@core.Any) -> Unit,
) -> Unit {
  self.as_any()["onclose"] = @core.any(@core.from_fn1(handler))
}

///|
/// MessageEvent helper to get data
/// JS: event.data
pub fn get_message_data(event : @core.Any) -> String {
  event._get("data").cast()
}

///|
/// CloseEvent helper to get code
/// JS: event.code
pub fn get_close_code(event : @core.Any) -> Int32 {
  event._get("code").cast()
}

///|
/// CloseEvent helper to get reason
/// JS: event.reason
pub fn get_close_reason(event : @core.Any) -> String {
  event._get("reason").cast()
}

///|
/// CloseEvent helper to get wasClean
/// JS: event.wasClean
pub fn get_close_was_clean(event : @core.Any) -> Bool {
  event._get("wasClean").cast()
}
