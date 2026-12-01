///|
test "JsBigInt::from_int" {
  let big = @bigint.JsBigInt::from_int(42)
  assert_eq(@core.typeof_(big |> @core.any), "bigint")
  assert_eq(big.to_string(), "42")
}

///|
test "JsBigInt::from_string" {
  let big = @bigint.JsBigInt::from_string("123456789012345678901234567890")
  assert_eq(@core.typeof_(big |> @core.any), "bigint")
  assert_eq(big.to_string(), "123456789012345678901234567890")
}

///|
test "JsBigInt::add" {
  let a = @bigint.JsBigInt::from_int(100)
  let b = @bigint.JsBigInt::from_int(200)
  let result = @bigint.JsBigInt::add(a, b)
  assert_eq(result.to_string(), "300")
}

///|
test "JsBigInt::sub" {
  let a = @bigint.JsBigInt::from_int(500)
  let b = @bigint.JsBigInt::from_int(300)
  let result = @bigint.JsBigInt::sub(a, b)
  assert_eq(result.to_string(), "200")
}

///|
test "JsBigInt::mul" {
  let a = @bigint.JsBigInt::from_int(123)
  let b = @bigint.JsBigInt::from_int(456)
  let result = @bigint.JsBigInt::mul(a, b)
  assert_eq(result.to_string(), "56088")
}

///|
test "JsBigInt::div" {
  let a = @bigint.JsBigInt::from_int(100)
  let b = @bigint.JsBigInt::from_int(3)
  let result = @bigint.JsBigInt::div(a, b)
  assert_eq(result.to_string(), "33")
}

///|
test "JsBigInt::mod" {
  let a = @bigint.JsBigInt::from_int(100)
  let b = @bigint.JsBigInt::from_int(3)
  let result = @bigint.JsBigInt::mod(a, b)
  assert_eq(result.to_string(), "1")
}

///|
test "JsBigInt::pow" {
  let a = @bigint.JsBigInt::from_int(2)
  let b = @bigint.JsBigInt::from_int(10)
  let result = @bigint.JsBigInt::pow(a, b)
  assert_eq(result.to_string(), "1024")
}

///|
test "JsBigInt::neg" {
  let a = @bigint.JsBigInt::from_int(42)
  let result = @bigint.JsBigInt::neg(a)
  assert_eq(result.to_string(), "-42")
}

///|
test "JsBigInt::bitand" {
  let a = @bigint.JsBigInt::from_int(12) // 1100
  let b = @bigint.JsBigInt::from_int(10) // 1010
  let result = @bigint.JsBigInt::bitand(a, b)
  assert_eq(result.to_string(), "8") // 1000
}

///|
test "JsBigInt::bitor" {
  let a = @bigint.JsBigInt::from_int(12) // 1100
  let b = @bigint.JsBigInt::from_int(10) // 1010
  let result = @bigint.JsBigInt::bitor(a, b)
  assert_eq(result.to_string(), "14") // 1110
}

///|
test "JsBigInt::bitxor" {
  let a = @bigint.JsBigInt::from_int(12) // 1100
  let b = @bigint.JsBigInt::from_int(10) // 1010
  let result = @bigint.JsBigInt::bitxor(a, b)
  assert_eq(result.to_string(), "6") // 0110
}

///|
test "JsBigInt::bitnot" {
  let a = @bigint.JsBigInt::from_int(5)
  let result = @bigint.JsBigInt::bitnot(a)
  assert_eq(result.to_string(), "-6")
}

///|
test "JsBigInt::shl" {
  let a = @bigint.JsBigInt::from_int(5)
  let b = @bigint.JsBigInt::from_int(2)
  let result = @bigint.JsBigInt::shl(a, b)
  assert_eq(result.to_string(), "20")
}

///|
test "JsBigInt::shr" {
  let a = @bigint.JsBigInt::from_int(20)
  let b = @bigint.JsBigInt::from_int(2)
  let result = @bigint.JsBigInt::shr(a, b)
  assert_eq(result.to_string(), "5")
}

///|
test "JsBigInt::equal" {
  let a = @bigint.JsBigInt::from_int(42)
  let b = @bigint.JsBigInt::from_int(42)
  let c = @bigint.JsBigInt::from_int(43)
  assert_true(@bigint.JsBigInt::equal(a, b))
  assert_false(@bigint.JsBigInt::equal(a, c))
}

///|
test "JsBigInt::lt" {
  let a = @bigint.JsBigInt::from_int(10)
  let b = @bigint.JsBigInt::from_int(20)
  assert_true(@bigint.JsBigInt::lt(a, b))
  assert_false(@bigint.JsBigInt::lt(b, a))
  assert_false(@bigint.JsBigInt::lt(a, a))
}

///|
test "JsBigInt::le" {
  let a = @bigint.JsBigInt::from_int(10)
  let b = @bigint.JsBigInt::from_int(20)
  assert_true(@bigint.JsBigInt::le(a, b))
  assert_true(@bigint.JsBigInt::le(a, a))
  assert_false(@bigint.JsBigInt::le(b, a))
}

///|
test "JsBigInt::gt" {
  let a = @bigint.JsBigInt::from_int(20)
  let b = @bigint.JsBigInt::from_int(10)
  assert_true(@bigint.JsBigInt::gt(a, b))
  assert_false(@bigint.JsBigInt::gt(b, a))
  assert_false(@bigint.JsBigInt::gt(a, a))
}

///|
test "JsBigInt::ge" {
  let a = @bigint.JsBigInt::from_int(20)
  let b = @bigint.JsBigInt::from_int(10)
  assert_true(@bigint.JsBigInt::ge(a, b))
  assert_true(@bigint.JsBigInt::ge(a, a))
  assert_false(@bigint.JsBigInt::ge(b, a))
}

///|
test "JsBigInt::to_string_radix" {
  let big = @bigint.JsBigInt::from_int(255)
  assert_eq(big.to_string_radix(16), "ff")
  assert_eq(big.to_string_radix(2), "11111111")
  assert_eq(big.to_string_radix(8), "377")
}

///|
test "JsBigInt::asIntN" {
  let big = @bigint.JsBigInt::from_int(255)
  let result = @bigint.JsBigInt::asIntN(8, big)
  assert_eq(result.to_string(), "-1")
}

///|
test "JsBigInt::asUintN" {
  let big = @bigint.JsBigInt::from_int(255)
  let result = @bigint.JsBigInt::asUintN(8, big)
  assert_eq(result.to_string(), "255")
}

///|
test "JsBigInt::valueOf" {
  let big = @bigint.JsBigInt::from_int(42)
  let value = big.valueOf()
  assert_eq(value.to_string(), "42")
}

///|
test "JsBigInt large numbers" {
  let a = @bigint.JsBigInt::from_string("12345678901234567890")
  let b = @bigint.JsBigInt::from_string("98765432109876543210")
  let result = @bigint.JsBigInt::add(a, b)
  assert_eq(result.to_string(), "111111111011111111100")
}
