# frozen_string_literal: true

require_relative "../lib/edit_distance"
require_relative "../lib/jaccard"
require_relative "../lib/rabin_karp"

RSpec.configure do |config|
  config.formatter = :documentation
end
