class Gitbills < Formula
  desc "Offline PR security X-Ray, SARIF 2.1.0, bwrap sandbox runner, adversarial peer reviews, clearing, and 21-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/59/b0/1565b38ed4ae34743d22f4ebf5ba9350fed6cdffdf52130b056da1670ae5/gitbills-0.12.0.tar.gz"
  sha256 "5c148d9b81e27f83c9bd40cf9ccac1c39e2713b2105b67f1e88ccf85b4cd7a42"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "python/gitbills"
    (bin/"gitbills").write <<~EOS
      #!/bin/sh
      export PYTHONPATH="#{libexec}${PYTHONPATH:+:$PYTHONPATH}"
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" -m gitbills "$@"
    EOS
    (bin/"gitbills").chmod 0755
  end

  test do
    assert_match "0.12.0", shell_output("#{bin}/gitbills --version")
  end
end
