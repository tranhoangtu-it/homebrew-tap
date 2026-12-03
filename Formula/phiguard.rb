class Phiguard < Formula
  desc "Zero-dependency PHI de-identification, HIPAA/VN-QD4750/JP-APPI guardrails & MCP server for FHIR R4, HL7v2, CDA, ATNA, Beacon v2, EDIFACT, MAF, mzTab, mzIdentML, mzML, PepXML, MGF, BioC, GFF3, i2b2, SDRF, REDCap, VCF, PED & SAM"
  homepage "https://tranhoangtu-it.github.io/phiguard/"
  url "https://github.com/tranhoangtu-it/phiguard/releases/download/v0.33.0/cli.cjs", using: :nounzip
  version "0.33.0"
  sha256 "ab8ef1ccd2b85dff941e373a920b1f5689a54760c3b37cc70b8ef4e544f41e5f"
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
