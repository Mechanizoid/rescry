# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "uri"
require "http/client"
require "./client/**"

module Rescry
  # Resmark API Client
  class Client
    getter user : String, key : String

    def initialize(@user, @key, *,
                   subdomain = "app",
                   root_domain = "resmarksystems.com",
                   path = "/public/api/")
      @base_uri = URI.parse("https://#{subdomain}.#{root_domain}#{path}")
      @token = Token.new(@user, @key, @base_uri)
    end

    def token
      @token.export
    end

    def print
      <<-TEXT
      user: #{@user}
      key: #{@key}
      scheme: #{@base_uri.scheme}
      host: #{@base_uri.host}
      path: #{@base_uri.path}
      TEXT
    end
  end
end
