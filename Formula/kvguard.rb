class Kvguard < Formula
  desc "Local proxy & TUI that catches 1-token prompt/KV cache prefix misses and auto-heals requests"
  homepage "https://tranhoangtu-it.github.io/kvguard/"
  version "0.3.2"
  license "MIT OR Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tranhoangtu-it/kvguard/releases/download/v0.3.2/kvguard-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "8331945ff97673e92efcdfb90c85f6ba4c146f16834cd899cf608dd9fee4285a"
    else
      url "https://github.com/tranhoangtu-it/kvguard/releases/download/v0.3.2/kvguard-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "149d267ab5e0cf238a0a5b829eb4d7806c86b24b5b05a8665be051c48ef6f734"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tranhoangtu-it/kvguard/releases/download/v0.3.2/kvguard-v0.3.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3534f25e96808a6694eb3565478062c6f846bc4695bef8010a3f79e3f7364d6f"
    else
      url "https://github.com/tranhoangtu-it/kvguard/releases/download/v0.3.2/kvguard-v0.3.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "35e1f46849c5fda3abc6aeeb53a770fdb08d3fe67dd53fe2e3bdda419f27e82b"
    end
  end

  def install
    bin.install "kvguard"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/kvguard --version")
  end
end
