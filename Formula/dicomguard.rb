class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/BrainVision/WFDB/OME-XML/Analyze7.5/AFNI/Interfile/PAR-REC/MRtrix3/FDF/RDA/Bruker/aECG/ISHNE/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/SVS de-identifier & 28-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.28.0/cli.cjs", using: :nounzip
  version "0.28.0"
  sha256 "9bd9169ec56f5786c45c81888a8e20534eae96a89fbfe39f5aa6e281e5863af4"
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
