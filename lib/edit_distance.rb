# frozen_string_literal: true

# EditDistance — Levenshtein edit distance (insert / delete / substitute).
#
# Same DP recurrence as in the autocomplete project. If you've done that one,
# you can copy that implementation here.
#
#   dp[i][0] = i
#   dp[0][j] = j
#   dp[i][j] = dp[i-1][j-1]                       if a[i-1] == b[j-1]
#   dp[i][j] = 1 + min(dp[i-1][j], dp[i][j-1], dp[i-1][j-1])  otherwise
module EditDistance
  module_function

  # @param a [String]
  # @param b [String]
  # @return [Integer] minimum edits to transform a -> b
  def distance(a, b)
    raise NotImplementedError, "Implement distance"
  end

  # Normalized similarity score: 1.0 = identical, 0.0 = totally different.
  # Computed as 1 - (distance / max(|a|, |b|)).
  #
  # @param a [String]
  # @param b [String]
  # @return [Float] in [0.0, 1.0]
  def similarity(a, b)
    raise NotImplementedError, "Implement similarity"
  end
end
