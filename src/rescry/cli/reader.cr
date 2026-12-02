# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "reply"

module Rescry
  module CLI
    class Reader < Reply::Reader
      def prompt(io : IO, line_number : Int32, color : Bool) : Nil
        io << "rescry:#{ sprintf("%03d", line_number) }> "
      end
    end
  end
end
