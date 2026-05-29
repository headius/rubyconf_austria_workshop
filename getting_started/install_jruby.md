Install JRuby
=============

JRuby can be installed via many different installers or simply downloaded and unpacked. The only prerequisite is that an appropriate level of JDK already be installed on the host system.

Ruby Installers
---------------

All of the major Ruby installers should be able to install the latest JRuby releases.

This is generally the simplest and most recommended way to get JRuby.

* `jruby` should generally get the latest version
* Specific versions can be specified
* Integrates with the `.ruby-version` file

Ruby installers may also provide "switching" capabilities to select from multiple installs, or may be paired with a separate "switcher".

Example installers:

* rvm: complete installation and switching support
* ruby-install and ruby-build: installation support
* chruby and rbenv: switching support

Generally, these installers will put JRuby and other Ruby installations into a dotfile subdirectory of your HOME.

Download and Unpack
-------------------

JRuby builds can be installed by downloading from [jruby.org](https://jruby.org).

* tar.gz and zip packages can be downloaded, unpacked, and made available by adding the `bin` directory to your system `PATH`
* Windows installers are also provided for 32-bit and 64-bit Windows systems