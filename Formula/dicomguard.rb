class Dicomguard < Formula
  desc "Zero-dependency binary DICOM Part 10 inspector, NEMA PS3.15 de-identifier, burned-in PHI detector & MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.7.0/cli.cjs", using: :nounzip
  version "0.7.0"
  sha256 "5ffc31717cb2a877ce255ddb2d987b8c758f8177a03e715da5f407fb40dbec76"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "cli.cjs"
    (bin/"dicomguard").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli.cjs" "$@"
    EOS
    chmod 0755, bin/"dicomguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dicomguard --version")
  end
end
