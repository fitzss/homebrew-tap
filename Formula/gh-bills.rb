class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, preflight, and execution proof CLI"
  homepage "https://gitbills.com"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.3/gh-bills_v0.2.3_darwin-arm64"
      sha256 "7c34d58aa6be53185c99a2924597f639de20c14cad7c71828a88d9fec471ec51"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.3/gh-bills_v0.2.3_darwin-amd64"
      sha256 "31a7fae4bf4af00f2345941aa3866c91df0742597db864ae550f6962924a0c69"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.3/gh-bills_v0.2.3_linux-arm64"
      sha256 "a3b85378fb8200e17b951b1273ea9a636c8e78ebe6c79b665a7c2705b999f097"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.3/gh-bills_v0.2.3_linux-amd64"
      sha256 "9964d09cc3365aad36bc6ac36768304474b223656adb6210fabef7402abbb108"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.3", shell_output("#{bin}/gh-bills --version")
  end
end
