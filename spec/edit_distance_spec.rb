# frozen_string_literal: true

RSpec.describe EditDistance do
  describe ".distance" do
    it "is 0 for identical strings" do
      expect(described_class.distance("hello", "hello")).to eq(0)
    end

    it "equals length when one is empty" do
      expect(described_class.distance("", "hello")).to eq(5)
      expect(described_class.distance("hello", "")).to eq(5)
    end

    it "is 0 for two empty strings" do
      expect(described_class.distance("", "")).to eq(0)
    end

    it "counts a single insertion" do
      expect(described_class.distance("cat", "cats")).to eq(1)
    end

    it "counts a single deletion" do
      expect(described_class.distance("cats", "cat")).to eq(1)
    end

    it "counts a single substitution" do
      expect(described_class.distance("cat", "bat")).to eq(1)
    end

    it "kitten → sitting = 3" do
      expect(described_class.distance("kitten", "sitting")).to eq(3)
    end

    it "is symmetric" do
      expect(described_class.distance("flaw", "lawn")).to eq(described_class.distance("lawn", "flaw"))
    end
  end

  describe ".similarity" do
    it "is 1.0 for identical strings" do
      expect(described_class.similarity("hello", "hello")).to eq(1.0)
    end

    it "is 1.0 for two empty strings" do
      expect(described_class.similarity("", "")).to eq(1.0)
    end

    it "is between 0 and 1 for typical pairs" do
      v = described_class.similarity("kitten", "sitting")
      expect(v).to be > 0
      expect(v).to be < 1
    end

    it "is symmetric" do
      a = described_class.similarity("flaw", "lawn")
      b = described_class.similarity("lawn", "flaw")
      expect(a).to eq(b)
    end
  end
end
