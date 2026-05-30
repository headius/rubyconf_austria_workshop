JConsole
========

JConsole is a small monitoring and management tool provided with OpenJDK. You can use JConsole to connect to a running JRuby application and monitor memory usage, CPU usage, and access JVM-specific information endpoints.

Running JConsole
----------------

JConsole be run with the `jconsole` command.

Connecting to a JRuby process
-----------------------------

The initial pop-up in JConsole will show running JVM-based applications (including JConsole itself). Select your JRuby application from the list and connect to it.

JVM and JRuby-specific tools
----------------------------

The "MBeans" tab provides access to JVM and app-specific management tools ("management beans") with additional information and control features.

### JVM MBeans

The JVM itself provides several mbeans with more detail on memory usage, loaded classes, GC configuration, etc.

### JRuby MBeans

If JRuby is run with the `--manage` flag, there will be additional mbeans for JRuby internals. The `org.jruby` namespace provides a set of `Runtime` entries, one per JRuby instance in the host JVM.

* "Caches" provides information on JRuby's internal caching and how many times those caches have been invalidated.
* "Config" provides a complete listing of the configuration of the given JRuby runtime.
* "InlineStats" provides information on JRuby's IR-level inliner.
* "JITCompiler" provides stats on the JRuby JIT compiler.
* "ParserStats" provides stats on JRuby's Ruby language parser.
* "Runtime" provides information about currently-running threads and allows executing arbitrary Ruby code in the given JRuby runtime.