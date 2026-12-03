# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "reply"
require "../../client.cr"

module Rescry
  module CLI
    class Reader
      @[Help("Print details of the active HTTP API connection")]
      def do_print_connection
        output "#{@client.print}"
      end

      @[Help("Print API token and timestamp")]
      def do_print_token
        token = @client.token
        output "Timestamp:\n#{token["timestamp"]}\nToken:\n#{token["token"]}"
      end

      @[Help("Say hi to the user", "Usage: say_hi [name]")]
      def do_say_hi(name : String = "user")
        output "Hello, #{name}"
      end
    end
  end
end
