"""Unit tests for generated target names."""

load("@bazel_skylib//lib:unittest.bzl", "asserts", "unittest")
load("//private/rules:naming.bzl", "dotted_name", "generated_name", "join_name")

def _join_name_test_impl(ctx):
    env = unittest.begin(ctx)
    asserts.equals(env, "foo-maven-source", join_name("-", "foo", "maven", "source"))
    asserts.equals(env, "foo_maven_source", join_name("_", "foo", "maven", "source"))
    return unittest.end(env)

join_name_test = unittest.make(_join_name_test_impl)

def _defaults_to_hyphen_test_impl(ctx):
    env = unittest.begin(ctx)

    # This repository doesn't configure the `naming` extension, so it gets the default.
    asserts.equals(env, "foo-lib", generated_name("foo", "lib"))
    asserts.equals(env, "foo.bom-fragment", dotted_name("foo", "bom", "fragment"))
    asserts.equals(env, "foo.publish", dotted_name("foo", "publish"))
    return unittest.end(env)

defaults_to_hyphen_test = unittest.make(_defaults_to_hyphen_test_impl)

def naming_test_suite():
    unittest.suite(
        "naming_tests",
        join_name_test,
        defaults_to_hyphen_test,
    )
