class Clawleak < Formula
  desc "Find, redact, and block secrets across 210 detectors in Claude Code, Cursor, Codex, Gemini CLI & MCP configs"
  homepage "https://tranhoangtu-it.github.io/clawleak/"
  url "https://github.com/tranhoangtu-it/clawleak/releases/download/v1.28.26/cli.cjs", using: :nounzip
  version "1.28.26"
  sha256 "90fb84c54235ba2292c6bc35594c2b6fe09c9dceed845d0550c9642e58d0c65a"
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
