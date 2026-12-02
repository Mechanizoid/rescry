# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "reply"
require "./rescry"

# Entry point for console (currently using this for testing)

api_user = ENV["RESMARK_USER"]
api_key = ENV["RESMARK_API_KEY"]

#client = Rescry::Client.new(api_user, api_key)
#client.print

reader = Rescry::CLI::Reader.new
reader.read_loop do |expression|
  # Eval expression here
  puts " => #{expression}"
end
