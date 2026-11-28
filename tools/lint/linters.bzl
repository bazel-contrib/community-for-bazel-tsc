"""Linter aspects and tests for the Markdown files."""

load("@aspect_rules_lint//lint:lint_test.bzl", "lint_test")
load("@aspect_rules_lint//lint:vale.bzl", "lint_vale_aspect")

vale = lint_vale_aspect(
    binary = Label("//tools/lint:vale"),
    config = Label("//:.vale.ini"),
    styles = Label("//tools/lint:vale_styles"),
)

_vale_test = lint_test(aspect = vale)

def _markdown_vale_test_impl(name, visibility, srcs, size, **kwargs):
    # The Vale aspect does not visit source files. It visits a filegroup that
    # has the `markdown` tag and lints that filegroup's files.
    srcs_name = name + "_srcs"
    native.filegroup(
        name = srcs_name,
        srcs = srcs,
        tags = ["markdown"],
        visibility = ["//visibility:private"],
    )
    _vale_test(
        name = name,
        size = size or "small",
        srcs = [":" + srcs_name],
        visibility = visibility,
        **kwargs
    )

markdown_vale_test = macro(
    doc = "Runs Vale on the listed Markdown files.",
    implementation = _markdown_vale_test_impl,
    inherit_attrs = "common",
    attrs = {
        "size": attr.string(
            doc = "The test size. Defaults to `small`.",
            configurable = False,
        ),
        "srcs": attr.label_list(
            doc = "The Markdown files to lint. List them explicitly.",
            allow_files = [".md"],
            mandatory = True,
            configurable = False,
        ),
    },
)
