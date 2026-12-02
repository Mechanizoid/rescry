# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "reply"

module Rescry
  module CLI
    class Reader < Reply::Reader
      include Commands

      def prompt(io : IO, line_number : Int32, color : Bool) : Nil
        io << "rescry".colorize.red.toggle(color)
        io << ":"
        io << sprintf("%03d", line_number)
        io << "> "
      end

      @[Help("Say hi to the user", "Usage: say_hi [name]")]
      def do_say_hi(name : String = "user")
        puts " => Hello, #{name}"
      end

      @[Exit]
      @[Help("Exit the Rescry shell")]
      def do_quit
      end
    end
  end
end
