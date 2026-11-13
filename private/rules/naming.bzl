"""Builds the names of the targets rules_jvm_external's macros generate."""

load("@rules_jvm_external_naming//:naming.bzl", "SEPARATOR")

def join_name(separator, name, *words):
    """Joins `name` and `words` with `separator`. Split out of `generated_name` for testing."""
    return separator.join([name] + list(words))

def generated_name(name, *words):
    """Returns the name of a target generated for `name`, e.g. `foo-maven-source` or `foo_maven_source`.

    Args:
      name: The name of the target the macro was called with.
      *words: The words to add, e.g. `"maven", "source"`.

    Returns:
      The generated target's name, using the separator chosen with the `naming` extension.
    """
    return join_name(SEPARATOR, name, *words)

def dotted_name(name, *words):
    """Returns `name.<words>`, e.g. `foo.bom-fragment` or `foo.bom_fragment`.

    The dot marks targets such as `foo.publish` that act on `foo`; it doesn't change.

    Args:
      name: The name of the target the macro was called with.
      *words: The words to add after the dot.

    Returns:
      The generated target's name.
    """
    return name + "." + SEPARATOR.join(list(words))
