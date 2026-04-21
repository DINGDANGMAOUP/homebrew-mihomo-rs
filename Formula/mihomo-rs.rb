class MihomoRs < Formula
  desc "Rust SDK and CLI tool for mihomo proxy management"
  homepage "https://github.com/DINGDANGMAOUP/mihomo-rs"
  version "2.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.1.0/mihomo-rs-darwin-arm64.tar.gz"
      sha256 "1a176d2b878b5a500ed7b814d8e317a699f210fce3b1084f19bdf9ca14b46297"
    else
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.1.0/mihomo-rs-darwin-amd64.tar.gz"
      sha256 "1110c3176a7c4d75df9a0d885961caa8da11e2b497b2708f37dab027f197aa75"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.1.0/mihomo-rs-linux-arm64.tar.gz"
      sha256 "7868d3be48c50f499892d34267e2dc11f757fb329a1f5c2c737bff66eb3320ca"
    else
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.1.0/mihomo-rs-linux-amd64.tar.gz"
      sha256 "e4958aeeca3099a3d4588727396fe9a1a81b9cae911d2cd3c6f4b60ab6e46438"
    end
  end

  livecheck do
    url :stable
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  def install
    bin.install "mihomo-rs"
  end

  test do
    assert_match "mihomo-rs", shell_output("#{bin}/mihomo-rs --help")
  end
end
