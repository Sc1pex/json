const std = @import("std");

pub fn build(b: *std.Build) !void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const upstream = b.dependency("json", .{});

    const json = b.addLibrary(.{
        .name = "json",
        .root_module = b.createModule(.{
            .target = target,
            .optimize = optimize,
            .link_libc = true,
        }),
    });
    json.root_module.addCSourceFile(.{
        .file = b.path("empty.cpp"),
    });
    json.installHeadersDirectory(upstream.path("single_include"), "", .{
        .include_extensions = &.{".hpp"},
    });

    b.installArtifact(json);
}
