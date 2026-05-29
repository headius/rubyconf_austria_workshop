Install a JDK
=============

There are many "dimensions" of JDK install:

* JDK vendor (who builds and supports this version)
* JDK version (level of Java support and binary versions)
* OS and platform

Largely all builds of OpenJDK will work the same for JRuby, provided:

1. The Java version is 21 or higher
2. The OS and platform are appropriate for your system

There's two ways to install a JDK, other than downloading the sources and building it yourself.

Installing via OS package management
------------------------------------

Most UNIX-based operating systems provide packages for the JDK. Use your system's package manager to search for "jdk" or "openjdk" and install any executable package compatible with Java 21 or higher.

Installing from a third-party build
-----------------------------------

OpenJDK binary builds are provided and supported by many organizations.

We recommend Eclipse Temurin as it is one of the least-encumbered and most-vanilla builds of OpenJDK

* https://adoptium.net/temurin

### FAQs

* What is a JDK?

JDK stands for "Java Development Kit" and includes the core Java runtime plus development tools to build and inspect Java and JVM applications.

* What is a JRE?

JRE stands for "Java Runtime Environment" and provides only the base runtime part of the JDK minutes Java build tools. You may see "JRE" packages for Java from some package managers. A JRE will work fine with JRuby, but most users install a JDK since the additional build tools may be useful and don't introduce much size or security overhead.

* What if my platform does not have a JDK?

That would be very surprising! JDK builds are generally available for all but the smallest or most obscure platforms. You may be able to fetch official JDK sources and build it yourself, if it is not readily available.