load("@bazel_skylib//rules:build_test.bzl", "build_test")
load("@rules_jvm_external//:defs.bzl", "java_export", "maven_bom")
load("@rules_jvm_external//:kt_defs.bzl", "kt_jvm_export")

java_export(
    name = "greeter",
    srcs = ["src/Greeter.java"],
    maven_coordinates = "com.example:greeter:0.0.1",
)

kt_jvm_export(
    name = "kt_greeter",
    srcs = ["src/KtGreeter.kt"],
    maven_coordinates = "com.example:kt-greeter:0.0.1",
)

maven_bom(
    name = "bom",
    dependencies_maven_coordinates = "com.example:greeter-dependencies:0.0.1",
    java_exports = [":greeter"],
    maven_coordinates = "com.example:greeter-bom:0.0.1",
)

# Fails to load if `naming.configure(separator = "_")` in MODULE.bazel is ignored.
build_test(
    name = "generated_names_test",
    targets = [
        ":greeter_lib",
        ":greeter_project",
        ":greeter_maven_artifact",
        ":greeter_maven_source",
        ":greeter_docs",
        ":greeter_pom",
        ":greeter.bom_fragment",
        ":greeter.publish",
        ":kt_greeter_lib",
        ":kt_greeter_pom",
        ":bom_dependencies",
        ":bom_dependencies.publish",
        ":bom.publish",
    ],
)
