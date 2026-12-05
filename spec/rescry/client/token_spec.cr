require "./spec_helper.cr"

describe Rescry::Client::Token do
  describe "#value" do
    it "fetches token" do
      user = "user@apiexample.com"
      key = "01a24761-b036-72eb-960c-604ff85698f6"
      base_uri = URI.parse("https://app.resmarksystems.com/public/api/")

      payload = {
        username: user,
        apikey: key
      }.to_json

      header = HTTP::Headers{
        "Content-Type" => "application/json",
        "Accept" => "application/json",
        "User-Agent" => "#{Rescry::USER_AGENT}"
      }

      WebMock.stub(:post, "https://app.resmarksystems.com/public/api/authenticate")
        .with(body: payload, headers: header)
        .to_return(status: 200, body: "dummyapitoken_123")

      token = Rescry::Client::Token.new(user, key, base_uri)

      token.value.should eq("dummyapitoken_123")
    end
  end
end
