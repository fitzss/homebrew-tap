class Gitbills < Formula
  desc "Offline PR security X-Ray, bwrap sandbox runner, observatory, federated houses, clearing, and 18-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/da/1e/db239916b67e17e14e4392707215380707ffbea5c3f53d6e14a0a86f9f7b/gitbills-0.10.1.tar.gz"
  sha256 "e82a0c3d5f8a8e754dbe0abc4d534cdcf2ce1f3866c73f2bad35cd13c3fe9898"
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
    assert_match "0.10.1", shell_output("#{bin}/gitbills --version")
  end
end
