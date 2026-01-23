# typed: false
# frozen_string_literal: true

class Kmeansn < Formula
  desc "K-means clustering for CSV/NDJSON streams"
  homepage "https://github.com/0dayfall/kmeansn"
  url "https://github.com/0dayfall/kmeansn/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "00d9cdd3e108bf3f711d39f7cd6830e43779a4395b41add87b65eaa84a91a12f"
  version "0.1.0"
  head "https://github.com/0dayfall/kmeansn.git", branch: "main"

  on_macos do
    depends_on "rust" => :build

    def install
      system "cargo", "install", *std_cargo_args(path: ".")
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/0dayfall/kmeansn/releases/download/v0.1.0/kmeansn_0.1.0_Linux_x86_64.tar.gz"
      sha256 "76ba9837903345636be810bab8ad4b71ba875edefeb9d5ae5e0465dae3019985"

      def install
        bin.install "kmeansn"
      end
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/0dayfall/kmeansn/releases/download/v0.1.0/kmeansn_0.1.0_Linux_arm64.tar.gz"
      sha256 "f82614d9e9e0ab49d7934c7c1b6f3340a304f8f6a0941bdcb4b913dd0398cbae"

      def install
        bin.install "kmeansn"
      end
    end
  end

  test do
    system "#{bin}/kmeansn", "--version"
  end
end
