class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/BrainVision/WFDB/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/Aperio SVS de-identifier & 17-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.17.0/cli.cjs", using: :nounzip
  version "0.17.0"
  sha256 "bd82f28d89850a1d610ff5ad09276cb9d29da0181b37e95a98d3b7f5aa3fbd0f"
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
