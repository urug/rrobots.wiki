#!/usr/bin/env ruby
require 'fileutils'

Dir.glob(File.join(File.dirname(__FILE__), "robot*.rb")).each do |fn|
  puts "del #{fn}"
  FileUtils.rm(fn)
end

robot_filenames = Dir.glob(File.join(File.dirname(__FILE__), "Robot*.md"))
robot_filenames += Dir.glob(File.join(File.dirname(__FILE__), "robot*.md"))

robot_filenames.each do |robot_filename|
  file = File.new(robot_filename)
  content = file.read.gsub("ruby\n", '').gsub("", '')
  output_filename = robot_filename.downcase.gsub(/\.md$/, "-#{File.mtime(robot_filename).to_i}.rb")
  puts "#{robot_filename} -> #{output_filename}"
  File.open(output_filename, 'w') do |output|
    output.write content
  end
end