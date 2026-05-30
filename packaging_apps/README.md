Packaging JRuby Applications
============================

The JRuby ecosystem provides the Warbler tool for packaging JRuby applications. Alternatively, JRuby can be bundled into an existing JVM application as a JAR file and embedded using our Java API.

Warbler
-------

The Warbler project provides two ways to package a JRuby application:

* As a standalone executable JAR file, runnable by any compatible JDK
* As a WAR file (Web Application), deployable on any Java EE or Jakarta EE server

Follow along with the [Warbler tutorial](warbler/README.md) for more.

Embedding JRuby
---------------

JRuby provides a Java API for embedding Ruby into existing Java applications.