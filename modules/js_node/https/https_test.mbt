///|
/// Test HTTPS Agent creation
test "Agent::new creates an agent" {
  let agent = @https.Agent()
  inspect(@core.typeof_(agent |> @core.any), content="object")
}

///|
/// Test HTTPS Agent with options
test "Agent::new with options creates an agent" {
  let agent = @https.Agent(keep_alive=true, timeout=5000)
  inspect(@core.typeof_(agent |> @core.any), content="object")
}

///|
/// Test global agent
test "global_agent returns agent instance" {
  let agent = @https.global_agent()
  inspect(@core.typeof_(agent |> @core.any), content="object")
}
