JRuby on Rails
==============

JRuby supports the Rails stack, using JDBC (Java Database Connectivity) for database access and various ways to build, package, and monitor JRuby on Rails apps in production settings.

Supported Rails versions
------------------------

JRuby generally supports all versions of Rails, except that ActiveRecord support generally lags behind.

ActiveRecord support is provided as an API-compatible wrapper around the JDBC (Java Database Connectivity) API for the JVM. SQLite3 and MySQL support are usually the easiest to update for new Rails versions, with PostgreSQL often taking a bit more work.

activerecord-jdbc-adapter versioning follows Rails' major version multiplied by 10, so that Rails 7.2 is supported by activerecord-jdbc-adapter 72.x.

For recent Rails versions the support situation looks like this:

* Rails 7.0 and 7.1: full support including ActiveRecord and `rails new` app generation.
* Rails 7.2: full support for ActiveRecord and existing apps, `rails new` requires a template or manual changes.
* Rails 8.0 and 8.1: preview support for ActiveRecord, existing apps not using ActiveRecord work well, `rails new` requires a template or manual changes.

Rails templates for JRuby are maintained at https://github.com/jruby/rails_templates

Rails 8.0 and 8.1
-----------------

Support for ActiveRecord in Rails 8.0 and 8.1 is in a preview state now.

* activerecord-jdbc-adapter and the sqlite3, mysql, and postgresql variants of it now have 80.0.pre1 releases.
* These have been tested on Rails 8.0.x, but may work well on 8.1.x given few changes at this level in ActiveRecord.
* A [Rails template](rails_8_template.rb) for generating new applications with `rails new` has been published at https://jruby.org/rails/8.0.rb
* You must currently pass `--skip-kamal` to `rails new` due to an unsupported transitive dependency.