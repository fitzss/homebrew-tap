class Gitbills < Formula
  desc "Offline PR security X-Ray, bwrap sandbox runner, observatory, federated houses, clearing, and 18-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/6d/06/1add0029e4263f3fc9c23e9e392344f6292eabc2f5e1ec6155dc5123aec8/gitbills-0.11.0.tar.gz"
  sha256 "fe52dd03eade7e1f1acab7d4f8dcf552110359720bc88329de904906368732c9"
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
    assert_match "0.11.0", shell_output("#{bin}/gitbills --version")
  end
end
