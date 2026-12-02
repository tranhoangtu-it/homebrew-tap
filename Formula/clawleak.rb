class Clawleak < Formula
  desc "Find, redact, and block secrets leaked into Claude Code, Cursor, Codex, Gemini CLI & MCP configs"
  homepage "https://tranhoangtu-it.github.io/clawleak/"
  url "https://github.com/tranhoangtu-it/clawleak/releases/download/v1.28.6/cli.cjs", using: :nounzip
  version "1.28.6"
  sha256 "b3e243eb025730d8844582c45a6ac13aa5c92d0605bfb945ba6fb43de79e528e"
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
