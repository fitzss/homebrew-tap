class Gitbills < Formula
  desc "Offline PR security X-Ray, AGENTS.md policy preflight, scout miner, clearing, and MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/ae/8a/a34fe0b21c18d151d5e879c25dd0e2c1953b4c0e54296d170afcf0cc5995/gitbills-0.7.0.tar.gz"
  sha256 "c7296d70f951de8a1c56ec9fa6bfbade8c3e18bcbcf536a335efd6b9de08553b"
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
    assert_match "0.7.0", shell_output("#{bin}/gitbills --version")
  end
end