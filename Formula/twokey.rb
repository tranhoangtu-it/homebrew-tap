class Twokey < Formula
  desc "Two-person rule local proxy that holds destructive cloud API calls until human approval"
  homepage "https://tranhoangtu-it.github.io/twokey/"
  version "0.7.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/tranhoangtu-it/twokey/releases/download/v0.7.1/twokey_0.7.1_darwin_arm64.tar.gz"
      sha256 "90845ed3d0b5c3d8f18a8d6b3f00b4639864a47fc216700349aa22060446ab94"
    else
      url "https://github.com/tranhoangtu-it/twokey/releases/download/v0.7.1/twokey_0.7.1_darwin_amd64.tar.gz"
      sha256 "841f2c770cfe13aeeab39392d1fcf5844a31dc2d474071f96b7ce9c693bef78f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/tranhoangtu-it/twokey/releases/download/v0.7.1/twokey_0.7.1_linux_arm64.tar.gz"
      sha256 "7e5fee7758dee7c52f58c46be1985f769d9bc5853fca79b40afe5d05af777ef6"
    else
      url "https://github.com/tranhoangtu-it/twokey/releases/download/v0.7.1/twokey_0.7.1_linux_amd64.tar.gz"
      sha256 "03baaa761734a9736cb3d08cd9f2ba2de6ef9642f1ace88582a9017d01b2ce1d"
    end
  end

  def install
    bin.install "twokey"
  end

  test do
    assert_match "providers", shell_output("#{bin}/twokey rules --stats --json")
  end
end
