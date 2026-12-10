class Gitbills < Formula
  desc "Offline PR security X-Ray, SARIF 2.1.0, bwrap sandbox runner, adversarial peer reviews, clearing, and 21-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/94/21/06e4706367a719ea9427f6c039340239ebba834fea6406045c48ac6c4a94/gitbills-0.15.0.tar.gz"
  sha256 "d92527aa87c6935deaea5340eadf69afb017dd5a6f8058ebfad467a09951b8e7"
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
    assert_match "0.15.0", shell_output("#{bin}/gitbills --version")
  end
end
