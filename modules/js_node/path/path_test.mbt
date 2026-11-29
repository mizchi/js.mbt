///|
test "node:path join" {
  let path = @path.join(["foo", "bar", "baz.txt"])
  assert_eq(path, "foo/bar/baz.txt")
  let path2 = @path.join(["foo", "/bar", "baz"])
  assert_eq(path2, "foo/bar/baz")
  let path3 = @path.join(["foo", "bar/", "baz"])
  assert_eq(path3, "foo/bar/baz")
}

///|
test "node:path join2" {
  let path = @path.join2("foo", "bar")
  assert_eq(path, "foo/bar")
  let path2 = @path.join2("foo", "/bar")
  assert_eq(path2, "foo/bar")
  let path3 = @path.join2("/foo", "bar")
  assert_eq(path3, "/foo/bar")
}

///|
test "node:path dirname" {
  let dir = @path.dirname("foo/bar/baz.txt")
  assert_eq(dir, "foo/bar")
  let dir2 = @path.dirname("/foo/bar")
  assert_eq(dir2, "/foo")
  let dir3 = @path.dirname("foo.txt")
  assert_eq(dir3, ".")
}

///|
test "node:path basename" {
  let name = @path.basename("foo/bar/baz.txt")
  assert_eq(name, "baz.txt")
  let name2 = @path.basename("foo/bar/baz.txt", suffix=".txt")
  assert_eq(name2, "baz")
  let name3 = @path.basename("/foo/bar/")
  assert_eq(name3, "bar")
}

///|
test "node:path extname" {
  let ext = @path.extname("foo/bar/baz.txt")
  assert_eq(ext, ".txt")
  let ext2 = @path.extname("foo/bar/baz")
  assert_eq(ext2, "")
  let ext3 = @path.extname("foo/bar/.hidden")
  assert_eq(ext3, "")
  let ext4 = @path.extname("foo/bar/file.min.js")
  assert_eq(ext4, ".js")
}

///|
test "node:path isAbsolute" {
  assert_eq(@path.isAbsolute("/foo/bar"), true)
  assert_eq(@path.isAbsolute("foo/bar"), false)
  assert_eq(@path.isAbsolute("./foo"), false)
  assert_eq(@path.isAbsolute("../foo"), false)
}

///|
test "node:path normalize" {
  let norm1 = @path.normalize("foo/bar//baz")
  assert_eq(norm1, "foo/bar/baz")
  let norm2 = @path.normalize("foo/bar/../baz")
  assert_eq(norm2, "foo/baz")
  let norm3 = @path.normalize("foo/./bar")
  assert_eq(norm3, "foo/bar")
  let norm4 = @path.normalize("foo/../bar")
  assert_eq(norm4, "bar")
}

///|
test "node:path resolve" {
  // resolve is platform-dependent, so we test basic behavior
  let resolved = @path.resolve(["/foo", "bar", "baz"])
  assert_eq(resolved.contains("/foo/bar/baz"), true)
  let resolved2 = @path.resolve(["foo", "bar"])
  assert_eq(resolved2.contains("foo/bar"), true)
}

///|
test "node:path relative" {
  let rel = @path.relative("/data/orandea/test/aaa", "/data/orandea/impl/bbb")
  assert_eq(rel, "../../impl/bbb")
  let rel2 = @path.relative("/foo/bar", "/foo/bar/baz")
  assert_eq(rel2, "baz")
  let rel3 = @path.relative("/foo/bar/baz", "/foo/bar")
  assert_eq(rel3, "..")
}

///|
test "node:path parse and format" {
  let parsed = @path.parse("/home/user/dir/file.txt")
  assert_eq(parsed.root, "/")
  assert_eq(parsed.dir, "/home/user/dir")
  assert_eq(parsed.base, "file.txt")
  assert_eq(parsed.ext, ".txt")
  assert_eq(parsed.name, "file")
  let formatted = @path.format(parsed)
  assert_eq(formatted, "/home/user/dir/file.txt")
}

///|
test "node:path ParsedPath::new" {
  let formatted = @path.format({
    root: "/",
    dir: "/home/user",
    base: "file.txt",
    ext: ".txt",
    name: "file",
  })
  assert_eq(formatted, "/home/user/file.txt")
}

///|
test "node:path delimiter" {
  let delim = @path.delimiter()
  // On Unix it's ':', on Windows it's ';'
  assert_eq(delim.length() > 0, true)
}

///|
test "node:path sep" {
  let separator = @path.sep()
  // On Unix it's '/', on Windows it's '\\'
  assert_eq(separator.length() > 0, true)
}

///|
test "node:path toNamespacedPath" {
  // This is mainly for Windows, but should work on all platforms
  let namespaced = @path.toNamespacedPath("/foo/bar")
  assert_eq(namespaced.length() > 0, true)
}

///|
test "node:path matchesGlob" {
  assert_eq(@path.matchesGlob("foo/bar/baz.txt", "**/*.txt"), true)
  assert_eq(@path.matchesGlob("foo/bar/baz.js", "**/*.txt"), false)
  assert_eq(@path.matchesGlob("foo/bar.txt", "*.txt"), false) // doesn't match subdirs
  assert_eq(@path.matchesGlob("bar.txt", "*.txt"), true)
}

///|
test "node:path complex scenarios" {
  // Test combining multiple operations
  let path1 = @path.join(["foo", "bar", "baz.txt"])
  let dir = @path.dirname(path1)
  let base = @path.basename(path1)
  assert_eq(dir, "foo/bar")
  assert_eq(base, "baz.txt")
  let normalized = @path.normalize(@path.join(["foo", "./bar", "../baz"]))
  assert_eq(normalized, "foo/baz")
  let parsed = @path.parse("/home/user/file.min.js")
  assert_eq(parsed.name, "file.min")
  assert_eq(parsed.ext, ".js")
}
