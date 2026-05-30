Warbler: Packaging for JRuby Apps
=================================

Warbler is a tool provided by the JRuby community for packaging Ruby apps in a portable archive format, runnable by any JDK or deployable on Java application servers.

Warbler provides two main output formats:

* Executable Java Archive (JAR) files runnable by any JDK
* Web Application Archive (WAR) files deployable on Java application servers

In both cases, Warbler combines the following into a single, portable package:

* Your application sources
* JRuby and its version of the Ruby standard library
* All dependency gems required by your application

Warbler Usage
-------------

Warbler is a gem and provides an extensive set of configurations.

Install warbler with `gem install warbler` before proceeding.

Given an existing [hello_world.rb](hello_world.rb), use the following steps to package it into a JAR file:

* Run `mkdir config` to provide a place for Warbler to store its configuration file
* Run `warble config` to generate a base configuration
* Edit the configuration file and change the following lines:
  * `config.jar_name = "hello"`
  * `config.executable = "hello_world.rb"`
* Run `warble jar` to produce the `hello.jar` file

The resulting archive is a portable file that can be run by any JDK with the following command:

```text
java -jar hello.jar
```