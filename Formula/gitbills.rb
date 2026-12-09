class Gitbills < Formula
  desc "Offline PR security X-Ray, bwrap sandbox runner, observatory, federated houses, clearing, and 18-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/82/12/1d1fce68abb8f9f8cfc7186dd167e59ed9afa6f6816ace5b47b55e69d731/gitbills-0.10.3.tar.gz"
  sha256 "ff963311b063caae08f58022562c7d78f7deb3a8ea026cfdf7b29601caa76bf8"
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
    assert_match "0.10.3", shell_output("#{bin}/gitbills --version")
  end
end
