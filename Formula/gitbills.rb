class Gitbills < Formula
  desc "Offline PR security X-Ray, bwrap sandbox runner, adversarial peer reviews, clearing, and 20-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/22/63/eb8ecfa40c143cc0e65403b427614ae117508cabed58d91ffa2f108c7e0e/gitbills-0.11.1.tar.gz"
  sha256 "3af7aeef20fe9f34ad4e9b61f160f9daf0d10af849e3ba73444b1a766def0dea"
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
    assert_match "0.11.1", shell_output("#{bin}/gitbills --version")
  end
end
