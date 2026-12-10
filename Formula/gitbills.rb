class Gitbills < Formula
  desc "Offline PR security X-Ray, SARIF 2.1.0, bwrap sandbox runner, adversarial peer reviews, clearing, and 21-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/e6/c1/67396dc26a70179acfca4d329c76075eaeb830094cc63bcb53380f518308/gitbills-0.17.0.tar.gz"
  sha256 "4f35e384f63c1b6e942ab4891d2ed4ff628536de58c55ca74a6d49618d0067ba"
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
    assert_match "0.17.0", shell_output("#{bin}/gitbills --version")
  end
end
