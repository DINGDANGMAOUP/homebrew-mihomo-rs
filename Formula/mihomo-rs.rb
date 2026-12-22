class MihomoRs < Formula
  desc "Legacy mihomo CLI, succeeded by MiHound"
  homepage "https://github.com/DINGDANGMAOUP/mihomo-rs"
  license "MIT"

  livecheck do
    skip "Version 2.2.1 is retained for rollback"
  end

  on_macos do
    on_arm do
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.1/mihomo-rs-darwin-arm64.tar.gz"
      sha256 "152808f882062dbff54795b98e9fd87191cef286b464ad11b2069e2f73761cf6"
    end
    on_intel do
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.1/mihomo-rs-darwin-amd64.tar.gz"
      sha256 "71eb6c4f651fb86e7021000d2f465a3056693875fdc0075a6d71aec69877835c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.1/mihomo-rs-linux-arm64.tar.gz"
      sha256 "2eab9df5c5227cb66720aad24b1bebbd32eb641dd2a2f05d72eb05f6c3923b3d"
    end
    on_intel do
      url "https://github.com/DINGDANGMAOUP/mihomo-rs/releases/download/v2.2.1/mihomo-rs-linux-amd64.tar.gz"
      sha256 "c662f9d603799184c0850ed8010741825ef1bf1c97f7d8131ce05729811968e4"
    end
  end

  def install
    bin.install "mihomo-rs"
  end

  def caveats
    <<~EOS
      This formula stays on 2.2.1. Install MiHound separately to keep both commands.
        brew install dingdangmaoup/mihound/mihound
        mihound config path --json
        mihound service status

      MiHound reuses ~/.config/mihomo-rs when ~/.config/mihound is absent.
      If both directories exist, set MIHOMO_HOME to the one you want to use.
      Keep mihomo-rs until your scripts and startup jobs use mihound.
      Use only one CLI to manage a running kernel.
    EOS
  end

  test do
    assert_match "mihomo-rs", shell_output("#{bin}/mihomo-rs --help")
  end
end
