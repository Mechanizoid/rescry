# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "uri"
require "json"
require "http/client"
require "http/headers"

module Rescry
  class Client
    class Token
      TOKEN_LIFETIME = Time::Span.new(hours: 23, minutes: 50, seconds: 0)
      @token : String?

      def initialize(@user : String, @key : String, base : URI)
        @endpoint = base.resolve("authenticate")
        @endpoint_path = @endpoint.path.rstrip('/')
        @payload = {
          username: @user,
          apikey: @key
        }.to_json
      end

      def value
        fetch if should_fetch?
        @token
      end

      def export
        {
          token: value,
          timestamp: @timestamp
        }
      end

      # Private methods

      private def should_fetch?
        if start = @elapsed
          Time.instant.duration_since(start) > TOKEN_LIFETIME
        else
          true
        end
      end

      private def fetch
        response = HTTP::Client.new(@endpoint) do |client|
          # configure connection
          client.before_request do |request|
            request.headers["User-Agent"] = USER_AGENT
          end
          client.connect_timeout = 5.seconds
          client.read_timeout = 15.seconds

          # configure the HTTP header
          header = HTTP::Headers{
            "Content-Type" => "application/json",
            "Accept" => "application/json"
          }

          # make request
          client.post(@endpoint_path, headers: header, body: @payload)
        end

        @token = response.body
        @timestamp = Time.utc
        @elapsed = Time.instant
      end
    end
  end
end
