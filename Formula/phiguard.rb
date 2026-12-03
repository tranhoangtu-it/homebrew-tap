class Phiguard < Formula
  desc "Zero-dependency PHI de-identification, HIPAA/VN-QD4750/JP-APPI guardrails & MCP server for FHIR R4, HL7v2, CDA, ATNA, Beacon v2, EDIFACT, MAF, mzTab, BioC, i2b2, REDCap, VCF, PED & SAM"
  homepage "https://tranhoangtu-it.github.io/phiguard/"
  url "https://github.com/tranhoangtu-it/phiguard/releases/download/v0.27.0/cli.cjs", using: :nounzip
  version "0.27.0"
  sha256 "967dc0ceed26060020a3e66f2f25f65b0ff9ddb7d7da5cb1ba9446f49483ec31"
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
