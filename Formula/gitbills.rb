class Gitbills < Formula
  desc "Offline PR security X-Ray, SARIF 2.1.0, bwrap sandbox runner, adversarial peer reviews, clearing, and 21-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/54/8d/bfd79dfb5bc4723b81e63902afae7d306b7f146443f8cecd804f8e4ccfe0/gitbills-0.14.0.tar.gz"
  sha256 "74347d02b77528d1311fe1fe730e26059b8c8a99f268dbfacf4c0e874942a96e"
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
    assert_match "0.14.0", shell_output("#{bin}/gitbills --version")
  end
end
