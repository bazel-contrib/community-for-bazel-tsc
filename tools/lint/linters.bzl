"""Linter aspects and tests for the Markdown files."""

load("@aspect_rules_lint//lint:lint_test.bzl", "lint_test")
load("@aspect_rules_lint//lint:vale.bzl", "lint_vale_aspect")

vale = lint_vale_aspect(
    binary = Label("//tools/lint:vale"),
    config = Label("//:.vale.ini"),
    styles = Label("//tools/lint:vale_styles"),
)

vale_test = lint_test(aspect = vale)
