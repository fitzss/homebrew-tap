class Gitbills < Formula
  desc "Offline PR security X-Ray, bwrap sandbox runner, observatory, worker, clearing, and MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/23/73/ee9e2cbd02175977b33f641a66aa6e0406668ed40e869d5596e7cae66452/gitbills-0.9.0.tar.gz"
  sha256 "99126a87a69f79652130e6de2d795c17577bc6e0b9e55e4b473a8a3812154d67"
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
    assert_match "0.9.0", shell_output("#{bin}/gitbills --version")
  end
end
