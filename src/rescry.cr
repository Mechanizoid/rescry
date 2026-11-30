# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

# TODO: Write documentation for `Rescry`

require "./rescry/client"

module Rescry
  VERSION = "0.1.0"

  # Read user and api key
  api_user = ENV["RESMARK_USER"]
  api_key = ENV["RESMARK_API_KEY"]

  client = Rescry::Client.new(api_user, api_key)
  client.print
end
