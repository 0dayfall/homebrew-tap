# typed: false
# frozen_string_literal: true

class Kmeansn < Formula
  desc "K-means clustering for CSV/NDJSON streams"
  homepage "https://github.com/0dayfall/kmeansn"
  head "https://github.com/0dayfall/kmeansn.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    system "#{bin}/kmeansn", "--help"
  end
end
