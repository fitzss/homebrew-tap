class Gitbills < Formula
  desc "Offline PR security X-Ray, bwrap sandbox runner, observatory, federated houses, clearing, and 18-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/09/9e/09cc77af0a9b4ea84160c6973c0454db0613a673e797a709f2da1fbe7239/gitbills-0.10.0.tar.gz"
  sha256 "90485ca52fd0f8c099883eab9ab5925edcf0ecd7f22d50f0bb92e31950ffc721"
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
    assert_match "0.10.0", shell_output("#{bin}/gitbills --version")
  end
end
