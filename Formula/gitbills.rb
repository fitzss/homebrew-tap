class Gitbills < Formula
  desc "Offline PR security X-Ray, SARIF 2.1.0, bwrap sandbox runner, adversarial peer reviews, clearing, and 21-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/ef/21/1f84753f744fd5837a34323044121bfc15cf0e543683e800a2ce0cb78f65/gitbills-0.12.1.tar.gz"
  sha256 "30875dc48c8b90a19b42355bf6385bb1c3e1d5bb24097f2dde861189cabf567d"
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
    assert_match "0.12.1", shell_output("#{bin}/gitbills --version")
  end
end
