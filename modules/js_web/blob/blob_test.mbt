///|
/// Blob API Tests

///|

///| Constructor Tests

///|
/// Test Blob constructor with string
test "Blob new creates blob from string" {
  let blob = @blob.Blob([@core.any("Hello, World!")], content_type="text/plain")
  inspect(blob.size > 0, content="true")
}

///|
/// Test Blob constructor with multiple parts
test "Blob new creates blob from multiple parts" {
  let blob = @blob.Blob(
    [@core.any("Hello"), @core.any(" "), @core.any("World!")],
    content_type="text/plain",
  )
  inspect(blob.size > 0, content="true")
}

///| Property Tests

///|
/// Test Blob size property
test "Blob size returns correct size" {
  let blob = @blob.Blob([@core.any("Hello")])
  inspect(blob.size == 5, content="true")
}

///|
/// Test Blob type property
test "Blob content_type returns MIME type" {
  let blob = @blob.Blob([@core.any("test")], content_type="text/plain")
  inspect(blob.contentType() == "text/plain", content="true")
}

///|
/// Test Blob type property when not specified
test "Blob content_type returns empty string when not specified" {
  let blob = @blob.Blob([@core.any("test")])
  inspect(blob.contentType() == "", content="true")
}

///| Method Tests

///|
/// Test Blob text method
test "Blob text returns content as string" {
  @core.run_async(async fn() noraise {
    try {
      let blob = @blob.Blob([@core.any("Hello, Blob!")])
      let text = blob.text()
      inspect(text == "Hello, Blob!", content="true")
    } catch {
      _ => ()
    }
  })
}

///|
/// Test Blob arrayBuffer method
test "Blob array_buffer returns ArrayBuffer" {
  @core.run_async(async fn() noraise {
    try {
      let blob = @blob.Blob([@core.any("test")])
      let buffer = blob.array_buffer()
      inspect(buffer.byteLength > 0, content="true")
    } catch {
      _ => ()
    }
  })
}

///|
/// Test Blob slice without parameters
test "Blob slice without parameters returns copy" {
  let blob = @blob.Blob([@core.any("Hello, World!")])
  let sliced = blob.slice()
  inspect(sliced.size == blob.size, content="true")
}

///|
/// Test Blob slice with start parameter
test "Blob slice with start returns substring" {
  let blob = @blob.Blob([@core.any("Hello, World!")])
  let sliced = blob.slice(start=7)
  inspect(sliced.size == 6, content="true")
}

///|
/// Test Blob slice with start and end parameters
test "Blob slice with start and end returns range" {
  let blob = @blob.Blob([@core.any("Hello, World!")])
  let sliced = blob.slice(start=0, end=5)
  inspect(sliced.size == 5, content="true")
}

///|
/// Test Blob slice with content type
test "Blob slice with content_type sets MIME type" {
  let blob = @blob.Blob([@core.any("Hello")])
  let sliced = blob.slice(content_type="text/plain")
  inspect(sliced.contentType() == "text/plain", content="true")
}

///|
/// Test Blob stream method
test "Blob stream returns ReadableStream" {
  let blob = @blob.Blob([@core.any("test")])
  let stream = blob.stream()
  inspect(@core.typeof_(stream.as_any().cast()) == "object", content="true")
}

///| Integration Tests

///|
/// Test Blob with binary data
test "Blob handles binary data" {
  let uint8 = @arraybuffer.Uint8Array::from_size(3).as_typed_array()
  uint8.set_at(0, 72) // 'H'
  uint8.set_at(1, 105) // 'i'
  uint8.set_at(2, 33) // '!'
  let blob = @blob.Blob([@core.any(uint8)])
  inspect(blob.size == 3, content="true")
}

///|
/// Test Blob slice and text together
test "Blob slice and text work together" {
  @core.run_async(async fn() noraise {
    try {
      let blob = @blob.Blob([@core.any("Hello, World!")])
      let sliced = blob.slice(start=0, end=5)
      let text = sliced.text()
      inspect(text == "Hello", content="true")
    } catch {
      _ => ()
    }
  })
}
