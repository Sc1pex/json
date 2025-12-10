# json

A build.zig for [nlohmann/json](https://github.com/nlohmann/json). Intended for C/C++ projects using Zig as a build tool.

## Usage 

```sh
zig fetch --save https://github.com/Sc1pex/json/archive/refs/tags/v3.12.0.tar.gz
```

Then, in your `build.zig`:

```zig
const json_dep = b.dependency("json", .{});
const json_lib = json_dep.artifact("json");

exe.linkLibrary(json_lib);
```

