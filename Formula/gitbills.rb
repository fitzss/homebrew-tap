class Gitbills < Formula
  desc "Offline PR security X-Ray, bwrap sandbox runner, adversarial peer reviews, clearing, and 20-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/49/c9/8d92ac48ec85b3f61ecaa72dd81b5e2961c87227557d51a5bd8ecb416c1a/gitbills-0.11.2.tar.gz"
  sha256 "a226e277c8b1a7dad52e06b25066b8b9e82b6daf675a67b5f2ce92466f3d690b"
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
    assert_match "0.11.2", shell_output("#{bin}/gitbills --version")
  end
end
