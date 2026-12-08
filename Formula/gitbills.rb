class Gitbills < Formula
  desc "Offline PR security X-Ray, AGENTS.md policy preflight, proof, and MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/c3/2f/c46ab1416bed3b494ce8f2175ccf2313837febc5a09b3720c82fe6e3cd34/gitbills-0.5.0.tar.gz"
  sha256 "20b6efa0396864b0520379bc48b5b08f286e4d85f2209ab54354d9a3906441e5"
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
    assert_match "0.5.0", shell_output("#{bin}/gitbills --version")
  end
end
