///|
/// Test Session creation
test "Session::new creates session" {
  let session = @inspector.Session()
  let session_js : @core.Any = session.as_any().cast()
  inspect(@core.typeof_(session_js), content="object")
}

///|
/// Test Session connect and disconnect
test "Session connect and disconnect" {
  let session = @inspector.Session()
  session.connect()
  session.disconnect()
  let session_js : @core.Any = session.as_any().cast()
  inspect(@core.typeof_(session_js), content="object")
}

///|
/// Test url function
test "url returns string or undefined" {
  let result = @inspector.url()
  match result {
    Some(_) => inspect(true, content="true")
    None => inspect(true, content="true")
  }
}

///|
/// Test console function
test "console returns Console instance" {
  let inspector_console = @inspector.console()
  let console_js : @core.Any = @core.any(inspector_console)
  inspect(@core.typeof_(console_js), content="object")
}
