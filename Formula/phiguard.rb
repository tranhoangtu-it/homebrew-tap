class Phiguard < Formula
  desc "Zero-dependency PHI de-identification, HIPAA/VN-QD4750/JP-APPI guardrails & MCP server for FHIR R4 and HL7v2"
  homepage "https://tranhoangtu-it.github.io/phiguard/"
  url "https://github.com/tranhoangtu-it/phiguard/releases/download/v0.12.0/cli.cjs", using: :nounzip
  version "0.12.0"
  sha256 "00cc246d8ba38c9aaf9293728da7bfeea8296f0a62c3cf94d4765b683d6d1d31"
  license "MIT"

  depends_on "node"

  def install
    libexec.install "cli.cjs"
    (bin/"phiguard").write <<~EOS
      #!/bin/sh
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/cli.cjs" "$@"
    EOS
    chmod 0755, bin/"phiguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/phiguard --version")
  end
end
