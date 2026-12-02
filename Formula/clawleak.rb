class Clawleak < Formula
  desc "Find, redact, and block secrets leaked into Claude Code, Cursor, Codex, Gemini CLI & MCP configs"
  homepage "https://tranhoangtu-it.github.io/clawleak/"
  url "https://github.com/tranhoangtu-it/clawleak/releases/download/v1.28.11/cli.cjs", using: :nounzip
  version "1.28.11"
  sha256 "17a6ec9be17baf98f7b67c51013f6bfce77bbb886220ecd23c45e7de93f52071"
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
