class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/BrainVision/WFDB/OME-XML/Analyze7.5/AFNI/Interfile/PAR-REC/MRtrix3/FDF/RDA/Bruker/aECG/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/SVS de-identifier & 27-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.27.0/cli.cjs", using: :nounzip
  version "0.27.0"
  sha256 "a141dcc20dbdd1f26f39cb7bf7e735502479e66ae78edea5eb13e7b85d004a20"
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
