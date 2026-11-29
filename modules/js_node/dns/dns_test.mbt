///|
/// Test get_servers returns array
test "get_servers returns array" {
  let servers = @dns.get_servers()
  inspect(@core.typeof_(servers |> @core.any), content="object")
}
