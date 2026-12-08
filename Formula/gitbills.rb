class Gitbills < Formula
  desc "Offline PR security X-Ray, AGENTS.md policy preflight, proof, and MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/98/97/3091982dfb8b36d7bc4fb94093db13a1788aac129050593896fe73c53761/gitbills-0.3.3.tar.gz"
  sha256 "ccfd578a14530dc722bf229e0d53aedf03c9b16665898009c7b96383d3ce291d"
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
    assert_match "0.3.3", shell_output("#{bin}/gitbills --version")
  end
end
