class Gitbills < Formula
  desc "Offline PR security X-Ray, AGENTS.md policy preflight, proof, and MCP server"
  homepage "https://gitbills.com"
  url "https://files.pythonhosted.org/packages/df/4c/ca1ba9e33b24b3487f73b48b1ffcfead4c19d3107a85ad8c25cccfcb435f/gitbills-0.4.1.tar.gz"
  sha256 "c01687fce0268585c955e6b27eab6daf3de84e773a79fdc0a2df26d51214838d"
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
    assert_match "0.4.1", shell_output("#{bin}/gitbills --version")
  end
end
