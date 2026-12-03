class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/BrainVision/WFDB/OME-XML/Analyze7.5/AFNI/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/SVS de-identifier & 20-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.20.0/cli.cjs", using: :nounzip
  version "0.20.0"
  sha256 "76e07ee1caaecd1049942d91a831c0d45dc13d800de41357431c16ce2e1b76f1"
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
