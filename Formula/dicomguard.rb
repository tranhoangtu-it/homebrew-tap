class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/BrainVision/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/Aperio SVS de-identifier & 16-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.16.0/cli.cjs", using: :nounzip
  version "0.16.0"
  sha256 "c78fe136a2bf1b5a59069313df4ae42601b0a614ab5b847be430f55a094e24f8"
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
