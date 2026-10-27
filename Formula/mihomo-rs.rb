class MihomoRs < Formula
  desc "Rust SDK and CLI tool for mihomo proxy management"
  homepage "https://github.com/DINGDANGMAOUP/mihomo-rs"
  version "2.2.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.1/mihomo-rs-darwin-arm64.tar.gz"
      sha256 "152808f882062dbff54795b98e9fd87191cef286b464ad11b2069e2f73761cf6"
    else
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.1/mihomo-rs-darwin-amd64.tar.gz"
      sha256 "71eb6c4f651fb86e7021000d2f465a3056693875fdc0075a6d71aec69877835c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.1/mihomo-rs-linux-arm64.tar.gz"
      sha256 "2eab9df5c5227cb66720aad24b1bebbd32eb641dd2a2f05d72eb05f6c3923b3d"
    else
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.1/mihomo-rs-linux-amd64.tar.gz"
      sha256 "c662f9d603799184c0850ed8010741825ef1bf1c97f7d8131ce05729811968e4"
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
