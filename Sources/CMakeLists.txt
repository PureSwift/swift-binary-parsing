# The library, without its macros' compiler plugin: the macros are declared
# here, and a program that uses them needs the plugin, built for the build
# machine from Sources/BinaryParsingMacros.

binaryparsing_add_library(BinaryParsing)
target_compile_options(BinaryParsing PRIVATE
  "SHELL:-enable-experimental-feature Lifetimes"
  "SHELL:-strict-memory-safety"
  "SHELL:-package-name swift_binary_parsing")
