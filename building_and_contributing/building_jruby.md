Building JRuby
==============

JRuby is very easy to build once you have a JDK installed, and once you can build JRuby it's simple to patch and contribute to the project.

1. [Install a JDK](../getting_started/install_jdk.md)
2. Clone JRuby from GitHub
```text
git clone git@github.com:jruby/jruby.git
```
3. Run Maven from the cloned repository to build JRuby
```text
cd jruby
./mvnw
```

At this point, you have a complete JRuby install! The basic starting commands like `ruby` and `irb` and `rake` are available in the `bin` directory.

We recommend you now put the `bin` directory into your environment `PATH` while using a local build of JRuby, so that all these commands are available.

You can learn more about the layout of the JRuby codebase in the next step: [Navigating the JRuby Codebase](jruby_codebase.md)
