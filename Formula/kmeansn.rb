# typed: false
# frozen_string_literal: true

class Kmeansn < Formula
  desc "K-means clustering for CSV/NDJSON streams"
  homepage "https://github.com/0dayfall/kmeansn"
  url "https://github.com/0dayfall/kmeansn/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "00d9cdd3e108bf3f711d39f7cd6830e43779a4395b41add87b65eaa84a91a12f"
  version "0.1.0"
  head "https://github.com/0dayfall/kmeansn.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: ".")
  end

  test do
    system "#{bin}/kmeansn", "--version"
  end
end
