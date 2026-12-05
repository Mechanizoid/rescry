# Copyright (C) 2026 Christopher Orion Phoenix <hello@chrisphoenix.dev>
# SPDX-License-Identifier: LGPL-3.0-or-later

require "uri"
require "http/client"
require "http/request"
require "./client/**"

module Rescry
  # Resmark API Client
  class Client
    @user : String
    @key : String
    @connection : HTTP::Client?
    @header : HTTP::Headers

    def initialize(@user,
                   @key,
                   @connection : HTTP::Client? = nil,
                   *, subdomain = "app",
                   root_domain = "resmarksystems.com",
                   path = "/public/api/"
                  )
      @base_uri = URI.parse("https://#{subdomain}.#{root_domain}#{path}")

      @token = Token.new(@user, @key, @base_uri)
      @header = create_headers
    end

    def initialize(@user,
                   @key,
                   @base_uri : URI,
                   @token : Token,
                   @connection : HTTP::Client? = nil
                  )
      @header = create_headers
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

    # retrieve a single order
    def order(id : String)
      base_path = @base_uri.path.rstrip('/')
      request = HTTP::Request.new("GET", "#{base_path}/order/#{id}", @header)
      execute(request)
    end

    # retrieve a manifest summary
    def manifest(
         from : String? = nil,
         to : String? = nil,
         *, product_id : String? = nil,
         product_name : String? = nil
       )
      base_path = @base_uri.path.rstrip('/')

      payload = {
        "from" => from,
        "to" => to,
        "productId" => product_id,
        "productName" => product_name
      }.compact.to_json

      request = HTTP::Request.new("POST", "#{base_path}/report/manifest/summary", @header, payload)

      execute(request)
    end

    # Yields a persistent HTTP session to the caller
    def session(& : self -> T) : T forall T
      HTTP::Client.new(@base_uri) do |client|
        configure(client)
        scoped_reader = self.class.new(@user, @key, @base_uri, @token)
        yield self
      end
    end

    # Executes a request, using a persistent session if available
    private def execute(request : HTTP::Request)
      if connection = @connection
        connection.exec(request)
      else
        HTTP::Client.new(@base_uri) do |connection|

          configure(connection)
          connection.exec(request)
        end
      end
    end

    private def configure(client : HTTP::Client)
      client.before_request do | request |
        request.headers["User-Agent"] = USER_AGENT
      end

      client.connect_timeout = 5.seconds
      client.read_timeout = 15.seconds
    end

    private def create_headers
      HTTP::Headers{
        "Content-Type" => "application/json",
        "Authorization" => "Bearer #{@token.value}"
      }
    end
  end
end
