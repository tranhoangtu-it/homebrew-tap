class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/BrainVision/WFDB/OME-XML/Analyze7.5/AFNI/Interfile/PAR-REC/MRtrix3/FDF/RDA/Bruker/aECG/ISHNE/VTK/STL/PLY/OBJ/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/SVS de-identifier & 32-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.32.0/cli.cjs", using: :nounzip
  version "0.32.0"
  sha256 "4409210c8300a8a8665f1046673d995d7592a67926515b35c3e4808f94834438"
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
