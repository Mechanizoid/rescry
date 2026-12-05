# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "reply"
require "../client"

module Rescry
  module CLI
    class Reader < Reply::Reader
      include Commands

      def initialize(@client : Rescry::Client)
        @prefix = " => "
        super()
      end

      def prompt(io : IO, line_number : Int32, color : Bool) : Nil
        io << "rescry".colorize(:light_magenta).toggle(color)
        io << ":"
        io << sprintf("%03d", line_number)
        io << "> "
      end

      def highlight(expression : String) : String
        expression
          .gsub(/\b(help|say_hi|manifest|order|print_connection|print_token|quit)\b/,
                        &.colorize(:red).bold)
      end

      def output(lines : String)
        padding = " " * @prefix.size
        lines_padded = lines.gsub("\n", "\n#{padding}")
        puts "#{@prefix}#{lines_padded}"
      end

      @[Exit]
      @[Help("Exit the Rescry shell")]
      def do_quit
      end
    end
  end
end
