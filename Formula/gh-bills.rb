class GhBills < Formula
  desc "Maintainer terminal PR triage, receipt X-Ray, preflight, execution proof, and issue bill CLI"
  homepage "https://gitbills.com"
  version "0.2.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.5/gh-bills_v0.2.5_darwin-arm64"
      sha256 "71514dcba3ff05ae69998e852f57352185dd96685aafca47d4c21f05c13e1cb6"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.5/gh-bills_v0.2.5_darwin-amd64"
      sha256 "0a37f5ab565f4754314aa8e0225a49c4b7abee87ccec485c5da7e98fad1ef510"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.5/gh-bills_v0.2.5_linux-arm64"
      sha256 "e678cb14a57d35b92628c8384e7e349523d6eceff50c78bdeba6e77c75ff70d1"
    end
    on_intel do
      url "https://github.com/fitzss/gh-bills/releases/download/v0.2.5/gh-bills_v0.2.5_linux-amd64"
      sha256 "51d921720da223e5d788cd7da9546cfd9c6b52f9287eb3b7437e1a15017a34e5"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    bin.install "gh-bills_v#{version}_#{os}-#{arch}" => "gh-bills"
  end

  test do
    assert_match "gh-bills 0.2.5", shell_output("#{bin}/gh-bills --version")
  end
end