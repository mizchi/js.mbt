///|
pub(all) enum ParseArgsOption {
  Boolean(key~ : String, short~ : String)
  String(key~ : String, short~ : String, multiple~ : Bool, default~ : String?)
}

///|
pub fn ParseArgsOption::key(self : ParseArgsOption) -> String {
  match self {
    Boolean(key~, ..) => key
    String(key~, ..) => key
  }
}

///|
pub fn ParseArgsOption::as_any(self : ParseArgsOption) -> @core.Any {
  match self {
    Boolean(short~, ..) =>
      @core.from_entries([
        ("type", @core.any("boolean")),
        ("short", @core.any(short)),
      ])
    String(short~, multiple~, default~, ..) => {
      let entries : Array[(String, @core.Any)] = []
      entries.push(("type", @core.any("string")))
      entries.push(("short", @core.any(short)))
      entries.push(("multiple", @core.any(multiple)))
      if default is Some(v) {
        entries.push(("default", @core.any(v)))
      }
      @core.from_entries(entries)
    }
  }
}

///|
pub(all) struct ParseArgsResult {
  values : Map[String, @core.Any]
  positionals : Array[String]
  tokens : Array[@core.Any]?
}

///|
/// Internal: parseArgs via #module (ESM compatible)
#module("node:util")
extern "js" fn internal_parse_args(config : @core.Any) -> @core.Any = "parseArgs"

///|
#alias(parse_args)
pub fn parseArgs(
  args~ : Array[String],
  options~ : Array[ParseArgsOption],
  allow_positionals~ : Bool = false,
  // tokens?: Bool = false,
) -> ParseArgsResult {
  let opts_obj : @core.Any = if options.is_empty() {
    @core.any(@core.new_object())
  } else {
    let o : @core.Any = @core.any(@core.new_object())
    for opt in options {
      o[opt.key()] = opt.as_any()
    }
    o
  }
  let config : @core.Any = @core.from_entries([
    ("args", @core.any(FixedArray::from_array(args[:]))),
    ("options", opts_obj),
    ("allowPositionals", @core.any(allow_positionals)),
  ])
  // result["tokens"] = tokens
  let r : @core.Any = internal_parse_args(config)
  let values : Map[String, @core.Any] = Map([])
  let result_keys : Array[String] = @core.object_keys(r["values"])
  for k in result_keys {
    values[k] = r["values"][k].cast()
  }
  ParseArgsResult::{
    values,
    positionals: Array::from_fixed_array(r["positionals"].cast()),
    tokens: None,
  }
}
