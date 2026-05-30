Contributing to JRuby
=====================

JRuby's development workflow centers around Maven for local builds, Rake for running most of the test suites, and GitHub for continuous integration and contributor interactions.

We covered how to build JRuby in [Building JRuby](building_jruby.md). Let's look at how to verify JRuby's functionality and craft new contributions.

Testing JRuby
-------------

JRuby uses many different test suites to verify functionality. The bulk of this verification is to confirm Ruby features work properly.

### Testing Ruby Features

* Within the core sources, there are a number of JUnit tests for the most basic pieces of functionality in `core/src/test`. These "smoke tests" can be run via `./mvnw -Ptest`.
* Ruby functionality is verified by running our copy of the [Ruby Specs](https://github.com/ruby/spec) under `spec/ruby`. We recommend running a core set of "fast" specs unless you need to verify deeper subprocess-related features. The fast set of Ruby specs can be run with `rake spec:ruby:fast`.
* Additional verification is provided by the much larger CRuby ("MRI") test suite in `test/mri`. The core set of CRuby tests can be run with `rake test:mri:core`

### Testing JRuby Features

JRuby-specific functionality is separated into other test suites.

* Java integration features are tested with set set of specs under `spec/java_integration` and run with `rake spec:ji`.
* JRuby's IR and JVM compilers are verified by specs in `spec/compiler` and run with `rake spec:compiler`.
* JRuby ships with an implementation of Ruby's FFI (Foreign Function Interface), with specs under `spec/ffi` run with `rake spec:ffi`.

Modifying JRuby
---------------