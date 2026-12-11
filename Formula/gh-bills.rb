class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, anti-reward-hacking guard, and sandbox observatory CLI"
  homepage "https://gitbills.com"
  version "0.2.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.13/gh-bills_v0.2.13_darwin-arm64"
      sha256 "176cc30f07d60fb51a4fb2fb23b383bf9c0a1a71ff186b54a39511a9827036df"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.13/gh-bills_v0.2.13_darwin-amd64"
      sha256 "e3417818c71f7135c5e4a31b97207d9ac031617aa63c77534d4cad4e241addd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.13/gh-bills_v0.2.13_linux-arm64"
      sha256 "b3d6d4e2b38b731c584e4395a0b32be2beb225f88e73db9a1b522a1eec0108c3"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.13/gh-bills_v0.2.13_linux-amd64"
      sha256 "4f4c0bd1b10e721052918b081bec3dfcf8f454828b40514b9ada108b4e7f4c61"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.13", shell_output("#{bin}/gh-bills --version")
  end
end
