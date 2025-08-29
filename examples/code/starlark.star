# comment
"""Docstring for the module."""
load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load(":helpers.bzl", "square", helper = "process")

MAX_COUNT = 10
GREETING = "Hello, \"world\"\n"

def _impl(ctx):
    """Implementation of the rule."""
    output = ctx.actions.declare_file(ctx.label.name + ".txt")
    ctx.actions.run_shell(
        inputs = ctx.files.srcs,
        outputs = [output],
        command = "cat {} > {}".format(" ".join([f.path for f in ctx.files.srcs]), output.path),
    )
    return [DefaultInfo(files = depset([output]))]

example_rule = rule(
    implementation = _impl,
    attrs = {
        "srcs": attr.label_list(allow_files = [".txt"], mandatory = True),
        "count": attr.int(default = MAX_COUNT),
        "tag": attr.string(values = ["a", "b"]),
    },
    outputs = {"out": "%{name}.txt"},
)

def process(items, verbose = False, *args, **kwargs):
    total = 0
    evens = [n for n in items if n % 2 == 0]
    mapping = {"key": "value", "other": 2.5, "hex": 0xFF}
    text = r"raw \n string" + """triple
    quoted"""
    for index, item in enumerate(evens):
        if item > 2 and not verbose:
            continue
        elif item == 3 or index in mapping:
            break
        else:
            pass
        total += square(item)
    return total if total > 0 else None

cc_library(
    name = "core",
    srcs = glob(["src/**/*.cc"], exclude = ["src/**/*_test.cc"]),
    hdrs = ["include/core.h"],
    copts = select({
        "//conditions:default": ["-O2"],
        ":debug": ["-g"],
    }),
    deps = [":util", "@com_google_absl//absl/strings"],
    visibility = ["//visibility:public"],
)

example_rule(name = "example", srcs = ["a.txt"], count = 3)
