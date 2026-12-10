class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, sandbox observatory, federated houses, worker, and clearing CLI"
  homepage "https://gitbills.com"
  version "0.2.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.11/gh-bills_v0.2.11_darwin-arm64"
      sha256 "4dc01dbc1b04c0f1b845d345a33d1cc63e41f729ec7dd1c1b993afd22ad6d6a7"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.11/gh-bills_v0.2.11_darwin-amd64"
      sha256 "eebb78a781d82b529fff804536ba457509526e0b7de40f014a76419408bd442e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.11/gh-bills_v0.2.11_linux-arm64"
      sha256 "73060cdc502fa4d65fd1b3c34ec13484959de86ccd34835cf3530658b2c172cc"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.11/gh-bills_v0.2.11_linux-amd64"
      sha256 "94c4f70c77c257f214300c6a1f7a7ebe869f97228fd07a14a450593ce718e7fe"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.11", shell_output("#{bin}/gh-bills --version")
  end
end
