class MihomoRs < Formula
  desc "Rust SDK and CLI tool for mihomo proxy management"
  homepage "https://github.com/DINGDANGMAOUP/mihomo-rs"
  version "2.2.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.0/mihomo-rs-darwin-arm64.tar.gz"
      sha256 "d7e63a1dba8c2493358978951cafdbbd4531baf190ef346e5e5b5cf807ab80a0"
    else
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.0/mihomo-rs-darwin-amd64.tar.gz"
      sha256 "320566cec16d551e7c5b017b06d3dd2a95b174f14e01df254343edfd74207ed4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.0/mihomo-rs-linux-arm64.tar.gz"
      sha256 "2989923acd094ef7ed3e25b6ea5316c553d311270fa1388a8dd2a909f393bf5a"
    else
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.0/mihomo-rs-linux-amd64.tar.gz"
      sha256 "2878fe043148a0790175c2ceb64af1d69fbcfb63c1ec998f83e17c5575f98af0"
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
