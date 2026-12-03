# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "uri"
require "http/client"
require "./client/**"

module Rescry
  # Resmark API Client
  class Client
    getter user : String, key : String, sandbox : Bool

    def initialize(@user, @key, @sandbox = false)
      if @sandbox
        @base_uri = URI.parse("https://sandbox.resmarksystems.com/public/api/")
      else
        @base_uri = URI.parse("https://app.resmarksystems.com/public/api/")
      end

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
