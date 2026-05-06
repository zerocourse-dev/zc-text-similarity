# frozen_string_literal: true

RSpec.describe RabinKarp do
  describe ".find_first" do
    it "finds a match at the beginning" do
      expect(described_class.find_first("hello world", "hello")).to eq(0)
    end

    it "finds a match in the middle" do
      expect(described_class.find_first("hello world", "lo wor")).to eq(3)
    end

    it "finds a match at the end" do
      expect(described_class.find_first("hello world", "world")).to eq(6)
    end

    it "returns nil when not found" do
      expect(described_class.find_first("hello world", "xyz")).to be_nil
    end

    it "returns 0 for empty needle (degenerate case)" do
      # Different libraries differ here; we follow Ruby String#index semantics.
      expect(described_class.find_first("hello", "")).to eq(0)
    end

    it "returns nil when needle is longer than haystack" do
      expect(described_class.find_first("hi", "hello")).to be_nil
    end

    it "finds the first of multiple matches" do
      expect(described_class.find_first("ababab", "ab")).to eq(0)
    end

    it "handles single-character matches" do
      expect(described_class.find_first("hello", "l")).to eq(2)
    end
  end

  describe ".find_all" do
    it "returns all start indices for overlapping matches" do
      expect(described_class.find_all("ababab", "ab")).to eq([ 0, 2, 4 ])
    end

    it "returns empty array when not found" do
      expect(described_class.find_all("hello", "xyz")).to eq([])
    end

    it "handles single occurrence" do
      expect(described_class.find_all("hello world", "world")).to eq([ 6 ])
    end

    it "finds non-overlapping repeated matches" do
      expect(described_class.find_all("aaa bbb aaa", "aaa")).to eq([ 0, 8 ])
    end

    it "finds overlapping matches (aaaa contains 'aa' three times)" do
      expect(described_class.find_all("aaaa", "aa")).to eq([ 0, 1, 2 ])
    end
  end
end
