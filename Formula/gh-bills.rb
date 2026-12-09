class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, sandbox observatory, worker, and clearing CLI"
  homepage "https://gitbills.com"
  version "0.2.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.9/gh-bills_v0.2.9_darwin-arm64"
      sha256 "f1ba3ca27c50eb0d9383a9e0fb56412f9dac203bb59044e3f77cc66e73cc2957"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.9/gh-bills_v0.2.9_darwin-amd64"
      sha256 "5e57dc35b8b183df7bc6437a6b7905a90f01e166531c17e89a11d044d9f33ca4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.9/gh-bills_v0.2.9_linux-arm64"
      sha256 "47d6659fad54cbb1a08683fee4ddab4c736beb9eda1d884225975018fb8d465e"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.9/gh-bills_v0.2.9_linux-amd64"
      sha256 "9204583f1eb14083c7344e64c8207c5ebd48b2f905aed4f480edbe51994361e1"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.9", shell_output("#{bin}/gh-bills --version")
  end
end
