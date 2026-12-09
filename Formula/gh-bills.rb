class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, execution attestations, and multilateral clearing CLI"
  homepage "https://gitbills.com"
  version "0.2.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.6/gh-bills_v0.2.6_darwin-arm64"
      sha256 "13b39d2be331606adbe090c8529957edc93c7ecb81ef424f419a7b268575de88"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.6/gh-bills_v0.2.6_darwin-amd64"
      sha256 "6a5eb42fd916a7ea98515c2a7e0dde79314b6ab67ceb5c6a9e42658827253af5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.6/gh-bills_v0.2.6_linux-arm64"
      sha256 "8b3dbb2a72fcdc8297acb8a134ebbf03eecaad0c8240e7944de90b4322e83b1f"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.6/gh-bills_v0.2.6_linux-amd64"
      sha256 "a281327e7b12502f34636742288a87eaaf00089c59ff0aae18186e782352e77c"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.6", shell_output("#{bin}/gh-bills --version")
  end
end