///|
/// Response body async reading tests

///|
async test "Response: read body as text" {
  let response = @http.Response(body="Hello, async world!")

  // Read body as text
  let text_result : @core.Any = response.as_any()._call("text", [])
  let text_promise : @core.Promise[String] = text_result.cast()
  let text = text_promise.wait()
  assert_eq(text, "Hello, async world!")
}

///|
async test "Response: read body as JSON" {
  let json_str = "{\"name\":\"test\",\"value\":42}"
  let response = @http.Response(body=json_str)

  // Read body as JSON
  let json_result : @core.Any = response.as_any()._call("json", [])
  let json_promise : @core.Promise[@core.Any] = json_result.cast()
  let json_obj = json_promise.wait()
  let name : String = @core.identity(json_obj._get("name"))
  let value : Int32 = @core.identity(json_obj._get("value"))
  assert_eq(name, "test")
  assert_eq(value, 42)
}

///|
async test "Response: read body stream chunk by chunk" {
  let response = @http.Response(body="chunk1chunk2chunk3")
  let body = response.body()
  match body {
    Some(stream) => {
      let reader = stream.get_reader()
      defer reader.release_lock()
      let chunks : Array[String] = []

      // Read all chunks
      let mut done = false
      while !done {
        let result : @core.Any = reader.as_any()._call("read", [])
        let promise : @core.Promise[@core.Any] = result.cast()
        let data = promise.wait()
        done = @core.identity(data._get("done"))
        if !done {
          // Decode Uint8Array to string using TextDecoder from @encoding
          let value : @arraybuffer.Uint8Array = data._get("value").cast()
          let decoder = @encoding.TextDecoder()
          let text = decoder.decode(value)
          chunks.push(text)
        }
      }

      // Verify we got content
      assert_true(chunks.length() > 0)
    }
    None => fail("Response should have a body")
  }
}

///|
async test "Response: clone and read both bodies" {
  let response = @http.Response(body="original content")
  let cloned = response.clone()

  // Read original
  let text1_result : @core.Any = response.as_any()._call("text", [])
  let text1_promise : @core.Promise[String] = text1_result.cast()
  let text1 = text1_promise.wait()

  // Read cloned
  let text2_result : @core.Any = cloned.as_any()._call("text", [])
  let text2_promise : @core.Promise[String] = text2_result.cast()
  let text2 = text2_promise.wait()
  assert_eq(text1, "original content")
  assert_eq(text2, "original content")
}

///|
async test "Response: read body multiple times fails after first read" {
  let response = @http.Response(body="single read")

  // First read succeeds
  let text1_result : @core.Any = response.as_any()._call("text", [])
  let text1_promise : @core.Promise[String] = text1_result.cast()
  let text1 = text1_promise.wait()
  assert_eq(text1, "single read")

  // Second read should fail (body already consumed)
  // We can verify this by checking bodyUsed property
  let body_used : Bool = response.as_any()["bodyUsed"].cast()
  assert_eq(body_used, true)
}

///|
async test "Response: read large body in chunks" {
  // Create a larger response
  let mut large_content = ""
  let mut i = 0
  while i < 100 {
    large_content = large_content + "data\{i},"
    i = i + 1
  }
  let response = @http.Response(body=large_content)
  let text_result : @core.Any = response.as_any()._call("text", [])
  let text_promise : @core.Promise[String] = text_result.cast()
  let text = text_promise.wait()
  assert_eq(text, large_content)
  assert_true(text.length() > 500)
}

///|
async test "Response: body stream with defer cleanup" {
  let response = @http.Response(body="test cleanup")
  let body = response.body()
  match body {
    Some(stream) => {
      let reader = stream.get_reader()
      defer reader.release_lock()

      // Verify stream is locked
      assert_eq(stream.locked(), true)

      // Read one chunk
      let result : @core.Any = reader.as_any()._call("read", [])
      let promise : @core.Promise[@core.Any] = result.cast()
      let _data = promise.wait()

      // defer will automatically call release_lock
    }
    None => fail("Response should have a body")
  }
}

///|
async test "Response: arrayBuffer method" {
  let response = @http.Response(body="buffer test")
  let buffer_result : @core.Any = response.as_any()._call("arrayBuffer", [])
  let buffer_promise : @core.Promise[@core.Any] = buffer_result.cast()
  let buffer = buffer_promise.wait()

  // Verify we got an ArrayBuffer
  let buffer_type = @core.typeof_(buffer)
  assert_eq(buffer_type, "object")

  // Get byte length
  let byte_length : Int32 = @core.identity(buffer._get("byteLength"))
  assert_true(byte_length > 0)
}

///|
async test "Response: blob method" {
  let response = @http.Response(body="blob content")
  let blob_result : @core.Any = response.as_any()._call("blob", [])
  let blob_promise : @core.Promise[@core.Any] = blob_result.cast()
  let blob = blob_promise.wait()

  // Verify we got a Blob
  let blob_type = @core.typeof_(blob)
  assert_eq(blob_type, "object")

  // Get blob size
  let size : Int32 = @core.identity(blob._get("size"))
  assert_true(size > 0)
}

///|
async test "Response: new_with_body carries a binary body" {
  // "Hello" as raw bytes — unrepresentable through Response::new's String body.
  let bytes = @arraybuffer.Uint8Array::from_array([72, 101, 108, 108, 111])
  let response = @http.Response::from_body_init(body=bytes.as_any(), status=201)
  assert_eq(response.status, 201)
  let text = response.text()
  assert_eq(text, "Hello")
}

///|
async test "Response: new_with_body dispatches status/headers like new" {
  let bytes = @arraybuffer.Uint8Array::from_array([104, 105])
  let headers : @core.Any = @core.from_entries([
    ("Content-Type", @core.identity("image/jpeg")),
  ])
  let response = @http.Response::from_body_init(
    body=bytes.as_any(),
    status=200,
    statusText="OK",
    headers~,
  )
  assert_eq(response.status, 200)
  let ct : String = @core.identity(
    response
    .as_any()
    ._get("headers")
    ._call("get", [@core.identity("Content-Type")]),
  )
  assert_eq(ct, "image/jpeg")
}

///|
async test "Response: new_with_body without a body" {
  let response = @http.Response::from_body_init(status=204)
  assert_eq(response.status, 204)
}
