# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "reply"
require "../../rescry.cr"

module Rescry
  module CLI
    class Reader < Reply::Reader
      include Commands

      def initialize(@client : Rescry::Client)
        @prefix = " => "
        super()
      end

      def prompt(io : IO, line_number : Int32, color : Bool) : Nil
        io << "rescry".colorize.red.toggle(color)
        io << ":"
        io << sprintf("%03d", line_number)
        io << "> "
      end

      def output(lines : String)
        padding = " " * @prefix.size
        lines_padded = lines.gsub("\n", "\n#{padding}")
        puts "#{@prefix}#{lines_padded}"
      end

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

      @[Exit]
      @[Help("Exit the Rescry shell")]
      def do_quit
      end
    end
  end
end
