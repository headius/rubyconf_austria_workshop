# A simple example of the Swing GUI library in JRuby.
# LLM prompt:
#   generate a short JRuby script that creates a Swing JFrame with title "Welcome to JRuby",
#   a JButton with text "Press me!" added to the frame,
#   and an action listener for the button that changes the text to "Pressed!"
# Extraneous LLM code has been removed.

# Not required
#require 'java'

java_import javax.swing.JFrame
java_import javax.swing.JButton
# Layout import provided by LLM but not strictly necessary
#java_import java.awt.BorderLayout

# Create frame and button
frame = JFrame.new("Welcome to JRuby")
button = JButton.new("Press me!")

# Add an action listener for the button
button.add_action_listener do |_event|
  button.text = "Pressed!"
end

# Layout code provided by LLM but not necessary
#frame.layout = BorderLayout.new
#frame.add(button, BorderLayout::CENTER)
frame.add(button)

frame.set_size(300, 100)

# Provided by LLM but not strictly necessary
frame.default_close_operation = JFrame::EXIT_ON_CLOSE
frame.set_location_relative_to(nil)

# Set frame visible
frame.visible = true