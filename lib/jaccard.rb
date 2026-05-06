# frozen_string_literal: true

# Jaccard — set similarity over word sets.
#
# Jaccard index = |A ∩ B| / |A ∪ B|
#
# For documents, "the set" is usually the lowercased word tokens.
# Punctuation is stripped. Single-character tokens are kept.
#
# Example:
#   Jaccard.similarity("the cat sat", "a cat slept")
#   # words A = {the, cat, sat}, words B = {a, cat, slept}
#   # intersection = {cat}, union = {the, cat, sat, a, slept}
#   # 1 / 5 = 0.2
#
module Jaccard
  module_function

  # Tokenize a document: lowercase, split on non-letter, drop empties.
  # Provided as scaffolding — you do NOT need to change this.
  def self.tokenize(doc)
    doc.downcase.scan(/[a-z']+/)
  end

  # @param a [String]
  # @param b [String]
  # @return [Float] in [0.0, 1.0]
  def similarity(a, b)
    raise NotImplementedError, "Implement similarity"
  end
end
