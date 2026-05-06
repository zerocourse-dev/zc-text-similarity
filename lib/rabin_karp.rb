# frozen_string_literal: true

# RabinKarp — substring search using a rolling hash.
#
# Compute a hash of the pattern. Slide a window of pattern.length across
# the haystack, maintaining a rolling hash of the window. When window hash
# matches pattern hash, do a full string compare to confirm (avoid hash
# collision false positives).
#
# Polynomial hash: h(s) = s[0]*b^(n-1) + s[1]*b^(n-2) + ... + s[n-1] mod p
# Rolling step (drop leftmost, add rightmost):
#   new_hash = ((old_hash - s[i]*b^(n-1)) * b + s[i+n]) mod p
#
# Use base = 256 (byte values), prime = 101 (for tests; in production
# you'd use a larger prime).
#
# Suggested implementation order:
#   1. find_first(haystack, needle)   — O(n+m) average
#   2. find_all(haystack, needle)     — same algorithm, collect all matches
module RabinKarp
  BASE = 256
  PRIME = 101

  module_function

  # @param haystack [String]
  # @param needle [String]
  # @return [Integer, nil] index of first occurrence, or nil
  def find_first(haystack, needle)
    raise NotImplementedError, "Implement find_first"
  end

  # @param haystack [String]
  # @param needle [String]
  # @return [Array<Integer>] all start indices of matches
  def find_all(haystack, needle)
    raise NotImplementedError, "Implement find_all"
  end
end
