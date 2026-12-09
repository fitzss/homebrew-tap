class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, scout miner, execution attestations, and clearing CLI"
  homepage "https://gitbills.com"
  version "0.2.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.7/gh-bills_v0.2.7_darwin-arm64"
      sha256 "d5b76dc614b5ca4de15f5019df1d65514d537436c3c82b9d452fcb4981fb93a0"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.7/gh-bills_v0.2.7_darwin-amd64"
      sha256 "6c0462ccd1f7d5fa635462bb104856062ff37cdd7f6893681da1cb79f9e0a671"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.7/gh-bills_v0.2.7_linux-arm64"
      sha256 "12daadcca549f74515e0f09b1e3a3903bfd7630279ee3c54b13d52bce74a4422"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.7/gh-bills_v0.2.7_linux-amd64"
      sha256 "6431e7c134789635b947a473626afeb2c723df2f84808dbd0c4b69291ac5c29f"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.7", shell_output("#{bin}/gh-bills --version")
  end
end