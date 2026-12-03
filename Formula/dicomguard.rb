class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/BrainVision/WFDB/OME-XML/Analyze7.5/AFNI/Interfile/PAR-REC/MRtrix3/FDF/RDA/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/SVS de-identifier & 25-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.25.0/cli.cjs", using: :nounzip
  version "0.25.0"
  sha256 "e64215bc0cf6e5bfd661e076f893e6e49a7d20a3b2ea238305d6f87a50c41159"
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
