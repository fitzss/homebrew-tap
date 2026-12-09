class Gitbills < Formula
  desc "Offline PR security X-Ray, AGENTS.md policy preflight, autonomous worker, clearing, and MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/7e/08/6559f45bf1e58ffb9ac89ebdbce094a14098497189dc7041a8435464fbf9/gitbills-0.8.0.tar.gz"
  sha256 "7fa312bf5e3cd6ae2ec797d3b74892f5772c1dbc2b1d39e0c8a0b2ab3ae4980e"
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
    assert_match "0.8.0", shell_output("#{bin}/gitbills --version")
  end
end
