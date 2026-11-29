///|
test "RegExp.test" {
  let re = @regexp.RegExp("^[a-z]+$", flags="igu")
  assert_true(re.test_("MoonBit"))
}

///|
test "RegExp.exec" {
  let re = @regexp.RegExp("^[a-z]+$", flags="igu")
  let matched = re.exec("MoonBit")
  guard! matched is Some(matched)
  assert_eq(matched.full, "MoonBit")
  assert_eq(matched.index, 0)
  assert_eq(matched.input, "MoonBit")
}

///|
test "RegExp.exec with named capture groups" {
  let re = @regexp.RegExp("(?<name>[a-z]+)", flags="igu")
  let matched = re.exec("MoonBit")
  guard! matched is Some(matched)
  assert_eq(matched.full, "MoonBit")
  assert_eq(matched.index, 0)
  assert_eq(matched.input, "MoonBit")
  assert_eq(matched.groups, Some({ "name": "MoonBit" }))
}

///|
test "RegExp properties" {
  let re = @regexp.RegExp("hello", flags="gim")
  assert_eq(re.source(), "hello")
  assert_eq(re.flags(), "gim")
  assert_true(re.global())
  assert_true(re.ignore_case())
  assert_true(re.multiline())
  assert_false(re.sticky())
  assert_false(re.unicode())
}

///|
test "RegExp.lastIndex" {
  let re = @regexp.RegExp("test", flags="g")
  assert_eq(re.lastIndex(), 0)
  re.set_last_index(5)
  assert_eq(re.lastIndex(), 5)
}

///|
test "RegExp.to_string" {
  let re = @regexp.RegExp("hello", flags="gi")
  assert_eq(re.to_string(), "/hello/gi")
}

///|
test "RegExp.match_" {
  let re = @regexp.RegExp("world")
  let result = re.match_("hello world")
  guard! result is Some(r)
  assert_eq(r.matches[0], "world")
  assert_eq(r.index, Some(6))
  assert_eq(r.input, Some("hello world"))
}

///|
test "RegExp.match_all" {
  let re = @regexp.RegExp("test\\d", flags="g")
  let results = re.matchAll("test1 test2 test3")
  assert_eq(results.length(), 3)
  assert_eq(results[0].matches[0], "test1")
  assert_eq(results[1].matches[0], "test2")
  assert_eq(results[2].matches[0], "test3")
}

///|
test "RegExp.replace" {
  let re = @regexp.RegExp("world")
  let result = re.replace("hello world", "MoonBit")
  assert_eq(result, "hello MoonBit")
}

///|
test "RegExp.replace_all" {
  let re = @regexp.RegExp("test", flags="g")
  let result = re.replace_all("test test test", "demo")
  assert_eq(result, "demo demo demo")
}

///|
test "RegExp.search" {
  let re = @regexp.RegExp("world")
  let index = re.search("hello world")
  assert_eq(index, 6)
}

///|
test "RegExp.split" {
  let re = @regexp.RegExp("\\d")
  let parts = re.split("a1b2c3d")
  assert_eq(parts.length(), 4)
  assert_eq(parts[0], "a")
  assert_eq(parts[1], "b")
  assert_eq(parts[2], "c")
  assert_eq(parts[3], "d")
}

///|
test "RegExp.split with limit" {
  let re = @regexp.RegExp("\\d")
  let parts = re.split("a1b2c3d", limit=2)
  assert_eq(parts.length(), 2)
  assert_eq(parts[0], "a")
  assert_eq(parts[1], "b")
}

///|
test "RegExp.replace_fn" {
  let re = @regexp.RegExp("(\\w+)", flags="g")
  let result = re.replace_fn("hello world", fn(
    matched,
    _groups,
    _offset,
    _input,
  ) {
    "[" + matched + "]"
  })
  assert_eq(result, "[hello] [world]")
}

///|
test "RegExp.replace_all_fn" {
  let re = @regexp.RegExp("(\\d+)", flags="g")
  let result = re.replace_all_fn("test1 test2 test3", fn(
    _matched,
    _groups,
    _offset,
    _input,
  ) {
    "X"
  })
  assert_eq(result, "testX testX testX")
}

///|
test "RegExp.dotAll flag" {
  // Without dotAll flag, . doesn't match newlines
  let re_without = @regexp.RegExp("a.b")
  assert_false(re_without.dotAll())
  assert_false(re_without.test_("a\nb"))

  // With dotAll flag (s), . matches newlines
  let re_with = @regexp.RegExp("a.b", flags="s")
  assert_true(re_with.dotAll())
  assert_true(re_with.test_("a\nb"))
}

///|
test "RegExp.hasIndices flag" {
  // Without hasIndices flag
  let re_without = @regexp.RegExp("test")
  assert_false(re_without.hasIndices())

  // With hasIndices flag (d)
  let re_with = @regexp.RegExp("test", flags="d")
  assert_true(re_with.hasIndices())
}

///|
test "RegExp.exec returns None when no match" {
  let re = @regexp.RegExp("^[a-z]+$")
  let result = re.exec("123")
  inspect(result is None, content="true")
}

///|
test "RegExp.exec with basic pattern" {
  let re = @regexp.RegExp("(\\d+)-(\\w+)")
  let result = re.exec("test 123-abc here")
  guard! result is Some(matched)
  assert_eq(matched.full, "123-abc")
  assert_eq(matched.index, 5)
  assert_eq(matched.input, "test 123-abc here")
}

///|
test "RegExp.match_ returns None when no match" {
  let re = @regexp.RegExp("xyz")
  let result = re.match_("hello world")
  inspect(result is None, content="true")
}
