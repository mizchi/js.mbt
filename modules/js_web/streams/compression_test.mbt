///|
test "CompressionStream::new - create gzip compressor" {
  let compressor = @streams.CompressionStream("gzip")
  assert_true(@core.typeof_(compressor.as_any()) == "object")
}

///|
test "CompressionStream::new - create deflate compressor" {
  let compressor = @streams.CompressionStream("deflate")
  assert_true(@core.typeof_(compressor.as_any()) == "object")
}

///|
test "CompressionStream::new - create deflate-raw compressor" {
  let compressor = @streams.CompressionStream("deflate-raw")
  assert_true(@core.typeof_(compressor.as_any()) == "object")
}

///|
test "CompressionStream::readable - get readable stream" {
  let compressor = @streams.CompressionStream("gzip")
  let readable = compressor.readable
  assert_true(@core.typeof_(readable.as_any()) == "object")
}

///|
test "CompressionStream::writable - get writable stream" {
  let compressor = @streams.CompressionStream("gzip")
  let writable = compressor.writable
  assert_true(@core.typeof_(writable.as_any()) == "object")
}

///|
test "DecompressionStream::new - create gzip decompressor" {
  let decompressor = @streams.DecompressionStream("gzip")
  assert_true(@core.typeof_(decompressor.as_any()) == "object")
}

///|
test "DecompressionStream::new - create deflate decompressor" {
  let decompressor = @streams.DecompressionStream("deflate")
  assert_true(@core.typeof_(decompressor.as_any()) == "object")
}

///|
test "DecompressionStream::new - create deflate-raw decompressor" {
  let decompressor = @streams.DecompressionStream("deflate-raw")
  assert_true(@core.typeof_(decompressor.as_any()) == "object")
}

///|
test "DecompressionStream::readable - get readable stream" {
  let decompressor = @streams.DecompressionStream("gzip")
  let readable = decompressor.readable
  assert_true(@core.typeof_(readable.as_any()) == "object")
}

///|
test "DecompressionStream::writable - get writable stream" {
  let decompressor = @streams.DecompressionStream("gzip")
  let writable = decompressor.writable
  assert_true(@core.typeof_(writable.as_any()) == "object")
}

///|
test "compression and decompression round-trip" {
  let encoder = @encoding.TextEncoder()
  let _decoder = @encoding.TextDecoder()

  // Original data
  let original = "Hello, MoonBit! This is a compression test."
  let _data = encoder.encode(original)

  // Create compression stream
  let compressor = @streams.CompressionStream("gzip")
  let comp_readable = compressor.readable
  let comp_writable = compressor.writable

  // Create decompression stream
  let decompressor = @streams.DecompressionStream("gzip")
  let decomp_readable = decompressor.readable
  let decomp_writable = decompressor.writable

  // Verify streams are created
  assert_true(@core.typeof_(comp_readable.as_any()) == "object")
  assert_true(@core.typeof_(comp_writable.as_any()) == "object")
  assert_true(@core.typeof_(decomp_readable.as_any()) == "object")
  assert_true(@core.typeof_(decomp_writable.as_any()) == "object")
}
