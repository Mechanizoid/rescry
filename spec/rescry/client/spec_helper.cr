require "../../spec_helper.cr"
require "webmock"
require "uri"

Spec.before_each do
  WebMock.reset
end
