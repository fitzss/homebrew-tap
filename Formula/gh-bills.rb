class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, sandbox observatory, federated houses, worker, and clearing CLI"
  homepage "https://gitbills.com"
  version "0.2.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.12/gh-bills_v0.2.12_darwin-arm64"
      sha256 "1d4aeb03d96dcdfdd7d1c41cabc7aaffe4d5c4fb97b9d5058d88af3d26984b9a"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.12/gh-bills_v0.2.12_darwin-amd64"
      sha256 "6ee5b9c482fdb64e0f39a9eb8e37cc3170c4e7afb28bcf35fa05419008d7b297"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.12/gh-bills_v0.2.12_linux-arm64"
      sha256 "684768d9dd68989c8e8cd948341ce94e864f728ed1809c2e6ac404dc5b93963e"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.12/gh-bills_v0.2.12_linux-amd64"
      sha256 "8dbfc808f1d5ca1df736f63dce1a4cb5d4c6c7498354bf4419e5b416eb172585"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.12", shell_output("#{bin}/gh-bills --version")
  end
end
