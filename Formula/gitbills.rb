class Gitbills < Formula
  desc "Offline PR security X-Ray, AGENTS.md policy preflight, proof, and MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/e1/50/517c443b2a0f9547d1a5330ba6d07c2fbfd762bcfa918ad5ee102ea16875/gitbills-0.4.0.tar.gz"
  sha256 "f41ed36aaca7416f87056e5feabce16453202a412c4786716d3c9af6ede75560"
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
    assert_match "0.4.0", shell_output("#{bin}/gitbills --version")
  end
end
