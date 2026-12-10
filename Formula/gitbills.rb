class Gitbills < Formula
  desc "Anti-tautology FAIL -> PASS PR verifier, 14-rule Security X-Ray, and 5-tool core MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/cb/31/d1188eae061a3fb7712d20956061f6ce2daf6de3729ef7c974bc5f476310/gitbills-0.18.0.tar.gz"
  sha256 "3aeabdd12987f68d77f79d0aaaf91046fcadf50b9d138e972dab3cdc341cc2a5"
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
    assert_match "0.18.0", shell_output("#{bin}/gitbills --version")
  end
end
