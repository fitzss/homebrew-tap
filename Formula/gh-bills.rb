class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, sandbox observatory, federated houses, worker, and clearing CLI"
  homepage "https://gitbills.com"
  version "0.2.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.10/gh-bills_v0.2.10_darwin-arm64"
      sha256 "42dddfcac69e541ccc2f1a019f5eee462c7f21cc4c3e95be55c55926108eb453"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.10/gh-bills_v0.2.10_darwin-amd64"
      sha256 "f54c172b8bc1591b8c936742d1f9f05a089fb44ac03bfbf270ce88e8ff91abbe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.10/gh-bills_v0.2.10_linux-arm64"
      sha256 "2ce566ba1b603d48bdc5afdb230aa285617802711ef849dc9d7d77699574c0c9"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.10/gh-bills_v0.2.10_linux-amd64"
      sha256 "a835a7b874bc1d6a4d4b55fe9760130940d2f1d857a153d096881c16bc039e70"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.10", shell_output("#{bin}/gh-bills --version")
  end
end
