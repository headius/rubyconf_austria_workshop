Navigating the JRuby Codebase
=============================

JRuby is a Maven-based Java project, with a twist: we use Ruby for many of our Maven build scripts (via [Polyglot Maven](https://github.com/takari/polyglot-maven)), and JRuby itself is used within the build to fetch Ruby dependencies and perform more complex build-time operations.

This document will guide you through the JRuby codebase and where the important pieces live.

Codebase Structure
------------------

The major parts of the JRuby codebase are:

* The `bin` directory, which contains the JRuby startup scripts along with stub scripts installed by gems.
* The `core` directory, which contains all of the sources for JRuby itself and a basic set of behavioral tests.
* The `lib` directory, which holds the Ruby standard library, installed gems, and the build artifacts of JRuby.
* The `test` and `spec` directories, which contains the many test and spec suites used to verify JRuby functionality.

The root build script for JRuby is `pom.rb`, which is the parent build script for all the other components in JRuby.

### The bin scripts

JRuby provides a POSIX shell-compatible startup script in `bin/jruby.sh`, which is typically reached by running `bin/ruby` or `bin/jruby`. The `jruby.sh` script performs argument processing early in startup and prepares the command line used to launch JRuby in the available JVM. For Windows users, we provide `jruby.exe` which does mostly the same thing as `jruby.sh`.

The JVM to be used is located either via the `java` command in the system `PATH`, or via the `JAVA_HOME` environment variable. We recommend setting `JAVA_HOME` (or using your local OS tools to configure it) since that guarantees we can find all the components of the JDK.

The remaining files in the `bin` directory are Ruby scripts provided by RubyGems (the `gem` and `bundle` commands) and by installed Ruby gems (like `irb` and `rake`)

### The core sources

The `core` directory is laid out in a standard Maven structure:

* `core/pom.rb` 
* `core/src` contains the JRuby sources
* `core/target` holds the intermediate results from building JRuby

The most important part is the sources:

* `core/src/main` is the base of the main sources of JRuby
* `core/src/main/java` holds the Java sources of JRuby, the "VM" code that makes Ruby run
* `core/src/main/ruby` contains JRuby functionality written in Ruby, including many core class methods.

There's a lot of structure in the core Java sources, so we'll break that down a bit at a time.

### The structure of the JRuby VM sources

JRuby is built from hundreds of thousands of lines of Java source, but they are organized into key components under the `core/src/main/java` directory. All JRuby sources live in the `org.jruby` package, so the following directories are all under `core/src/main/java/org/jruby`.

JRuby contributors will most frequently touch the following parts of JRuby:

* Within the `org.jruby` package lives most of the "core class" implementations, like `RubyString`, `RubyArray`, and so on. The Java files here are the sources of these classes.
* The `api` directory contains the officially-blessed extension APIs of JRuby. These APIs continue to grow as we learn how people extend and enhance JRuby.
* The `ast` directory contains the abstract syntax tree nodes produced by JRuby's Ruby language parsers.
  * The AST is produced by either the "legacy" parser or the modern Prism parser. The parser sources live within the `parser` and `lexer` directories and within the external `org.ruby-lang:prism` Maven artifact fetched during JRuby's build.
  * JRuby converts the AST nodes into our internal representation ("IR") using compiler and IR sources under the `ir` directory. The IR compiler breaks the AST nodes down into low-level operations that are executed directly or further compiled into JVM bytecodes via logic under `ir/targets`
* The `java` and `javasupport` directories contain most of the logic for JRuby's Java integration subsystem.
* The `main` directory provides the main JVM entry points launched by the `jruby.sh` script.

Other directories in the JRuby sources provide internal plumbing of the JRuby runtime, and usually aren't touched by external JRuby contributors.