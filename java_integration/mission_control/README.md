JDK Mission Control and JRuby
=============================

JDK Mission Control (JMC) provides a way to profile JVM applications, including Ruby apps deployed on JRuby. This walkthrough shows how to use JMC to monitor and profile JRuby apps.

Getting JDK Mission Control
---------------------------

JDK Mission Control is usually downloaded as a standalone application.

Download JDK Mission Control: https://www.oracle.com/java/technologies/javase/products-jmc9-downloads.html

JDK Mission Control uses a feature built into OpenJDK called JDK Flight Recorder (JFR). This can be enabled from a command line or using `jcmd` to gather a profile and dump it to a file, but it's usually easier to connect to a process with JDK Mission Control and let it enable JFR for you.

Connecting to a JRuby Process
-----------------------------

When you start up JDK Misson Control, you'll see a list of JVM processes. JRuby will usually show up as `org.jruby.Main` with some command line.

Run the `bench_red_black.rb` example from this directory in the background or another window and you should see it show up in the process list.

Right click the JRuby process and select "Start Flight Recording...".

The dialog presented allows you to customize the profiling and change the set of data that is gathered, but we'll leave that as default for now. Instead, just change the profiling time from `1 min` to `5 s` and click `Finish`.

The new window that pops up contains all of the Flight Recorder data, processed by JMC into a more readable interface.

Browsing the Flight Recorder Data
---------------------------------

There are many pieces of data here that might be interesting for profiling, but we'll look at two: Memory and Method Profiling.

Note that both Ruby and Java objects and methods will show up in this data, so you may need to dig a bit to find the data you are interested in.

### Memory

The `Memory` tab contains a list of the top object types being allocated during the profile, along with call stacks to show where the allocations take place.

Ruby core classes like `String` will show up in this list as `RubyString`, but user-defined Ruby clases will usually show up as a generic name "RubyObject14" unless you pass 

### Method Profiling

The `Method Profiling` tab shows the hottest methods by sample count. Ruby methods will be a bit "mangled" to fit JVM standards, and there will be many JVM internal methods to sift through. We have been working with the JMV developers to improve this output.