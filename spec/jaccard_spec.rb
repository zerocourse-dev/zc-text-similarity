# frozen_string_literal: true

RSpec.describe Jaccard do
  describe ".tokenize (provided helper)" do
    it "lowercases and splits on non-letters" do
      expect(described_class.tokenize("The Cat sat!")).to eq([ "the", "cat", "sat" ])
    end

    it "keeps apostrophes inside words" do
      expect(described_class.tokenize("don't")).to eq([ "don't" ])
    end
  end

  describe ".similarity" do
    it "is 1.0 for identical documents" do
      expect(described_class.similarity("the cat", "the cat")).to eq(1.0)
    end

    it "is 0.0 for completely disjoint vocabularies" do
      expect(described_class.similarity("cat dog", "fish bird")).to eq(0.0)
    end

    it "computes the canonical example" do
      # A = {the, cat, sat}, B = {a, cat, slept}
      # intersection = 1, union = 5 → 0.2
      expect(described_class.similarity("the cat sat", "a cat slept")).to eq(0.2)
    end

    it "handles two empty documents as 1.0 (or treats as defined edge)" do
      # By convention, similarity of two empty sets is 1.0 (perfect match).
      expect(described_class.similarity("", "")).to eq(1.0)
    end

    it "is 0.0 when one document is empty and the other is not" do
      expect(described_class.similarity("", "the cat")).to eq(0.0)
    end

    it "is symmetric" do
      a = described_class.similarity("the cat sat", "a cat slept")
      b = described_class.similarity("a cat slept", "the cat sat")
      expect(a).to eq(b)
    end

    it "ignores punctuation" do
      expect(described_class.similarity("Hello, world!", "hello world")).to eq(1.0)
    end

    it "treats repeated words as a single set member" do
      # "cat cat cat" has token set {cat}; "cat" also has {cat}
      expect(described_class.similarity("cat cat cat", "cat")).to eq(1.0)
    end
  end
end
