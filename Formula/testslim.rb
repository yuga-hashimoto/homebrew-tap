class Testslim < Formula
  desc "Compress verbose test & build logs by 80-95% for AI coding agents"
  homepage "https://github.com/yuga-hashimoto/testslim"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.1.0/testslim_0.1.0_darwin_arm64.tar.gz"
      sha256 "e11918b23cf9d3c9e70fd78428e532c7d30610af1a419f447d043dd929532fca"
    else
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.1.0/testslim_0.1.0_darwin_amd64.tar.gz"
      sha256 "26f54e8215dee464c094c6c3a91dc3a41e0fa33fd3b43e735b5ca4a4ce584018"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.1.0/testslim_0.1.0_linux_arm64.tar.gz"
      sha256 "b5c4ddcf0ad4640c550d81f34a9c4fae71d7c62d531c27de73fa1320a3628395"
    else
      url "https://github.com/yuga-hashimoto/testslim/releases/download/v0.1.0/testslim_0.1.0_linux_amd64.tar.gz"
      sha256 "2eb9f1980687419419bbd412b74cf120cca6b6b2d340329dd3527195dce4a3f4"
    end
  end

  def install
    bin.install "testslim"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/testslim --version")
  end
end
