class Gitbills < Formula
  desc "Anti-tautology FAIL -> PASS PR verifier, 14-rule Security X-Ray, and 5-tool core MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/9f/62/b474ae8b72238bdd4f8cc4acc0e060daff492689f1373ffd45e958b1784e/gitbills-0.19.0.tar.gz"
  sha256 "de7bfd6cee111ec3bc4e625e8e3c5c0b59f30f57e81992ef56b2f80b67fc20b4"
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
    assert_match "0.19.0", shell_output("#{bin}/gitbills --version")
  end
end
