class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/DICOMDIR/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/Aperio SVS de-identifier & 15-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.15.0/cli.cjs", using: :nounzip
  version "0.15.0"
  sha256 "293ca7ca76484ea90f0ee2fdf37d95bd6e1a9b2831911f44f60c5afd5c58d79b"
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
