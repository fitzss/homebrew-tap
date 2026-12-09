class Gitbills < Formula
  desc "Offline PR security X-Ray, AGENTS.md policy preflight, proof, and MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/02/95/a9dce147cf3d198f7ac1553e074b70b3a6d5c742247bdcacf5608d1ee60f/gitbills-0.6.0.tar.gz"
  sha256 "36225a20a4f5b8ef0ec19aaeddd8c15f78676d295260ec452af51e2e39f757e1"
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
    assert_match "0.6.0", shell_output("#{bin}/gitbills --version")
  end
end
