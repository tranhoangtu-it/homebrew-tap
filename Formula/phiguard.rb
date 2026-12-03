class Phiguard < Formula
  desc "Zero-dependency PHI de-identification, HIPAA/VN-QD4750/JP-APPI guardrails & MCP server for FHIR R4, HL7v2, CDA, ATNA, Beacon v2, EDIFACT, MAF, REDCap, VCF, PED & SAM"
  homepage "https://tranhoangtu-it.github.io/phiguard/"
  url "https://github.com/tranhoangtu-it/phiguard/releases/download/v0.24.0/cli.cjs", using: :nounzip
  version "0.24.0"
  sha256 "36ff50d8fa18e49e5a7ab33cb58fa0896c3b23f5fc4a8085c1e091eed4c90a86"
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
