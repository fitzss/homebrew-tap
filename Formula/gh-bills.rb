class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, autonomous worker, execution attestations, and clearing CLI"
  homepage "https://gitbills.com"
  version "0.2.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.8/gh-bills_v0.2.8_darwin-arm64"
      sha256 "fd5e948d5c95cf278089b62ffd4b1fca2bb500c26b0d98640cd1529306a2d475"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.8/gh-bills_v0.2.8_darwin-amd64"
      sha256 "e4d6fba1852a44a8ab1f9606e1af02c8afd8a325b5e796079038b5072544c40f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.8/gh-bills_v0.2.8_linux-arm64"
      sha256 "ea81e737af5a9f3c0e128e6752e2c66764131544f0dfd85aea9a6ef7901e6ab9"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.8/gh-bills_v0.2.8_linux-amd64"
      sha256 "b5887ea674235aa6e5e0bd2d9d60debbe1036cdab3a52def3718e2641bd21e09"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.8", shell_output("#{bin}/gh-bills --version")
  end
end
