package com.example;

/** Returns a greeting. */
public final class Greeter {
  private Greeter() {}

  /** Greets {@code name}. */
  public static String greet(String name) {
    return "Hello, " + name;
  }
}
