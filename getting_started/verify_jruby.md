Verify JRuby
============

We recommend two steps to verify your JRuby install.

Check JRuby version
-------------------

Running `ruby -v` will output the current version of JRuby along with information about the JDK in which is it running.

```text
$ ruby -v
jruby 10.1.1.0-SNAPSHOT (4.0.0) 2026-05-22 2e078cd889 OpenJDK 64-Bit Server VM 25+36-LTS on 25+36-LTS +indy +jit [arm64-darwin]
```

Run IRB and confirm versions
----------------------------

JRuby ships with the same IRB (Interactive Ruby) as the standard implementation. You can run IRB after installing JRuby and verify that the versions are the same and Java integration is available.

```text
$ irb          
irb(main):001> RUBY_ENGINE
=> "jruby"
irb(main):002> RUBY_VERSION
=> "4.0.0"
irb(main):003> RUBY_ENGINE_VERSION
=> "10.1.0.0"
irb(main):004> java.lang.Runtime.runtime.available_processors
=> 10
```

Run your Ruby code
------------------

Once JRuby is verified working, you can run your own Ruby scripts or try to `bundle install` your app.