# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "uri"
require "http/client"
require "./token"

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

      @token = Rescry::Token.new(@user, @key, @base_uri)
    end

    def print
      puts "api user: #{@user}"
      puts "key: #{@key}"
      puts "scheme: #{@base_uri.scheme}"
      puts "host: #{@base_uri.host}"
      puts "path: #{@base_uri.path}"
      puts "token: #{@token.value}"
    end
  end
end
