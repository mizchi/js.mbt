///|
#skip("navigator not available in JSDOM")
test "navigator global function returns Navigator" {
  let nav = @navigator.navigator()
  assert_eq(@core.typeof_(nav.as_any()), "object")
}

///|
#skip("navigator not available in JSDOM")
test "Navigator::userAgent returns string" {
  let nav = @navigator.navigator()
  let ua = nav.userAgent
  assert_true(ua.length() > 0)
}

///|
#skip("navigator not available in JSDOM")
test "Navigator::onLine returns boolean" {
  let nav = @navigator.navigator()
  let _ = nav.onLine
  // Just verify it doesn't throw
  assert_true(true)
}

///|
#skip("navigator not available in JSDOM")
test "Navigator::language returns string" {
  let nav = @navigator.navigator()
  let lang = nav.language
  assert_true(lang.length() > 0)
}

///|
#skip("navigator not available in JSDOM")
test "Navigator::languages returns array" {
  let nav = @navigator.navigator()
  let langs = nav.languages
  assert_true(langs.length() >= 0)
}

///|
#skip("navigator not available in JSDOM")
test "Navigator::platform returns string" {
  let nav = @navigator.navigator()
  let platform = nav.platform
  assert_true(platform.length() >= 0)
}

///|
#skip("navigator not available in JSDOM")
test "Navigator::hardwareConcurrency returns positive number" {
  let nav = @navigator.navigator()
  let cores = nav.hardwareConcurrency
  assert_true(cores > 0)
}

///|
#skip("navigator not available in JSDOM")
test "Navigator::cookieEnabled returns boolean" {
  let nav = @navigator.navigator()
  let _ = nav.cookieEnabled
  // Just verify it doesn't throw
  assert_true(true)
}
