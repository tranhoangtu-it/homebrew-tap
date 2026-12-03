class Clawleak < Formula
  desc "Find, redact, and block secrets across 216 detectors in Claude Code, Cursor, Codex, Gemini CLI & MCP configs"
  homepage "https://tranhoangtu-it.github.io/clawleak/"
  url "https://github.com/tranhoangtu-it/clawleak/releases/download/v1.28.29/cli.cjs", using: :nounzip
  version "1.28.29"
  sha256 "41ff6c7aebe6878edfa4e189cc2bd70b0cd2714ffae562c1cffb97346637d694"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "cli.cjs"
    (bin/"clawleak").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli.cjs" "$@"
    EOS
    chmod 0755, bin/"clawleak"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clawleak --version")
  end
end
