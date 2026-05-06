# Text Similarity

A ZeroCourse project for the **Algorithms & Data Structures** path, Module 6: String Algorithms & Pattern Matching.

Build a text similarity engine implementing three classic measures from scratch: Levenshtein edit distance, Jaccard set similarity, and Rabin-Karp substring search. Compare your implementations against Ruby's built-in `String#include?`.

## What You'll Build

### `EditDistance` (lib/edit_distance.rb)

Levenshtein distance and a normalized similarity score.

```ruby
EditDistance.distance("kitten", "sitting")  # => 3
EditDistance.similarity("kitten", "sitting") # => 0.5714 (1 - 3/7)
```

### `Jaccard` (lib/jaccard.rb)

Set-based similarity over word tokens.

```ruby
Jaccard.similarity("the cat sat", "a cat slept")  # => 0.2
# A = {the, cat, sat}, B = {a, cat, slept}, |A∩B|/|A∪B| = 1/5
```

### `RabinKarp` (lib/rabin_karp.rb)

Substring search using a rolling polynomial hash.

```ruby
RabinKarp.find_first("hello world", "world")  # => 6
RabinKarp.find_all("ababab", "ab")            # => [0, 2, 4]
```

## Getting Started

1. `bundle install`
2. `bundle exec rspec` — every test fails initially
3. `EditDistance` first. The DP recurrence is given in the file's docstring.
4. `Jaccard` next. The `tokenize` helper is provided.
5. `RabinKarp` last. The hashing math is the trickiest part.

## Tips

- **EditDistance.similarity = 1 - distance / max(len_a, len_b).** Edge case: both empty strings → 1.0 (define identical-empty as fully similar).
- **Jaccard tokens are sets, not bags.** `"cat cat cat"` and `"cat"` have the same token set {cat}, so similarity is 1.0.
- **Rabin-Karp's rolling hash trick:** when sliding the window from position i to i+1, you don't recompute the whole hash. You drop the contribution of `s[i]`, multiply by base, and add `s[i+window_size]`. All mod prime.
- **Always do the full string compare on hash hit.** Hash collisions are rare with a good prime, but they happen. The full compare is what gives Rabin-Karp its O(n+m) average and O(nm) worst case.

## Running Tests

```bash
bundle exec rspec                              # All
bundle exec rspec spec/edit_distance_spec.rb
bundle exec rspec spec/jaccard_spec.rb
bundle exec rspec spec/rabin_karp_spec.rb
```

## Demo CLI

```bash
echo "the quick brown fox" > a.txt
echo "the slow brown fox" > b.txt
bin/compare a.txt b.txt
```

## Submission

Push to your fork. CI runs the suite. When green, you understand three foundational text algorithms, and you can talk intelligently about the trade-offs of each.
