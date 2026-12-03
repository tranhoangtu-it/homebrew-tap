class Clawleak < Formula
  desc "Find, redact, and block secrets across 200 detectors in Claude Code, Cursor, Codex, Gemini CLI & MCP configs"
  homepage "https://tranhoangtu-it.github.io/clawleak/"
  url "https://github.com/tranhoangtu-it/clawleak/releases/download/v1.28.21/cli.cjs", using: :nounzip
  version "1.28.21"
  sha256 "33a60fee5726a76172cde9f268dad3b205e7a56088133aa035f7bc4e2f6df4a5"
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
