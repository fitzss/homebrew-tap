class Gitbills < Formula
  desc "Offline PR security X-Ray, SARIF 2.1.0, bwrap sandbox runner, adversarial peer reviews, clearing, and 21-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/34/f4/6a88097e757f28138816ac09cf6d5b4b9de1ab0e866e94b9612f10a5f311/gitbills-0.13.0.tar.gz"
  sha256 "5057e31bcf7df5d6d8952ed35baa62856728d3a04ae22e6a2f073568ccd9dea3"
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
    assert_match "0.13.0", shell_output("#{bin}/gitbills --version")
  end
end
