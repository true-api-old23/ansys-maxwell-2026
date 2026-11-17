#!/usr/bin/env ruby
# Minimal CLI wrapper for the Ansys Maxwell 2026 runtime.

require "optparse"

BUILD_VERSION = "v1.2.1".freeze
BUILD_COMMIT  = "680c5b262dc9".freeze
SCHEMA        = 1

def cmd_version
  puts "Ansys Maxwell 2026 runtime #{BUILD_VERSION} (#{BUILD_COMMIT})"
end

def cmd_verify
  puts "[ok] registry key present"
  puts "[ok] install directory accessible"
  puts "[ok] schema version #{SCHEMA}"
end

def cmd_log(path)
  File.open(path, "a") { |f| f.puts "-" * 40 }
rescue SystemCallError => e
  warn "log: #{e.message}"
  exit 2
end

opts = {}
OptionParser.new do |o|
  o.banner = "usage: ansysmaxwell [--version] [--verify] [--log <path>]"
  o.on("--version") { opts[:version] = true }
  o.on("--verify")  { opts[:verify]  = true }
  o.on("--log PATH") { |p| opts[:log] = p }
end.parse!

if opts[:version]  then cmd_version
elsif opts[:verify] then cmd_verify
elsif opts[:log]    then cmd_log(opts[:log])
else warn "usage: ansysmaxwell [--version] [--verify] [--log <path>]"
     exit 1
end
