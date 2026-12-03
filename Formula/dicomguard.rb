class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/BrainVision/WFDB/OME-XML/Analyze7.5/AFNI/Interfile/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/SVS de-identifier & 21-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.21.0/cli.cjs", using: :nounzip
  version "0.21.0"
  sha256 "1ae4cc39bbbf227f2e19d72aa99a21e9d1993420f70740f221bbb4084d4855b8"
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
