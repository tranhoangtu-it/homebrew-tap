class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/BrainVision/WFDB/OME-XML/Analyze7.5/AFNI/Interfile/PAR-REC/MRtrix3/FDF/RDA/Bruker/aECG/ISHNE/VTK/STL/PLY/OBJ/TRK/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/SVS de-identifier & 33-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.33.0/cli.cjs", using: :nounzip
  version "0.33.0"
  sha256 "d088d61a7da044dbf673f629bed3c377c77201e5e530b438f7c01f11fe9c11d8"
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
