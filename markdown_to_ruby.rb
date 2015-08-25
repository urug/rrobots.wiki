#!/usr/bin/env ruby
require 'fileutils'

ROBOT_DIR = 'robots'

Dir.glob(File.join(File.dirname(__FILE__), ROBOT_DIR, "*.rb")).each do |fn|
  puts "del #{fn}"
  FileUtils.rm(fn)
end

robot_filenames = Dir.glob(File.join(File.dirname(__FILE__), "Robot*.md"))
robot_filenames += Dir.glob(File.join(File.dirname(__FILE__), "robot*.md"))

robot_filenames.each do |robot_filename|
  file = File.new(robot_filename)
  content = file.read.gsub("```ruby", '').gsub("```", '')
  robot_class_name = if m = content.match(/^class (.+)$/)
    m[1]
  else
    raise "could not get class name from #{robot_filename}"
  end
  output_filename = File.join(File.dirname(__FILE__), ROBOT_DIR, "#{robot_class_name}.rb")
  puts "#{robot_filename} -> #{output_filename}"
  File.open(output_filename, 'w') do |output|
    output.write content
  end
end