class Gitbills < Formula
  desc "Anti-tautology FAIL -> PASS PR verifier, Claude/Cursor guard, 14-rule Security X-Ray, and 5-tool core MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/45/bd/b2ee4266402e2223f2aabd6289cdeb88e932ce83143bf29facbe2949b7f4/gitbills-0.20.0.tar.gz"
  sha256 "01f186ca7981c28716369ef970ed3dc8dc71cb70ba7a728e5af1a71d5cd41761"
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
    assert_match "0.20.0", shell_output("#{bin}/gitbills --version")
  end
end
