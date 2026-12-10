class Gitbills < Formula
  desc "Offline PR security X-Ray, SARIF 2.1.0, bwrap sandbox runner, adversarial peer reviews, clearing, and 21-tool MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/12/36/9d21937009dcf456d7815b2d16d6d11342c1dca689ec8d363c80de7d32a5/gitbills-0.16.0.tar.gz"
  sha256 "45d761ba61dd659ab83212b82b9915145e03855e8356eaa18407755decf46ded"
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
    assert_match "0.16.0", shell_output("#{bin}/gitbills --version")
  end
end
