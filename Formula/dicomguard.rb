class Dicomguard < Formula
  desc "Zero-dependency binary DICOM/NIfTI/NRRD/MHA/MGH/GIfTI/EDF/Aperio SVS de-identifier & 14-tool MCP server"
  homepage "https://tranhoangtu-it.github.io/dicomguard/"
  url "https://github.com/tranhoangtu-it/dicomguard/releases/download/v0.14.0/cli.cjs", using: :nounzip
  version "0.14.0"
  sha256 "0dfb09bb9456d588a65697dd4fece1556eb3a9d31ad1bdcdfbdc56dc2582d5b8"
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
